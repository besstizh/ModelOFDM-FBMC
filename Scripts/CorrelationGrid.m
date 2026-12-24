clear; clc; close all;

ProjectRoot = fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(ProjectRoot, 'Functions'));

% Исходные параметры
    NumFFT = 2048;

    FilterName = 'g2_L16';

    NormFreqOffset = 0.1;

    % Диапазон отображаемых частотных сдвигов
    MaxFreqOffset = 5;

% Формирование импульса
    Filter = GetPrototypeFilter(FilterName);
    g = BuildPrototypeFilter(Filter, NumFFT);
    PulseLength = numel(g);
    n = (-PulseLength/2 : PulseLength/2 - 1).';

% Визуализация формирующего импульса
    figure;
    plot(n/NumFFT, real(g), 'LineWidth', 1.5);
    grid on; hold on;
    yline(0,'k--'); xline(0, 'k--');

    xlabel('Нормированное время, t/T');
    ylabel('g(t)');

    title(['Формирующий импульс', Filter.Name], 'Interpreter', 'none');

    xlim([-Filter.OverlapFactor/2 Filter.OverlapFactor/2]);
    xticks(-Filter.OverlapFactor/2 : 0.5 : Filter.OverlapFactor/2);

% Расчет матрицы коэффициентов корреляции
    [CorrelationMatrix, FreqOffsets, TimeOffsets] = ...
        CalculateCorrelationMatrix(g, NumFFT, NormFreqOffset);

% Расчет характеристик интерференции
    Metrics = CalculateInterferenceMetrics( ...
        CorrelationMatrix, FreqOffsets, TimeOffsets);

% Вывод матрицы модулей коэффициентов корреляции
    SelectedIdx = find(abs(FreqOffsets) <= MaxFreqOffset);

    AbsCorrelationMatrix = abs(CorrelationMatrix);

    fprintf('\nМатрица модулей коэффициентов корреляции\n\n');

    fprintf('%8s', 'p\q');
    fprintf('%10d', TimeOffsets);
    fprintf('\n');

    for j = flip(SelectedIdx(:).')

        fprintf('%8d', FreqOffsets(j));
        fprintf('%10.5f', AbsCorrelationMatrix(j,:));
        fprintf('\n');

    end

% Вывод характеристик формирующего импульса
    fprintf('\nХарактеристики формирующего импульса\n');
    fprintf('--------------------------------------------------\n');

    fprintf('Формирующий импульс:              %s\n', ...
        Filter.Name);

    fprintf('Коэффициент перекрытия:           %d\n', ...
        Filter.OverlapFactor);

    fprintf('Нормированное смещение частоты:   %.4f\n', ...
        NormFreqOffset);

    fprintf('Амплитуда полезной составляющей:  %.8f\n', ...
        Metrics.SignalAmplitude);

    fprintf('Мощность полезной составляющей:   %.8f\n', ...
        Metrics.SignalPower);

    fprintf('МКПК:                             %.8f\n', ...
        Metrics.MaxCorrelation);

    fprintf('Сумма модулей коэффициентов:      %.8f\n', ...
        Metrics.SumCorrelation);

    fprintf('Мощность ISI:                     %.8f\n', ...
        Metrics.ISIPower);

    fprintf('Мощность ICI:                     %.8f\n', ...
        Metrics.ICIPower);

    fprintf('Мощность интерференции:           %.8f\n', ...
        Metrics.InterferencePower);

    fprintf('SIR:                              %.4f дБ\n', ...
        Metrics.SIRdB);

    fprintf('--------------------------------------------------\n');

