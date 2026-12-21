clear; clc; close all;

ProjectRoot = fileparts(fileparts(mfilename('fullpath')));

addpath(fullfile(ProjectRoot, 'Classes'));
addpath(fullfile(ProjectRoot, 'Functions'));

%% Параметры моделирования
    Params.Sig.WaveformType = 'FBMC';
    Params.Sig.NumFFT       = 2048;
    Params.Sig.NumSC        = 400;
    Params.Sig.LenCP        = 0;
    Params.Sig.LenFrame     = 14;
    Params.Sig.UsePilots    = false;

    Params.Sig.OverlapFactor     = 4;
    Params.Sig.PrototypeFilter   = 'Kim Han';
    Params.Sig.AccountSelfInterf = false;

    NormFreqOffsets = [0.01 0.02 0.05 0.1];

    Params.Mapper.ModulationOrder = 4;
    Params.Mapper.isTransparent   = false;

    Params.Encoder.isTransparent = true;

    Params = SetParams(Params, 1, 'Russian');
    Params = CalcAndCheckParams(Params, 'Russian');
    
    Sig = ClassSig(Params, 'Russian');    

%% Сформируем FBMC-сигнал
    N = Sig.NumFFT;
    M = Sig.OverlapFactor;

    ActiveSubcarrier = 214;
    ActiveSymbol     = 7;

    TxGrid = zeros(Sig.NumSC, Sig.LenFrame);
    TxGrid(ActiveSubcarrier, ActiveSymbol) = 1;

    TxSignal = Sig.StepTx(TxGrid(:));

    SubcarrierIdx = Sig.NumGI + ActiveSubcarrier;

    % Гипотезы 2:
    %   1. Центр находится посередине интервала из MN отсчетов;
    %   2. Центр соответствующий отсчету, относительно которого формируется
    %      импульс при использовании fftshift.

%% Определение центра импульса
    SymbolStart = (ActiveSymbol - 1) * N;

    SymbolCenter1 = SymbolStart + (M*N - 1)/2;
    SymbolCenter2 = SymbolStart +  M*N/2;

    SampleIdx = 0 : length(TxSignal) - 1;

%% Проверка фазового поворота 
    NumOffsets = length(NormFreqOffsets);

    Amplitude   = zeros(NumOffsets, 1);
    PhaseModel  = zeros(NumOffsets, 1);
    PhaseAfter1 = zeros(NumOffsets, 1);
    PhaseAfter2 = zeros(NumOffsets, 1);

    PhaseAfterMethod = zeros(NumOffsets, 1);

    for i = 1 : NumOffsets
        
        Offset = NormFreqOffsets(i);
        
        % Внесение доплеровского смещения
        DopplerRotation = exp(1j*2*pi*Offset*SampleIdx/N);
        RxSignal = TxSignal .* DopplerRotation;

        % Демодуляция
        RxGrid = Sig.toGrid(RxSignal);
        RxSymbol = RxGrid(SubcarrierIdx, ActiveSymbol);

        % Амплитуда и фаща принятого символа
        Amplitude(i)  = abs(RxSymbol);
        PhaseModel(i) = rad2deg(angle(RxSymbol));

        % Теоретический фазовый поворот
        Phase1 = 2*pi*Offset*SymbolCenter1/N;
        Phase2 = 2*pi*Offset*SymbolCenter2/N;

        % Компенсация
        RxComp1 = RxSymbol * exp(-1j*Phase1);
        RxComp2 = RxSymbol * exp(-1j*Phase2);

        % Остаточная фаза
        PhaseAfter1(i) = rad2deg(angle(RxComp1));
        PhaseAfter2(i) = rad2deg(angle(RxComp2));

        RxGridComp = Sig.compensateDoppler(RxGrid, Offset);
        
        RxSymbolComp = RxGridComp(SubcarrierIdx, ActiveSymbol);
        
        PhaseAfterMethod(i) = rad2deg(angle(RxSymbolComp));
    end

%% Результаты
    Offset = NormFreqOffsets.';
    Result = table(Offset, Amplitude, PhaseModel, PhaseAfter1, PhaseAfter2, PhaseAfterMethod);

    format long g
    disp(Result);