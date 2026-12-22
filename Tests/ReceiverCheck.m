clear; clc; close all;

ProjectRoot = fileparts(fileparts(mfilename('fullpath')));

addpath(fullfile(ProjectRoot, 'Classes'));
addpath(fullfile(ProjectRoot, 'Functions'));

rng(1);

%% Параметры моделирования

    Params.Sig.WaveformType      = 'FBMC';
    Params.Sig.NumFFT            = 2048;
    Params.Sig.NumSC             = 400;
    Params.Sig.LenCP             = 144;
    Params.Sig.LenFrame          = 14;
    Params.Sig.UsePilots         = true;
    Params.Sig.OverlapFactor     = 4;
    Params.Sig.PrototypeFilter   = 'Custom';
    Params.Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];

    Params.Sig.AccountSelfInterf = false;

    Params.Mapper.ModulationOrder = 16;
    Params.Mapper.isTransparent   = false;

    Params.Encoder.isTransparent     = true;
    Params.Interleaver.isTransparent = true;

    Params.Channel.Type           = 'Fading';
    Params.Channel.FadingType     = 'EPA';
    Params.Channel.DopplerFreq    = 5;
    Params.Channel.NormFreqOffset = 0.05;
    Params.Channel.isTransparent  = false;

    Params.ChEstimator.Type          = 'Ideal';
    Params.ChEstimator.isTransparent = false;

    Params.Equalizer.Type          = 'ZF';
    Params.Equalizer.isTransparent = false;

%% Инициализация объектов

    Params = SetParams(Params, 1, 'Russian');
    Params = CalcAndCheckParams(Params, 'Russian');

    Objs.Sig = ClassSig(Params, 'Russian');

    Objs.ChEstimator = ClassChEstimator( ...
        Params, Objs, 'Russian');

    Objs.Equalizer = ClassEqualizer( ...
        Params, Objs, 'Russian');

%% Формирование передаваемого сигнала

    ModOrder = Params.Mapper.ModulationOrder;

    NumDataSymbols = Params.Sig.NumBits4DC / log2(ModOrder);

    TxData = qammod( ...
        randi([0 ModOrder-1], NumDataSymbols, 1), ...
        ModOrder, 'UnitAveragePower', true);

    TxSignal = Objs.Sig.StepTx(TxData);

    TxGrid = Objs.Sig.StepRx(TxSignal);

    ScIdx = Objs.Sig.NumGI + (1:Objs.Sig.NumSC);

%% Формирование искусственной характеристики канала

    NumSC    = Objs.Sig.NumSC;
    LenFrame = Objs.Sig.LenFrame;

    Amplitude = 0.2 + 0.8 * rand(NumSC, LenFrame);
    Phase = 2*pi * rand(NumSC, LenFrame);

    H = Amplitude .* exp(1j * Phase);

    RxGrid = TxGrid;

    RxGrid(ScIdx,:) = TxGrid(ScIdx,:) .* H;

    NoiseVarIn = 0.01;

%% Эквализация

    [EqGrid, NoiseVarOut] = Objs.Equalizer.Step( ...
        RxGrid, H, NoiseVarIn);

%% Проверка результатов

    NoiseVarTheory = NoiseVarIn ./ Amplitude.^2;

    GridError = max(abs(EqGrid - TxGrid), [], 'all');

    NoiseError = max(abs( ...
        NoiseVarOut - NoiseVarTheory), [], 'all');

    fprintf('\nПроверка эквалайзера ZF\n');
    fprintf('----------------------------------------\n');
    fprintf('Тип сигнала:              %s\n', ...
        Params.Sig.WaveformType);
    fprintf('Ошибка эквализации:       %.4e\n', GridError);
    fprintf('Ошибка пересчета шума:    %.4e\n', NoiseError);
    fprintf('Минимальная дисперсия:    %.6f\n', ...
        min(NoiseVarOut, [], 'all'));
    fprintf('Максимальная дисперсия:   %.6f\n', ...
        max(NoiseVarOut, [], 'all'));

