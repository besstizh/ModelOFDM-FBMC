classdef ClassChEstimator < handle
    properties (SetAccess = private)

        % Общие параметры
            isTransparent;
            Type;
            LogLanguage;

        % Парамерты сигнала
            WaveformType;
            NumFFT;
            NumSC;
            NumGI;
            LenCP;
            LenFrame;
            OverlapFactor;

        % Параметры пилотных символов
            PilotSyms;
            PilotAmp;
            NumPCperSym;
            PilotNumbersOdd;
            pilotFlags;
            pIdx;
            pIdxShift;

    end
    methods
        function obj = ClassChEstimator(Params, Objs, LogLanguage)
            ChEstimator       = Params.ChEstimator;
            obj.isTransparent = ChEstimator.isTransparent;
            obj.WaveformType  = Objs.Sig.WaveformType;
            obj.OverlapFactor = Objs.Sig.OverlapFactor;
            obj.Type          = ChEstimator.Type;
            obj.NumFFT        = Objs.Sig.NumFFT;
            obj.NumSC         = Objs.Sig.NumSC;
            obj.LenCP         = Objs.Sig.LenCP;
            obj.LenFrame      = Objs.Sig.LenFrame;
            obj.NumGI         = Objs.Sig.NumGI;
            obj.LogLanguage   = LogLanguage;

            % Параметры пилотов
            obj.PilotSyms        = Objs.Sig.PilotSyms;
            obj.pIdx             = Objs.Sig.pIdx;
            obj.pIdxShift        = Objs.Sig.pIdxShift;
            obj.pilotFlags       = Objs.Sig.pilotFlags;
            obj.PilotNumbersOdd  = Objs.Sig.PilotNumbersOdd;
            obj.NumPCperSym      = Objs.Sig.NumPCperSym;
            obj.PilotAmp         = Objs.Sig.PilotAmp;
        end

        function H = Step(obj, RxGrid, InstChannelParams)

            % Если отключена
                if obj.isTransparent

                    H = ones(obj.NumSC, obj.LenFrame);
                    return;

                end

            % Выбор алгоритма оценки канала
                switch obj.Type
                    case 'Ideal'

                        H = obj.estimateIdeal(InstChannelParams);

                    case 'Genie'

                        H = obj.estimateGenie( ...
                            InstChannelParams.FadedGrid, ...
                            InstChannelParams.TxGrid);

                    case 'Pilots'

                        H = obj.estimatePilots(RxGrid);

                    otherwise
                        error('Неизвестный метод оценки канала: %s', ...
                            obj.Type);

                end
        end
    end

    methods (Access = private)

        function H = estimateGenie(obj, FadedGrid, TxGrid)

            % Индексы активных поднесущих
                scIdx = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;

            % Оценка передаточной характеристики
                H = FadedGrid(scIdx, :) ./ TxGrid(scIdx, :);

        end

        function H = estimatePilots(obj, RxGrid)
            
            % Индексы активных поднесущих
                activeIdx = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;

            % Выделение активности части ресурсной сетки
                ActiveGrid = RxGrid(activeIdx, :);

            % Локальные индексы пилотных поднесущих
                pIdxLocal      = obj.pIdx      - obj.NumGI;
                pIdxShiftLocal = obj.pIdxShift - obj.NumGI;

            % Количество символов содержащих пилоты
                NumPilotSyms = length(obj.pilotFlags);

            % Оценка канала в символах с пилотами 
                H_at_pilot_syms = zeros(obj.NumSC, NumPilotSyms);

                for ps = 1:NumPilotSyms
                    
                    symIdx = obj.pilotFlags(ps);

                    % Индексы переданных пилотных символов
                    startIdx = (ps - 1)*obj.NumPCperSym + 1;
                    endIdx   = ps * obj.NumPCperSym;

                    % Переданные пилоты
                    txPilots = obj.PilotAmp * ...
                        obj.PilotSyms(startIdx:endIdx);

                    % Определение положения пилотов
                    if ismember(symIdx, obj.PilotNumbersOdd)
                        pPosLocal = pIdxLocal;
                    else
                        pPosLocal = pIdxShiftLocal;
                    end

                    % Принятые пилоты
                    rxPilots = ActiveGrid(pPosLocal, symIdx);

                    % LS-оценка
                    H_LS = rxPilots ./ txPilots(:);

                    % Интерполяция по частоте
                    H_at_pilot_syms(:, ps) = interp1( ...
                        pPosLocal, H_LS, 1:obj.NumSC, ...
                        'linear', 'extrap');
                end

            % Интерполяция по времени
            H = interp1( ...
                obj.pilotFlags, H_at_pilot_syms.', ...
                1:obj.LenFrame, 'linear', 'extrap').';
        end

        function H = estimateIdeal(obj, ICP)
            % Параметры
                N           = obj.NumFFT;
                M           = obj.OverlapFactor;
                pathGains   = ICP.PathGains;
                Coeff       = ICP.ChannelFiltCoeff;
                D           = ICP.FilterDelay;
                numSamples  = size(pathGains, 1);
                FilterLen   = size(Coeff, 1);
                scIdx       = obj.NumGI + 1 : N - obj.NumGI;

            % Центр каждого символа во времени (+D для выравнивания
            % сигнала)
                symIdx = 1:obj.LenFrame;

                if strcmp(obj.WaveformType, 'FBMC')

                    symCenterSample = (symIdx - 1) * N + M*N/2 + 1;

                else

                    symCenterSample = (symIdx - 1) * (N + obj.LenCP) + obj.LenCP + N/2;

                end
                
                gainSampleIdx = min(round(symCenterSample) + D, numSamples);

                L = min(FilterLen, N);
                H = zeros(obj.NumSC, obj.LenFrame);

                for m = 1 : obj.LenFrame
                    g   = pathGains(gainSampleIdx(m), :).';
                    cir = zeros(N,1);

                    % ИХ канала как фильтр помножненый усиления лучей
                    cir(1:L) = Coeff(1:L, :) * g;
                    
                    % Снятие задержки фильтра
                    cir = circshift(cir, -D);
                    Hfull = fftshift(fft(cir));
                    H(:, m) = Hfull(scIdx);
                end
        end
    end
end