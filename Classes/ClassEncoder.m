classdef ClassEncoder < handle
    properties (SetAccess = private) % Переменные из параметров
        % Нужно ли выполнять кодирование и декодирование
            isTransparent;
        % Переменная управления языком вывода информации для пользователя
            LogLanguage;
        % Длина потока после кодирования
            LenEncBits;
        % Количество бит для информационных поднесущих в одном кадре 
            NumBits4DC;
            R;
            isSoftInput;
        % Тип кодера 
            Type;
        % Параметры сегментации
            NumSegments;
            SegCodedLen;
            SegInfoLen;
            SegMotherLen;
        % Число итераций турбо-декодера
            NumIter;
    end
    properties (SetAccess = private) % Вычисляемые переменные
        % Карта обратного выравнивания скоростей
            srcIdx;
    end
    methods
        function obj = ClassEncoder(Params, LogLanguage) % Конструктор
            % Выделим поля Params, необходимые для инициализации
                Encoder  = Params.Encoder;
            % Инициализация значений переменных из параметров
                obj.isTransparent = Encoder.isTransparent;
                obj.Type          = Encoder.Type;

            if ~Params.Encoder.isTransparent
                if strcmp(Encoder.Type, 'Conv')
                    % Длина потока после кодирования
                        obj.LenEncBits    = Encoder.LenEncBits;
                else % Турбо-кодирование
                    % Размеры сегментации и число итераций
                        obj.NumSegments  = Encoder.NumSegments;
                        obj.SegCodedLen  = Encoder.SegCodedLen;
                        obj.SegInfoLen   = Encoder.SegInfoLen;
                        obj.SegMotherLen = Encoder.SegMotherLen;
                        obj.NumIter      = Encoder.NumIter;
                    % Карта обратного выравнивания скоростей
                        obj.srcIdx = obj.buildRateMatchMap( ...
                            obj.SegInfoLen, obj.SegCodedLen, 0); % rv = 0
                end
            end
            % Количество бит для информационных поднесущих в одном кадре 
                obj.NumBits4DC    = Encoder.NumBits4DC;
                obj.R = Encoder.R; 
            % Переменная LogLanguage
                obj.LogLanguage   = LogLanguage;
                obj.isSoftInput   = Encoder.isSoftInput; 

        end
        function OutData = StepTx(obj, InData)
            if obj.isTransparent
                OutData = InData;
                return
            end
            if strcmp(obj.Type, 'Conv')
                EncodedBits = lteConvolutionalEncode( InData );
                OutData  = ...
                    lteRateMatchConvolutional(EncodedBits, obj.NumBits4DC);
            else
                OutData = obj.StepTxTurbo(InData);
            end
        end
        function OutData = StepRx(obj, InData)
            if obj.isTransparent
                OutData = InData;
                return
            end
            if obj.isSoftInput
                LLR = InData;
            else
                LLR = 2 * double(InData) - 1; 
            end
            if strcmp(obj.Type, 'Conv')
                DeRMOut = lteRateRecoverConvolutional(LLR, obj.LenEncBits); % 3 * len(DataBits)
                OutData = lteConvolutionalDecode( DeRMOut );
            else
                OutData = obj.StepRxTurbo(LLR);
            end
        end
    end
    methods (Access = private)
        function OutData = StepTxTurbo(obj, InData)
            segs    = reshape(InData, obj.SegInfoLen, obj.NumSegments); % столбец - сегмент
            OutData  = zeros(obj.NumBits4DC, 1);
            for c = 1 : obj.NumSegments
                encBits = lteTurboEncode(segs(:, c));                  
                rm      = lteRateMatchTurbo(encBits, obj.SegCodedLen, 0); 
                OutData((c-1)*obj.SegCodedLen + (1:obj.SegCodedLen)) = rm;
            end
        end
        function OutData = StepRxTurbo(obj, LLR)
            OutData     = zeros(obj.NumSegments * obj.SegInfoLen, 1);
            for c = 1 : obj.NumSegments
                llrSeg = LLR((c-1)*obj.SegCodedLen + (1:obj.SegCodedLen)); % E LLR
                soft   = accumarray(obj.srcIdx, llrSeg, [obj.SegMotherLen 1]);
                dec    = lteTurboDecode(soft, obj.NumIter);
                OutData((c-1)*obj.SegInfoLen + (1 : obj.SegInfoLen)) = dec;
            end
        end
    end
    methods (Static, Access = private)
        function [srcIdx, L] = buildRateMatchMap(K, E, rv)
            L = 3*(K + 4);
            nb = ceil(log2(L));
            srcIdx = zeros(E, 1);
            for b = 0:nb-1
                probe = double(bitget((0:L-1).', b+1));
                y = double(lteRateMatchTurbo(probe, E, rv));
                srcIdx = srcIdx + y*2^b;
            end
            srcIdx = srcIdx + 1;
        end
    end
end