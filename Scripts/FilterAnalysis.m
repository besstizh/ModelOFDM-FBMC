clear; clc; close all;

ProjectRoot = fileparts(fileparts(mfilename('fullpath')));

addpath(fullfile(ProjectRoot, 'Functions'));

%% Исходные параметры
    SpectrumFFTSize = 2^20;
    NumFFT = 2048;

    SpectrumLevels = 10 : 10 : 100;
    NumLevels = numel(SpectrumLevels);

    EnergyLevels    = [90 95 99 99.9 99.99 99.999];
    NumEnergyLevels = numel(EnergyLevels); 

    NumLobes = 3;

    FilterNames = { ...      
        'KimHan_A', ...
        'KimHan_B', ...
        'KimHan_C', ...
        'IOTA', ...
        'g2_L4', ...
        'g3_L4', ...
        'g4_L4', ...
        'g5_L4', ...
        'g6_L4', ...
        'g7_L4', ...
        'g8_L4', ...
        'g9_L4', ...
        'g2_L8', ...
        'g3_L8', ...
        'g4_L8', ...
        'g5_L8', ...
        'g6_L8', ...
        'g7_L8', ...
        'g8_L8', ...
        'g9_L8', ...
        'g2_L16', ...
        'g3_L16', ...
        'g4_L16', ...
        'g5_L16', ...
        'g6_L16', ...
        'g7_L16', ...
        'g8_L16'};

    NumFilters = numel(FilterNames);

%% Восстановление формирующих импульсов

    Filters = cell(NumFilters, 1);
    Pulses  = cell(NumFilters, 1);

    for i = 1:NumFilters

        Filters{i} = GetPrototypeFilter(FilterNames{i});

        Pulses{i} = BuildPrototypeFilter(Filters{i}, NumFFT);

    end

%% Визуализация

    figure;
    hold on;
    grid on;
    box on;

    for i = 1:NumFilters

        Pulse = Pulses{i};

        NumSamples = numel(Pulse);

        n = (-NumSamples/2 : NumSamples/2-1).';

        t = n / NumFFT;

        plot(t, real(Pulse)*sqrt(NumFFT), ...
            'LineWidth', 1.5, ...
            'DisplayName', FilterNames{i});

    end

    xline(0, 'k--', 'HandleVisibility', 'off');
    yline(0, 'k--', 'HandleVisibility', 'off');

    xlabel('Нормированное время, t/T');
    ylabel('g(t)');
    title('Формирующие импульсы FBMC-QAM');

    legend('Interpreter', 'none', 'Location', 'best');

    xlim([-8 8]);
    xticks(-8:1:8);

% Cпектры формирующих импульсов

    figure;
    hold on;
    grid on;
    box on;

    MainLobeWidthSC   = zeros(NumFilters, 1);
    SidelobeLevelDb   = zeros(NumFilters, 1);
    SidelobeFreqSC    = zeros(NumFilters, 1);
    BandwidthSC       = zeros(NumFilters, NumLevels);
    EnergyBandwidthSC = zeros(NumFilters, NumEnergyLevels);
    InBandEnergy      = zeros(NumFilters, 1);
    OutBandEnergy     = zeros(NumFilters, 1);
    LobeLevelsdB      = zeros(NumFilters, NumLobes);
    LobeFreqsSC       = zeros(NumFilters, NumLobes);
    EnvelopeFreqs     = cell(NumFilters, 1);
    EnvelopeLevels    = cell(NumFilters, 1);

    for i = 1 : NumFilters

        [fSC, HdB, PowerSpectrum] = ...
            PrototypeSpectrum(Pulses{i}, NumFFT, SpectrumFFTSize);

        % Ширина главного лепестка
        MainLobeWidthSC(i) = MainlobeWidth(fSC, HdB);

        % Расчет огибающей спектра
        [EnvelopeFreqs{i}, EnvelopeLevels{i}] = ...
            SpectrumEnvelope(fSC, HdB, MainLobeWidthSC(i)/2);
    
        % Характериситки боковых лепестков
        [SidelobeLevelDb(i), SidelobeFreqSC(i), ...
            LobeLevelsdB(i,:), LobeFreqsSC(i,:)] = ...
            SidelobeLevel(fSC, HdB, MainLobeWidthSC(i)/2, NumLobes);
    
        % Ширина полосы по заданным уровням
        for j = 1 : NumLevels
    
            BandwidthSC(i,j) = SpectrumCrossLevel( ...
                fSC, HdB, SpectrumLevels(j));
    
        end

        % Энергетические характеристики
        [EnergyBandwidthSC(i, :), InBandEnergy(i), OutBandEnergy(i)] = ...
            EnergyBandwidth(fSC, PowerSpectrum, EnergyLevels);

        PlotRange = abs(fSC) <= 10;

        plot(fSC(PlotRange), HdB(PlotRange), ...
            'LineWidth', 1.5, ...
            'DisplayName', FilterNames{i});

    end

    xlabel('Нормированная частота, f/\Deltaf');
    ylabel('Уровень, дБ');
    title('Спектры формирующих импульсов FBMC-QAM');

    xlim([-10 10]);
    ylim([-120 5]);

    legend('Location', 'best', 'Interpreter', 'none');