%% Проверка идеальной оценки канала

    N = Objs.Sig.NumFFT;

    % Параметры многолучевого канала
    PathGain1 = 1;
    PathGain2 = 0.5 * exp(1j*pi/4);

    PathDelay = 10;
    FilterDelay = 3;

    NumSamples = numel(TxSignal);

    % Формирование коэффициентов усиления лучей
    ICP.PathGains = repmat( ...
        [PathGain1, PathGain2], NumSamples, 1);

    % Задержка фильтра
    ICP.FilterDelay = FilterDelay;

    % Формирование импульсных характеристик лучей
    FilterLen = FilterDelay + PathDelay + 1;

    ICP.ChannelFiltCoeff = zeros(FilterLen, 2);

    ICP.ChannelFiltCoeff(FilterDelay + 1, 1) = 1;

    ICP.ChannelFiltCoeff( ...
        FilterDelay + PathDelay + 1, 2) = 1;

%% Теоретическая частотная характеристика канала

    SubcarrierIdx = (ScIdx - (N/2 + 1)).';

    HTheory = PathGain1 + PathGain2 .* ...
        exp(-1j*2*pi*SubcarrierIdx*PathDelay/N);

    HTheory = repmat(HTheory, 1, LenFrame);

%% Идеальная оценка канала

    HIdeal = Objs.ChEstimator.Step(TxGrid, ICP);

    EstimationError = max(abs( ...
        HIdeal - HTheory), [], 'all');

    fprintf('\nПроверка идеальной оценки канала\n');
    fprintf('----------------------------------------\n');
    fprintf('Тип сигнала:             %s\n', ...
        Params.Sig.WaveformType);
    fprintf('Ошибка оценки канала:    %.4e\n', ...
        EstimationError);

%% Визуализация оценки канала

    figure;
    tiledlayout(2, 1);

    % АЧХ
    nexttile;

    plot(SubcarrierIdx, abs(HTheory(:,1)), ...
        'b-', 'LineWidth', 1.5);
    hold on;

    plot(SubcarrierIdx, abs(HIdeal(:,1)), ...
        'r--', 'LineWidth', 1.5);

    grid on;
    xlabel('Номер поднесущей');
    ylabel('|H[k]|');
    title('Амплитудно-частотная характеристика');
    legend('Теория', 'Идеальная оценка');

    % ФЧХ
    nexttile;

    plot(SubcarrierIdx, rad2deg(angle(HTheory(:,1))), ...
        'b-', 'LineWidth', 1.5);
    hold on;

    plot(SubcarrierIdx, rad2deg(angle(HIdeal(:,1))), ...
        'r--', 'LineWidth', 1.5);

    grid on;
    xlabel('Номер поднесущей');
    ylabel('Фаза, град.');
    title('Фазочастотная характеристика');
    legend('Теория', 'Идеальная оценка');

%% Проверка временной привязки идеальной оценки

    SampleIdx = (0 : NumSamples - 1).';
    
    FilterDelay = 3;
    
    ICP.PathGains = 1 + SampleIdx / N;
    
    ICP.FilterDelay = FilterDelay;
    
    ICP.ChannelFiltCoeff = zeros(FilterDelay + 1, 1);
    ICP.ChannelFiltCoeff(end) = 1;
    
    HIdealTime = Objs.ChEstimator.Step(TxGrid, ICP);

%% Теоретическое положение центров символов

    SymbolIdx = 0 : LenFrame - 1;

    if strcmp(Params.Sig.WaveformType, 'FBMC')

        M = Params.Sig.OverlapFactor;

        SymbolCenter = SymbolIdx * N + M*N/2;

    else

        CP = Params.Sig.LenCP;

        SymbolCenter = SymbolIdx * (N + CP) ...
                     + CP + (N - 1)/2;

    end

    ExpectedSample = floor(SymbolCenter) + FilterDelay;

%% Определение отсчетов, выбранных оценщиком

    EstimatedSample = (real(HIdealTime(1,:)) - 1) * N;

    SampleError = EstimatedSample - ExpectedSample;

    SymbolNumber = (1 : LenFrame).';

    ResultsTime = table( ...
        SymbolNumber, ...
        SymbolCenter.', ...
        ExpectedSample.', ...
        EstimatedSample.', ...
        SampleError.', ...
        'VariableNames', { ...
        'Symbol', ...
        'Center', ...
        'Expected', ...
        'Estimated', ...
        'Error'});

    disp(ResultsTime);

    fprintf('Максимальная ошибка привязки: %.4e отсч.\n', ...
        max(abs(SampleError)));

