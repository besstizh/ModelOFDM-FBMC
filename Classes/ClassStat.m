classdef ClassStat < handle
    properties (SetAccess = private)
        % Параметры, используемые для накопления статистики
            NumTrBits;   % количество переданных бит
            NumTrFrames; % количество переданных кадров
            NumErBits;   % количество ошибочных  бит
            NumErFrames; % количество ошибочных  кадров
            PAPRs;       % массив пик-факторов по кадрам, дБ
        % Переменная управления языком вывода информации для пользователя
            LogLanguage;
    end
    methods
        function obj = ClassStat(LogLanguage) % Конструктор
            % Инициализация значений переменных статистики
                obj.NumTrBits   =  0;
                obj.NumTrFrames =  0;
                obj.NumErBits   =  0;
                obj.NumErFrames =  0;
                obj.PAPRs       = [];
            % Переменная LogLanguage
                obj.LogLanguage = LogLanguage;
        end
        function Step(obj, Frame)
            % Обновление статистики
                obj.NumTrBits   = obj.NumTrBits   + ...
                    length(Frame.TxData);
                obj.NumTrFrames = obj.NumTrFrames + 1;
                Buf = sum(Frame.TxData ~= Frame.RxData);
                obj.NumErBits   = obj.NumErBits   + Buf;
                obj.NumErFrames = obj.NumErFrames + sign(Buf);
        end
        function CalcPAPR(obj, TxSignal)

            % Мгновенная мощность сигнала
                Power = abs(TxSignal(:)).^2;

            % Пиковая мощность
                PeakPower = max(Power);

            % Средняя мощность
                MeanPower = mean(Power);

            % Пик-фактор кадра, дБ
                PAPR = 10*log10(PeakPower / MeanPower);

            % Накопление статистики
                obj.PAPRs(end+1, 1) = PAPR;
        end
        function Reset(obj)
            obj.NumTrBits   =  0;
            obj.NumTrFrames =  0;
            obj.NumErBits   =  0;
            obj.NumErFrames =  0;
            obj.PAPRs       = [];
        end
    end
end