% Огибающие спектров формирующих импульсов
    figure;
    hold on;
    grid on;
    box on;

    for i = 1 : NumFilters

        f = EnvelopeFreqs{i};
        h = EnvelopeLevels{i};

        PlotRange = f <= 10;

        plot(f(PlotRange), h(PlotRange), ...
            'LineWidth', 1.8, ...
            'DisplayName', FilterNames{i});

    end

    xlabel('Нормированная частота, f/\Deltaf');
    ylabel('Уровень, дБ');

    title('Огибающие спектров формирующих импульсов FBMC-QAM');

    xlim([0 10]);
    ylim([-120 5]);

    xticks(0:1:10);
    yticks(-120:10:0);

    legend('Location', 'best', 'Interpreter', 'none');

%% Спектральные характеристики

    SpectrumResults = table( ...
        FilterNames(:), ...
        MainLobeWidthSC, ...
        SidelobeLevelDb, ...
        SidelobeFreqSC, ...
        'VariableNames', { ...
            'Filter', ...
            'MainLobe_SC', ...
            'Sidelobe_dB', ...
            'Sidelobe_SC'});

    disp('Основные спектральные характеристики');
    disp(SpectrumResults);

% Характеристики боковых лепестков
    LevelNames = compose("Lobe%d_dB", 1:NumLobes);
    FreqNames  = compose("Lobe%d_SC", 1:NumLobes);

    SidelobeResults = array2table( ...
        [LobeLevelsdB, LobeFreqsSC], ...
        'VariableNames', [LevelNames, FreqNames], ...
        'RowNames', FilterNames(:));

    disp('Характеристики первых боковых лепестков');
    disp(SidelobeResults);

%% Ширина полосы по заданным уровням

    ColumnNames = compose("BW%d", SpectrumLevels);

    BandwidthResults = array2table( ...
        BandwidthSC, ...
        'VariableNames', ColumnNames, ...
        'RowNames', FilterNames(:));

    disp('Ширина полосы в единицах межподнесущего интервала');
    disp(BandwidthResults);

%% Ширина полосы по концентрации энергии

    ColumnNames = compose("E%g", EnergyLevels);
    ColumnNames = replace(ColumnNames, ".", "_");

    EnergyResults = array2table( ...
        EnergyBandwidthSC, ...
        'VariableNames', ColumnNames, ...
        'RowNames', FilterNames(:));

    disp('Ширина полосы по концентрации энергии');
    disp(EnergyResults);

%% Концентрация энергии в полосе одной поднесущей

    ConcentrationResults = table( ...
        FilterNames(:), ...
        100 * InBandEnergy, ...
        100 * OutBandEnergy, ...
        10 * log10(OutBandEnergy), ...
        'VariableNames', { ...
            'Filter', ...
            'InBand_pct', ...
            'OutBand_pct', ...
            'OutBand_dB'});

    disp('Концентрация энергии в полосе одной поднесущей');
    disp(ConcentrationResults);

%% Расчет корреляционных характеристик
    NormFreqOffset = 0;
    InterferenceMetrics = cell(NumFilters, 1);

    for i = 1 : NumFilters

        % Расчет корреляционной матрицы
        [CorrelationMatrix, FreqOffsets, TimeOffsets] = ...
            CalculateCorrelationMatrix(...
                Pulses{i}, NumFFT, NormFreqOffset);
        
        % Расчет характеристик интерференции 
        InterferenceMetrics{i} = ...
            CalculateInterferenceMetrics(...
                CorrelationMatrix, FreqOffsets, TimeOffsets);

        % Првоерка соответствия фактического МКПК заданному ограничению
        CorrelationLimit = Filters{i}.CorrelationLimit;
        MaxCorrelation = InterferenceMetrics{i}.MaxCorrelation;

        if ~isnan(CorrelationLimit)
    
            if MaxCorrelation > CorrelationLimit + 1e-8
    
                warning(['Импульс %s: превышено ограничение МКПК. ' ...
                         'Задано %.8f, получено %.8f'], ...
                         FilterNames{i}, ...
                         CorrelationLimit, ...
                         MaxCorrelation);
    
            end
        end
    end

%% Вывод корреляционных характеристик
    InterferenceResults = struct2table( ...
        vertcat(InterferenceMetrics{:}));

    InterferenceResults.Properties.RowNames = FilterNames(:);

    disp('Корреляционные характеристики формирующих импульсов');
    disp(InterferenceResults);