%% Проверка оценки Genie

    ParamsGenie = Params;
    ParamsGenie.ChEstimator.Type = 'Genie';

    GenieEstimator = ClassChEstimator( ...
        ParamsGenie, Objs, 'Russian');

    FadedGrid = TxGrid;

    FadedGrid(ScIdx,:) = TxGrid(ScIdx,:) .* H;

    ICPGenie.TxGrid    = TxGrid;
    ICPGenie.FadedGrid = FadedGrid;

    NoiseVar = 0.01;

    NoiseGrid = sqrt(NoiseVar/2) * ...
        (randn(size(TxGrid)) + 1j*randn(size(TxGrid)));

    RxGridGenie = FadedGrid + NoiseGrid;

    HGenie = GenieEstimator.Step( ...
        RxGridGenie, ICPGenie);

    GenieError = max(abs(HGenie - H), [], 'all');

    fprintf('\nПроверка оценки Genie\n');
    fprintf('----------------------------------------\n');
    fprintf('Тип сигнала:             %s\n', ...
        Params.Sig.WaveformType);
    fprintf('Ошибка оценки канала:    %.4e\n', ...
        GenieError);

    [EqGridGenie, NoiseVarGenie] = ...
        Objs.Equalizer.Step( ...
        FadedGrid, HGenie, NoiseVar);

    EqErrorGenie = max(abs( ...
        EqGridGenie - TxGrid), [], 'all');

    NoiseErrorGenie = max(abs( ...
        NoiseVarGenie - NoiseVar ./ abs(H).^2), [], 'all');

    fprintf('Ошибка эквализации:      %.4e\n', ...
        EqErrorGenie);

    fprintf('Ошибка пересчета шума:   %.4e\n', ...
        NoiseErrorGenie);

%% Проверка оценки канала по пилотам

    ParamsPilots = Params;
    ParamsPilots.ChEstimator.Type = 'Pilots';

    PilotEstimator = ClassChEstimator( ...
        ParamsPilots, Objs, 'Russian');

%% Идеальный канал без шума

    RxGridPilots = TxGrid;

    HPilots = PilotEstimator.Step( ...
        RxGridPilots, struct());

    HReference = ones(NumSC, LenFrame);

    EstimationError = HPilots - HReference;

    MaxError = max(abs(EstimationError), [], 'all');

    MeanError = mean(abs(EstimationError), 'all');

    MSE = mean(abs(EstimationError).^2, 'all');

    MSEdB = 10*log10(MSE);

    fprintf('\nПроверка оценки по пилотам\n');
    fprintf('----------------------------------------\n');
    fprintf('Тип сигнала:             %s\n', ...
        Params.Sig.WaveformType);
    fprintf('Максимальная ошибка:     %.4e\n', MaxError);
    fprintf('Средний модуль ошибки:   %.4e\n', MeanError);
    fprintf('MSE:                     %.4e\n', MSE);
    fprintf('MSE, дБ:                 %.4f\n', MSEdB);

%% Визуализация оценки канала по пилотам

    figure;
    tiledlayout(2, 1);

    % Амплитуда
    nexttile;

    imagesc(1:LenFrame, SubcarrierIdx, abs(HPilots));

    axis xy;
    colorbar;
    clim([0.5 1.5]);

    xlabel('Номер символа');
    ylabel('Номер поднесущей');
    title('Модуль оценки частотной характеристики');

    % Фаза
    nexttile;

    imagesc(1:LenFrame, SubcarrierIdx, ...
        rad2deg(angle(HPilots)));

    axis xy;
    colorbar;
    clim([-45 45]);

    xlabel('Номер символа');
    ylabel('Номер поднесущей');
    title('Фаза оценки частотной характеристики, град.');

    sgtitle(['Оценка по пилотам. ', ...
        Params.Sig.WaveformType]);

%% Распределение ошибки оценки по символам

    MSEPerSymbol = mean(abs(EstimationError).^2, 1);

    MSEPerSymboldB = 10*log10(MSEPerSymbol);

    ResultsMSE = table( ...
        (1:LenFrame).', ...
        MSEPerSymbol.', ...
        MSEPerSymboldB.', ...
        'VariableNames', ...
        {'Symbol', 'MSE', 'MSEdB'});

    disp(ResultsMSE);

