classdef ClassSig < handle
    properties (SetAccess = private) % Переменные из параметров
        isTransparent;
        NumFFT;
        NumSC;
        LenCP;
        LenFrame;
        StepPC;
        PilotModOrder;
        PilotBoost;
        WaveformType;
        OverlapFactor;   % M 
        PrototypeFilter; % имя фильтра
        CustomCoeffs;
        LogLanguage;
    end
    properties (SetAccess = private) % Вычисляемые переменные
        NumGI;
        NumPCperSym;
        PilotNumbersOdd;
        PilotNumbersEven;
        pilotFlags;
        CutNumDCperSym;
        pIdx;       % индексы пилотных поднесущих без сдвига
        pIdxShift;  % индексы пилотных поднесущих со сдвигом
        PilotSyms;  % эталонные пилотные символы
        PilotAmp;
        DataAmpOnPilotSym;

        % Непосрественно для FBMC
        % Отсчеты прототипного фильтра, длина M * NumFFT
        FilterTaps;     
        % Общая длина FBMC-кадра в отсчетах: (K + M - 1) * NumFFT
        FrameLenSamples; 
        % Полка собственной интерференции фильтра
        SelfInterfVar = [];  
    end
    methods
        function obj = ClassSig(Params, LogLanguage) % Конструктор
            % Выделим поля Params, необходимые для инициализации
                Sig  = Params.Sig;

            % Инициализация значений переменных из параметров
                obj.isTransparent      = Sig.isTransparent;
                obj.NumFFT             = Sig.NumFFT;
                obj.NumSC              = Sig.NumSC;
                obj.LenCP              = Sig.LenCP; % 0 для FBMC
                obj.LenFrame           = Sig.LenFrame;
                obj.StepPC             = Sig.StepPC;
                obj.PilotModOrder      = Sig.PilotModOrder;
                obj.PilotBoost         = Sig.PilotBoost;
                obj.WaveformType       = Sig.WaveformType;
                obj.LogLanguage        = LogLanguage;

            % Вычисляемые параметры
                obj.NumGI            = Sig.NumGI;
                obj.NumPCperSym      = Sig.NumPCperSym;
                obj.PilotNumbersOdd  = Sig.PilotNumbersOdd;
                obj.PilotNumbersEven = Sig.PilotNumbersEven;
                obj.pilotFlags       = Sig.pilotFlags;
                obj.CutNumDCperSym   = Sig.CutNumDCperSym;

            % Индексы пилотных поднесущих 
                obj.pIdx      = (obj.NumGI + 1) : Sig.StepPC : ...
                                (obj.NumGI + Sig.NumSC);
                obj.pIdxShift = (obj.NumGI + 4) : Sig.StepPC : ...
                                (obj.NumGI + Sig.NumSC);

            % Генерация пилотных символов через m-последовательность
                NumBits4PC = Sig.NumBits4PC;
                LenMLseq   = 2^10 - 1;
                while LenMLseq < NumBits4PC
                    LenMLseq = ( LenMLseq + 1 ) * 2 - 1;
                end
                mseq          = mlseq( LenMLseq );
                PilotBits     = ( mseq( 1 : NumBits4PC ) + 1 ) / 2;
                obj.PilotSyms = qammod( PilotBits, obj.PilotModOrder, ...
                                    'InputType', 'bit', ...
                                    'UnitAveragePower', true);

            % Расчет амплитуд для буста пилотов 
                % Коэффициент мощности пилотов 
                    beta  = obj.PilotBoost;
                    Np    = obj.NumPCperSym;
                    Nd    = obj.CutNumDCperSym;
                % Компенсирующий коэффициент мощности данных 
                    alpha = 1 - Np * (beta - 1) / Nd;

                    if alpha <= 0
                        error(['ClassSig: слишком большой PilotBoost (%g)' ...
                            'Для текущих NumPCperSym=%d и CutNumDCperSym=%d ' ...
                            'максимально допустимый PilotBoost < %g.'], beta, Np, Nd, 1 + Nd/Np);
                    end

                    obj.PilotAmp          = sqrt(beta);
                    obj.DataAmpOnPilotSym = sqrt(alpha);


                if strcmp(obj.WaveformType, 'FBMC')
                    obj.OverlapFactor   = Sig.OverlapFactor;
                    obj.PrototypeFilter = Sig.PrototypeFilter;
                    obj.CustomCoeffs    = Sig.CustomCoeffs;
                    obj.FilterTaps      = obj.loadFilter();
                    obj.FrameLenSamples = ...
                        (obj.LenFrame + obj.OverlapFactor - 1) * obj.NumFFT;

                    if ~obj.isTransparent
                        obj.SelfInterfVar = obj.calibrateSelfInterf();
                        if ~Sig.AccountSelfInterf
                            obj.SelfInterfVar = 0;
                        end
                    end
                else
                    obj.OverlapFactor   = 1;
                    obj.PrototypeFilter = '';
                    obj.FilterTaps      = [];
                    obj.FrameLenSamples = (obj.NumFFT + obj.LenCP) * obj.LenFrame;
                end
        end
        function OutData = StepTx(obj, InData)
            if obj.isTransparent
                OutData = InData;
                return
            end
            
            % Формирование спекта - это общая часть у OFDM и FBMC
                Spectrum = obj.buildSpectrum(InData); % [NumFFT, LenFrame]

            % Разветвление на тип сигнала 
                if strcmp(obj.WaveformType, 'FBMC')
                    OutData = obj.assembleFBMCFrame(Spectrum);
                else
                    OutData = obj.assembleOFDMFrame(Spectrum);
                end
        end

        function [OutData, NoiseVar] = StepRx(obj, InData, NoiseVarIn, H, ...
                NormFreqOffset)
            if obj.isTransparent
                OutData = InData;
                return
            end

            % H - оценка канала на поднесущих данных [NumSC x LenFrame]
            % Если не передается, то H = 1
                if nargin < 4 || isempty(H)
                    H = ones(obj.NumSC, obj.LenFrame);
                end
                if nargin < 5 || isempty(NormFreqOffset)
                    NormFreqOffset = 0;
                end

            % Разветвление на тип сигнала 
             if strcmp(obj.WaveformType, 'FBMC')
                 GridFD = obj.fbmcToGrid(InData);

                 % Поканальная эквализация на сетке 
                 % Так как у FBMC нет ЦП, то эквализация выполняется на
                 % сетке после fmbcToGrid, а не во временной области
                 %
                 % Первое тестирование: 
                 % Если H = 1, то AWGN меняться не должен
                 scIdx = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;
                 GridFD(scIdx, :) = GridFD(scIdx, :) ./ H;
                 % fprintf('SelfInterfVar = %.4g  (%.1f dB)\n', obj.SelfInterfVar, 10*log10(obj.SelfInterfVar));
                 NoiseVarIn       = NoiseVarIn ./ (abs(H).^2) + obj.SelfInterfVar;
             else
                 GridFD = obj.ofdmToGrid(InData);
                 % У OFDM эквализация выполнена до StepRx
             end 

             % Компенсация фазового поворота
                GridFD = obj.compensateDoppler(GridFD, NormFreqOffset);

             % Общая для FBMC, OFDM часть
                [OutData, NoiseVar] = obj.extractDataFromGrid(GridFD, NoiseVarIn);
        end

        % Перевод временного сигнала в частотную сетку [NumFFT x LenFrame]
            function GridFD = toGrid(obj, InData)
                if strcmp(obj.WaveformType, 'FBMC')
                    GridFD = obj.fbmcToGrid(InData);
                else
                    GridFD = obj.ofdmToGrid(InData);
                end
            end

        % Компенсация фазового поворота, вызванного допплеровским смещением
            function GridFD = compensateDoppler(obj, GridFD, NormFreqOffset)

                if NormFreqOffset == 0
                    return
                end

                N = obj.NumFFT;
                SymbolIdx = 0 : obj.LenFrame - 1; % Номера символов внутри кадра

                % Определение положения центра символов
                if strcmp(obj.WaveformType, 'FBMC')
                    M = obj.OverlapFactor;
                    SymbolCenter = SymbolIdx * N + M*N/2;
                else
                    SymbolCenter = SymbolIdx * (N + obj.LenCP) ...
                        + obj.LenCP + (N - 1)/2;
                end

                % Фазовый набег к центру каждого символа
                Phase = 2*pi*NormFreqOffset * SymbolCenter / N;

                % Компенсация фазового поворота
                GridFD = GridFD .* exp(-1j * Phase);

            end
    end

    methods (Access = private)
        function Spectrum = buildSpectrum(obj, InData)
            % Собираю матрицу [NumFFT, LenFrame] с пилотами и данными
            Spectrum = zeros(obj.NumFFT, obj.LenFrame);
            % Указатель на текущую позицию в массиве символов данных 
            Pntr     = 1;
            % Счетчик символов с пилотами
            pFlagIdx = 1;

            for symIdx = 1 : obj.LenFrame
                SymSpec = zeros(obj.NumFFT, 1);

                if ismember(symIdx, obj.pilotFlags)
                    % Индексы пилотов в массиве PilotSyms
                        startIdx = (pFlagIdx - 1) * obj.NumPCperSym + 1;
                        endIdx   =  pFlagIdx      * obj.NumPCperSym;

                    % Заполнение пилотами
                        if ismember(symIdx, obj.PilotNumbersOdd)
                            SymSpec(obj.pIdx) = ...
                                obj.PilotAmp * obj.PilotSyms(startIdx : endIdx);
                        else
                            SymSpec(obj.pIdxShift) = ...
                                obj.PilotAmp * obj.PilotSyms(startIdx : endIdx);
                        end
                    % Заполнение данными 
                        allIdx  = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;
                        freeIdx = allIdx( SymSpec( allIdx ) == 0 );
                        SymSpec( freeIdx ) = obj.DataAmpOnPilotSym * ...
                            InData( Pntr : Pntr + obj.CutNumDCperSym - 1 );

                        pFlagIdx = pFlagIdx + 1;
                        Pntr     = Pntr + obj.CutNumDCperSym;
                else
                    scIdx = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;
                    SymSpec(scIdx) = InData( Pntr : Pntr + obj.NumSC - 1 );
                    Pntr = Pntr + obj.NumSC;
                end
                
                Spectrum(:, symIdx) = SymSpec;
            end
        end

        function Frame = assembleOFDMFrame(obj, Spectrum)
            % Выделение памяти под OFDM кадр 
            FrameOFDM = zeros(obj.NumFFT + obj.LenCP, obj.LenFrame);

            for symIdx = 1 : obj.LenFrame
                % IFFT и добавление циклического префикса
                tdSymOFDM    = ifft(ifftshift( Spectrum(:, symIdx) )) * sqrt(obj.NumFFT);
                CyclicPrefix = tdSymOFDM( end - obj.LenCP + 1 : end );
                % Фомрирование кадра
                FrameOFDM(:, symIdx) = [ CyclicPrefix; tdSymOFDM ]; 
            end

            % Вытягивание в строку
            Frame = FrameOFDM(:).';
        end

        function Frame = assembleFBMCFrame(obj, Spectrum)
        % FBMC кадр: 
        % 1. IFFT
        % 2. Повтор M раз
        % 3. Умножение на прототипный фильтр 
        % 4. Перекрытие 
            M     = obj.OverlapFactor;
            N     = obj.NumFFT;
            Frame = zeros(1, obj.FrameLenSamples);

            for symIdx = 1 : obj.LenFrame
                tdSym   = ifft( ifftshift(Spectrum(:, symIdx)) ) * sqrt(N);
                tdLong  = repmat(tdSym, M, 1) / M;
                fbmcSym = tdLong .* obj.FilterTaps;

                offset = (symIdx - 1) * N;
                idx    = offset + 1 : offset + M*N;
                Frame(idx) = Frame(idx) + fbmcSym.';
            end
        end

        function v = calibrateSelfInterf(obj)
            % Полка собственной интерференции прототипного фильтра 
            % Зависит только непосредственно самого фильтра и приемника
            % Вычисляется перед главным циклом 

            NumDC = obj.CutNumDCperSym * length(obj.pilotFlags) + ...
                obj.NumSC * (obj.LenFrame - length(obj.pilotFlags));

            % Известные QPSK-символы единичной средней мощности 
            txSyms = ((2*randi([0 1], NumDC, 1) - 1) + ...
                1i *  (2*randi([0 1], NumDC, 1) - 1) ) / sqrt(2);

            frame = obj.StepTx(txSyms);
            Grid = obj.fbmcToGrid(frame);
            rxSyms = obj.extractDataFromGrid(Grid, ...
                ones(obj.NumSC, obj.LenFrame));

            v = mean(abs(rxSyms - txSyms).^2);
        end
        
        function taps = loadFilter(obj)
        % Выбор коэффициентов конкретного импульса 
            switch obj.PrototypeFilter
                case 'IOTA'
                    center   = 1;
                    oneSided = [-0.875450, 0.481361, -0.163639, 0.0343042, ...
                                0.013840, -0.019876, 0.016883, -0.007068, ...
                                0.002515, 0.000209];
                    applyFreqSamplingSign = true;
        
                case 'Case-A'
                    center   = 1;
                    oneSided = [-0.9374,  0.6298, -0.2550,  0.0070,  0.1971, ...
                                -0.1752,  0.0615,  0.0069, -0.1145,  0.0778, ...
                                -0.0137, -0.0132,  0.0618, -0.0350];
                    applyFreqSamplingSign = true;

                case 'Kim Han'
                    center   = 1;
                    oneSided = [-1.0570, 0.6257, -0.1257, 0.0228, 0.1771, -0.1419];
                    applyFreqSamplingSign = true;
        
                case 'Case-B'
                    center   = 1;
                    oneSided = [-0.9602,  0.6370, -0.2413,  0.0130,  0.2193, ...
                                -0.1923,  0.0458, -0.0102, -0.1252,  0.0930, ...
                                 0.0135,  0.0056,  0.0504, -0.0505];
                    applyFreqSamplingSign = true;

                case 'Case-C'
                    center   = 1;
                    oneSided = [-0.9930,  0.6383, -0.1840,  0.0091,  0.1905, ...
                                -0.2031,  0.0005, -0.0101, -0.0664,  0.1107, ...
                                 0.0443,  0.0156,  0.0042, -0.0555];
                    applyFreqSamplingSign = true;

                case 'Custom'
                    center   = obj.CustomCoeffs(1);
                    oneSided = obj.CustomCoeffs(2:end);
                    applyFreqSamplingSign = false;
        
                otherwise
                    error ('ClassSig:loadFilter', ...
                        'Unknown PrototypeFilter: %s', obj.PrototypeFilter);
            end

            taps = obj.buildPrototype(oneSided, center, applyFreqSamplingSign);
        end

        function taps = buildPrototype(obj, oneSided, center, applyFreqSamplingSign)
        % Функция выполняет построения иимпульса по коэффициентам на входе
            M = obj.OverlapFactor;
            N = obj.NumFFT;
            
            % Переход к симметричному набору коэффициентов 
                Hk = [fliplr(oneSided), center, oneSided];
                if applyFreqSamplingSign
                    freqBinIdx = -length(oneSided) : length(oneSided);
                    Hk = Hk .* (-1).^freqBinIdx;
                end
            
            % Центр спектра длины N*M
                Lpad = N*M/2 - length(oneSided);
                Sp   = [zeros(1, Lpad), Hk, zeros(1, Lpad - 1)];
            
            % Формирование импульса
                Pulse = ifft(ifftshift(Sp));

            % Центрирование импульса 
                Pulse = fftshift(Pulse);

            % Перевод в столбец и нормировка 
                Pulse = Pulse(:);
                taps = Pulse / norm( Pulse ) * sqrt(M * N);
        end

        function GridFD = ofdmToGrid(obj, InData)
        % OFDM прием: 
        % 1. reshape 
        % 2. Удаление CP
        % 3. FFT с нормировкой 
        % Возвращает матрицу [NumFFT, LenFrame] в частотной области 
            RxFrame = ...
                    reshape(InData(:), obj.NumFFT + obj.LenCP, obj.LenFrame);
            GridFD = zeros(obj.NumFFT, obj.LenFrame);

            for symIdx = 1 : obj.LenFrame
                % Удаление CP
                Sym   = RxFrame( obj.LenCP + 1 : end, symIdx );
                GridFD(:, symIdx) = fftshift( fft(Sym) ) / sqrt(obj.NumFFT);
            end
        end

        function GridFD = fbmcToGrid(obj, InData)
        % FBMC прием: 
        % 1. Беру окно длиной M * NumFFT 
        % 2. Согласованная фильтрация
        % 3. FFT длины M * NumFFT
        % 4. Прореживаю спектр в M раз 
        % 5. Получаю ресурсную сетку [NumFFT, LenFrame]
            M = obj.OverlapFactor;
            N = obj.NumFFT;

            InData = InData(:); % на всякий случай 
            GridFD = zeros(N, obj.LenFrame);

            for symIdx = 1 : obj.LenFrame
                % Окно во времени, начинается с (symIdx - 1) * N
                    offset   = (symIdx - 1) * N;
                    window   = InData(offset + 1 : offset + M*N);
                % Согласованная фильтрация
                    filtered = window .* obj.FilterTaps;
                % FFT
                    fdLong   = fftshift( fft( filtered ) ) / sqrt(N);
                % Прореживание: каждый M-й бит
                    dc_long  = M*N/2 + 1;
                % Индексы N точек: от dc_long - (N/2)*M с шагом M
                    idx      = dc_long + (-N/2 : N/2 - 1) * M;
                    GridFD(:, symIdx) = fdLong(idx);
            end
        end

        function [OutData, NoiseVar] = extractDataFromGrid(obj, GridFD, NoiseVarIn)
        % Извлечение данных и пилотов из частотной сетки 
            % Выделение памяти 
            NumDCperFrame = obj.CutNumDCperSym * length(obj.pilotFlags) + ...
                            obj.NumSC * (obj.LenFrame - length(obj.pilotFlags));
            RxDataSyms    = zeros(NumDCperFrame, 1);
            NoiseVar  = zeros( size( RxDataSyms ) );

            Pntr     = 1;
            pFlagIdx = 1;

            for symIdx = 1 : obj.LenFrame
                fdSym = GridFD(:, symIdx);

                if ismember(symIdx, obj.pilotFlags)
                    allIdx   = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;

                    if ismember(symIdx, obj.PilotNumbersOdd)
                        dataIdx = setdiff(allIdx, obj.pIdx);
                    else
                        dataIdx = setdiff(allIdx, obj.pIdxShift);
                    end

                    RxDataSyms(Pntr : Pntr + obj.CutNumDCperSym - 1) = ...
                        fdSym(dataIdx) / obj.DataAmpOnPilotSym;
                    NoiseVar(Pntr : Pntr + obj.CutNumDCperSym - 1) = ...
                        NoiseVarIn(dataIdx - obj.NumGI, symIdx) / obj.DataAmpOnPilotSym^2;

                    pFlagIdx = pFlagIdx + 1;
                    Pntr = Pntr + obj.CutNumDCperSym; 
                else
                    scIdxs = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;
                    RxDataSyms(Pntr : Pntr + obj.NumSC - 1) = fdSym(scIdxs);
                    NoiseVar(Pntr : Pntr + obj.NumSC - 1) = ...
                        NoiseVarIn(:, symIdx);                    

                    Pntr = Pntr + obj.NumSC; 
                end
            end

            OutData = RxDataSyms;
        end
    end     % Конец блока methods (private)
end