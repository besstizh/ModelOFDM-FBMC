classdef ClassChEstimator < handle
    properties (SetAccess = private)
        isTransparent;
        Sig;
        Type;
        NumFFT;
        NumSC;
        LenCP;
        LenFrame;
        NumGI;
        LogLanguage;

        % Параметры пилотов (для 'Pilots')
        PilotSyms;
        pIdx;
        pIdxShift;
        pilotFlags;
        PilotNumbersOdd;
        PilotNumbersEven;
        NumPCperSym;
        PilotAmp;
    end
    methods
        function obj = ClassChEstimator(Params, Objs, LogLanguage)
            ChEstimator       = Params.ChEstimator;
            obj.isTransparent = ChEstimator.isTransparent;
            obj.Sig           = Objs.Sig;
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
            obj.PilotNumbersEven = Objs.Sig.PilotNumbersEven;
            obj.NumPCperSym      = Objs.Sig.NumPCperSym;
            obj.PilotAmp         = Objs.Sig.PilotAmp;
        end

        function H = Step(obj, RxSignal, InstChannelParams) % TxSignal, FadedSignal)
            if obj.isTransparent
                H = ones(obj.NumSC, obj.LenFrame);
                return;
            end
    
            switch obj.Type
                case 'Ideal'
                    H = obj.estimateIdeal(InstChannelParams);
                case 'Genie'
                    H = obj.estimateGenie(...
                        InstChannelParams.FadedSignal, ...
                        InstChannelParams.TxSignal);
                case 'Pilots'
                    H = obj.estimatePilots(RxSignal);
                otherwise
                    error('Недопустимое значение ChEstimator.Type: %s', obj.Type);
            end                  
        end

        function H = StepGrid(obj, RxGrid, InstChannelParams)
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

                        H = obj.estimateGenieGrid( ...
                            InstChannelParams.FadedGrid, ...
                            InstChannelParams.TxGrid);

                    case 'Pilots'

                        H = obj.estimatePilotsGrid(RxGrid);

                    otherwise
                        error('Неизвестный метод оценки канала: %s', ...
                            obj.Type);

                end
        end
    end

    methods (Access = private)
        function H = estimateGenie(obj, FadedSignal, TxSignal)
            % FBMC: оценка на сетке через отношение сеток 
            if strcmp(obj.Sig.WaveformType, 'FBMC')
                FadedGrid = obj.Sig.toGrid(FadedSignal);
                TxGrid    = obj.Sig.toGrid(TxSignal);
                scIdx = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;
                H = FadedGrid(scIdx, :) ./ TxGrid(scIdx, :); % [NumSC x LenFrame]
                return;
            end
            
            % Идеальняа оценка для OFDM 
            TxFrame    = reshape(TxSignal(:), ... 
                obj.NumFFT + obj.LenCP, obj.LenFrame);
            FadedFrame = reshape(FadedSignal(:), ... 
                obj.NumFFT + obj.LenCP, obj.LenFrame);

            H = zeros(obj.NumSC, obj.LenFrame);
            scIdxs = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;

            for symIdx = 1 : obj.LenFrame
                TxSym    = TxFrame(obj.LenCP + 1 : end, symIdx);
                FadedSym = FadedFrame(obj.LenCP + 1 : end, symIdx);

                fdTx    = fftshift( fft( TxSym )    ) / sqrt(obj.NumFFT);
                fdFaded = fftshift( fft( FadedSym ) ) / sqrt(obj.NumFFT);

                H(:, symIdx) = fdFaded(scIdxs) ./ fdTx(scIdxs);
            end
        end

        function H = estimateGenieGrid(obj, FadeGrid, TxGrid)

            % Индексы активных поднесущих
                scIdx = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;

            % Оценка передаточной характеристики
                H = FadeGrid(scIdx, :) ./ TxGrid(scIdx, :);

        end

        function H = estimatePilots(obj, RxSignal)
            % Логическая переменная типа сигнала
                isFBMC = strcmp(obj.Sig.WaveformType, 'FBMC');

            % Получаю частотную сетку 
                if isFBMC
                    RxGrid = obj.Sig.toGrid(RxSignal); % [NumFFT x LenFrame]
                else
                    % Собираю кадр OFDM
                    RxFrame = reshape(RxSignal(:), ...
                        obj.NumFFT + obj.LenCP, obj.LenFrame);
                end

            % Выделяю активные поднесущие
                activeIdx = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;

            % Переиндексирую пилоты в координаты активной сетки
                pIdxLocal      = obj.pIdx      - obj.NumGI;
                pIdxShiftLocal = obj.pIdxShift - obj.NumGI;

            % Хранение оценок H на пилотных символах 
                NumPilotSyms = length(obj.pilotFlags);
                H_at_pilot_syms = zeros(obj.NumSC, NumPilotSyms);

            % LS-оценка и интерполяция по частоте
                for ps = 1 : NumPilotSyms
                    symIdx = obj.pilotFlags(ps);

                    % Частотный спектр пилотного символа 
                        if isFBMC
                            fdSym = RxGrid(:, symIdx);
                        else
                            % FFT принятного пилотного символа для OFDM
                            Sym   = RxFrame(obj.LenCP + 1 : end, symIdx);
                            fdSym = fftshift( fft(Sym) ) / sqrt(obj.NumFFT);
                        end
                        fdAct = fdSym(activeIdx);

                    % Определяю позиции пилотов и переданные значения
                        startIdx = (ps - 1) * obj.NumPCperSym + 1;
                        endIdx   =  ps      * obj.NumPCperSym;
                        txPilots = obj.PilotAmp * ...
                            obj.PilotSyms(startIdx : endIdx);

                        if ismember(symIdx, obj.PilotNumbersOdd)
                            pPosLocal = pIdxLocal;
                        else
                            pPosLocal = pIdxShiftLocal;
                        end

                    % LS-оценка на пилотных позициях 
                        H_LS = fdAct(pPosLocal) ./ txPilots;

                    % Линейная интерполяция по частоте на все NumSC
                        H_at_pilot_syms(:, ps) = interp1( ...
                            pPosLocal, H_LS, 1:obj.NumSC, ...
                            'linear', 'extrap').';
                end

            % Интерполяция по времени 
                H = interp1( ...
                    obj.pilotFlags, H_at_pilot_syms.', 1:obj.LenFrame, ...
                    'linear', 'extrap').';
        end

        function H = estimatePilotsGrid(obj, RxGrid)
            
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
                M           = obj.Sig.OverlapFactor;
                pathGains   = ICP.PathGains;
                Coeff       = ICP.ChannelFiltCoeff;
                D           = ICP.FilterDelay;
                numSamples  = size(pathGains, 1);
                FilterLen   = size(Coeff, 1);
                scIdx       = obj.NumGI + 1 : N - obj.NumGI;

            % Центр каждого символа во времени (+D для выравнивания
            % сигнала)
                symIdx = 1:obj.LenFrame;

                if strcmp(obj.Sig.WaveformType, 'FBMC')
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
            
            
            % % Индексы активных поднесущих 
            %     scIdx     = obj.NumGI + 1 : N - obj.NumGI;
            %     scFreqIdx = (scIdx - (N/2 + 1)).';
            % 
            % % Частотный отклик лучей
            %     pathFreqResponse = exp(-1j * 2*pi* (scFreqIdx*pathDelays) / N);
            % 
            % % Центр каждого символа во времени 
            %     symIndicies = 1:obj.LenFrame;
            %     if strcmp(obj.Sig.WaveformType, 'FBMC')
            %         symCenterSample = (symIndicies - 1) * N + M*N/2;
            %     else
            %         symCenterSample = (symIndicies - 1) * (N + obj.LenCP) ...
            %             + obj.LenCP + N/2;
            %     end
            %     gainSampleIdx = min(round(symCenterSample) + filterDelay, numSamples);
            % 
            % % Сборка H по символам [numSC x LenFrame]
            %     H = zeros(obj.NumSC, obj.LenFrame);
            %     for m = 1 : obj.LenFrame
            %         gainSnapshot = pathGains(gainSampleIdx(m), :).';
            %         H(:, m) = pathFreqResponse * gainSnapshot;
            %     end
        end
    end
end