%% Проверка оценки при отсутствии информационных символов

    ZeroData = zeros(size(TxData));

    PilotOnlySignal = Objs.Sig.StepTx(ZeroData);

    PilotOnlyGrid = Objs.Sig.StepRx(PilotOnlySignal);

    HPilotOnly = PilotEstimator.Step( ...
        PilotOnlyGrid, struct());

    PilotOnlyError = HPilotOnly - HReference;

    PilotOnlyMSE = mean(abs(PilotOnlyError).^2, 'all');

    PilotOnlyMaxError = max(abs(PilotOnlyError), [], 'all');

    fprintf('\nОценка при отсутствии информационных символов\n');
    fprintf('----------------------------------------\n');
    fprintf('Максимальная ошибка:    %.4e\n', PilotOnlyMaxError);
    fprintf('MSE:                    %.4e\n', PilotOnlyMSE);
    fprintf('MSE, дБ:                %.4f\n', ...
        10*log10(PilotOnlyMSE));

%% Проверка оценки постоянного комплексного коэффициента

    HConst = 0.5 * exp(1j*pi/4);

    RxGridConst = TxGrid * HConst;

    HPilotsConst = PilotEstimator.Step( ...
        RxGridConst, struct());

    % Ожидаемая оценка с учетом собственной интерференции
    HPilotsExpected = HPilots * HConst;

    % Проверка линейности оценщика
    LinearityError = max(abs( ...
        HPilotsConst - HPilotsExpected), [], 'all');

    % Ошибка относительно истинного канала
    ConstMSE = mean(abs(HPilotsConst - HConst).^2, 'all');

    % Нормированная среднеквадратическая ошибка
    ConstNMSE = ConstMSE / abs(HConst)^2;

    fprintf('\nОценка постоянного комплексного канала\n');
    fprintf('----------------------------------------\n');
    fprintf('Ошибка линейности:       %.4e\n', LinearityError);
    fprintf('MSE, дБ:                 %.4f\n', ...
        10*log10(ConstMSE));
    fprintf('NMSE, дБ:                %.4f\n', ...
        10*log10(ConstNMSE));

%% Проверка двумерной интерполяции

    FreqAxis = linspace(-1, 1, NumSC).';
    TimeAxis = linspace(-1, 1, LenFrame);

    HLinear = 1 + 0.3*FreqAxis + 0.2*TimeAxis ...
            + 1j*(0.2*FreqAxis - 0.3*TimeAxis);

    Sig = Objs.Sig;

    CleanPilotGrid = zeros(N, LenFrame);

    for ps = 1:length(Sig.pilotFlags)

        SymIdx = Sig.pilotFlags(ps);

        StartIdx = (ps-1)*Sig.NumPCperSym + 1;
        EndIdx   = ps*Sig.NumPCperSym;

        PilotSymbols = Sig.PilotAmp * ...
            Sig.PilotSyms(StartIdx:EndIdx);

        if ismember(SymIdx, Sig.PilotNumbersOdd)
            PilotIdx = Sig.pIdx;
        else
            PilotIdx = Sig.pIdxShift;
        end

        CleanPilotGrid(PilotIdx, SymIdx) = PilotSymbols(:);

    end

    RxGridLinear = CleanPilotGrid;

    RxGridLinear(ScIdx,:) = ...
        CleanPilotGrid(ScIdx,:) .* HLinear;

    HLinearEst = PilotEstimator.Step( ...
        RxGridLinear, struct());

    LinearError = HLinearEst - HLinear;

    MaxLinearError = max(abs(LinearError), [], 'all');

    InterpError = max(abs( ...
        LinearError(:,1:12)), [], 'all');

    ExtrapError = max(abs( ...
        LinearError(:,13:14)), [], 'all');

    fprintf('\nПроверка двумерной интерполяции\n');
    fprintf('----------------------------------------\n');
    fprintf('Максимальная ошибка:      %.4e\n', MaxLinearError);
    fprintf('Ошибка на символах 1–12:  %.4e\n', InterpError);
    fprintf('Ошибка экстраполяции:     %.4e\n', ExtrapError);


%% Визуализация двумерной интерполяции

    figure;
    tiledlayout(1, 2);

    nexttile;

    surf(1:LenFrame, SubcarrierIdx, abs(HLinear), ...
        'EdgeColor', 'none');

    xlabel('Номер символа');
    ylabel('Номер поднесущей');
    zlabel('|H|');
    title('Истинная характеристика');
    colorbar;
    view(45, 30);

    nexttile;

    surf(1:LenFrame, SubcarrierIdx, abs(HLinearEst), ...
        'EdgeColor', 'none');

    xlabel('Номер символа');
    ylabel('Номер поднесущей');
    zlabel('|H|');
    title('Оценка по пилотам');
    colorbar;
    view(45, 30);

    sgtitle('Проверка двумерной интерполяции');

%% Сопоставление приемных трактов

    Objs.Encoder = ClassEncoder(Params, 'Russian');

    Objs.Mapper = ClassMapper(Params, 'Russian');

    Objs.Channel = ClassChannel(Params, Objs, 'Russian');

    h2dB = 15;

    NormFreqOffset = Params.Channel.NormFreqOffset;

%% Прохождение сигнала через канал

    [RxSignal, ICPChannel] = Objs.Channel.Step( ...
        TxSignal, h2dB);

%% Подготовка дополнительных данных для Genie

    ICPChannel.TxGrid = ...
        Objs.Sig.StepRx(ICPChannel.TxSignal);

    ICPChannel.FadedGrid = ...
        Objs.Sig.StepRx(ICPChannel.FadedSignal);

    ICPChannel.FadedGrid = ...
        Objs.Sig.compensateDoppler( ...
            ICPChannel.FadedGrid, NormFreqOffset);

%% Перебор методов оценки канала

    Estimators = { ...
        Objs.ChEstimator, ...
        GenieEstimator, ...
        PilotEstimator};

    EstimatorNames = {'Ideal', 'Genie', 'Pilots'};



        Estimator = Estimators{EstIdx};

%% Новый приемный тракт

    % Демодуляция
    RxGridNew = Objs.Sig.StepRx(RxSignal);

    % Компенсация фазового поворота
    RxGridNew = Objs.Sig.compensateDoppler( ...
        RxGridNew, NormFreqOffset);

    % Оценка канала
    HNew = Estimator.Step( ...
        RxGridNew, ICPChannel);

    % Эквализация
    [EqGridNew, NoiseVarNew] = ...
        Objs.Equalizer.Step( ...
            RxGridNew, HNew, ICPChannel.NoiseVar);

    % Извлечение информационных символов
    [RxDataNew, NoiseVarNew] = ...
        Objs.Sig.extractDataFromGrid( ...
            EqGridNew, NoiseVarNew);  

%% Комплексная проверка приемного тракта

    Objs.Encoder = ClassEncoder(Params, 'Russian');
    Objs.Mapper  = ClassMapper(Params, 'Russian');

    Objs.Channel = ClassChannel(Params, Objs, 'Russian');

    h2dB = 15;

    NormFreqOffset = Params.Channel.NormFreqOffset;

    % Прохождение сигнала через канал
    [RxSignal, ICPChannel] = Objs.Channel.Step( ...
        TxSignal, h2dB);

    % Демодуляция переданного сигнала
    ICPChannel.TxGrid = ...
        Objs.Sig.StepRx(ICPChannel.TxSignal);

    % Демодуляция сигнала до добавления шума
    ICPChannel.FadedGrid = ...
        Objs.Sig.StepRx(ICPChannel.FadedSignal);

    % Компенсация фазового поворота
    ICPChannel.FadedGrid = ...
        Objs.Sig.compensateDoppler( ...
            ICPChannel.FadedGrid, NormFreqOffset);

    % Демодуляция принятого сигнала
    RxGrid = Objs.Sig.StepRx(RxSignal);

    RxGrid = Objs.Sig.compensateDoppler( ...
        RxGrid, NormFreqOffset);

    % Оценка канала
    HGenie = GenieEstimator.Step(RxGrid, ICPChannel);

    % Эквализация сигнала без шума
    [EqGrid, NoiseVarGrid] = Objs.Equalizer.Step( ...
        ICPChannel.FadedGrid, HGenie, ICPChannel.NoiseVar);

    % Проверка восстановления активных поднесущих
    GridError = max(abs( ...
        EqGrid(ScIdx,:) - ICPChannel.TxGrid(ScIdx,:)), ...
        [], 'all');

    % Проверка пересчета дисперсии шума
    NoiseVarTheory = ICPChannel.NoiseVar ./ abs(HGenie).^2;

    NoiseError = max(abs( ...
        NoiseVarGrid - NoiseVarTheory), [], 'all');

    fprintf('\nКомплексная проверка приемного тракта\n');
    fprintf('----------------------------------------\n');
    fprintf('Тип сигнала:             %s\n', ...
        Params.Sig.WaveformType);
    fprintf('Ошибка восстановления:   %.4e\n', GridError);
    fprintf('Ошибка дисперсии шума:   %.4e\n', NoiseError);
