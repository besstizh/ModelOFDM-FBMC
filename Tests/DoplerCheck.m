% Проверочный скрипт для исследования сдвига Доплера
% 
% План: 
%   1. Задать параметры сигнала;
%   2. Сформировать ресурсную сетку;
%   3. Разместить единичный символ на одной поднесущей;
%   4. Сформировать временной сигнал через ClassSig;
%   5. Внести заданный доплеровский сдвиг;
%   6. Восстановить ресурсную сетку через ClassSig;
%   7. Определить фазу принятого сигнала;
%   8. Рассчитать теоретическое значение фазового поворота;
%   9. Выполнить компенсацию;
%   10. Сравнить до и после.

% Далее планируется усложнение в виде заполнения ресурсной сетки случайными
% QAM-символами и сопоставление результатов с функцией неопределенности из
% документа Максима

clear; clc; close all;

ProjectRoot = fileparts(fileparts(mfilename('fullpath')));

addpath(fullfile(ProjectRoot, 'Classes'));
addpath(fullfile(ProjectRoot, 'Functions'));
%% Параметры моделирования
    Params.Sig.WaveformType = 'OFDM';
    Params.Sig.NumFFT       = 2048;
    Params.Sig.NumSC        = 400;
    Params.Sig.LenCP        = 144;
    Params.Sig.LenFrame     = 14;
    Params.Sig.UsePilots    = false;

    Params.Mapper.ModulationOrder = 4;
    Params.Mapper.isTransparent   = false;

    Params.Encoder.isTransparent = true;

    Params.Channel.NormFreqOffset = 0.05;

% Инициализация
    Params = SetParams(Params, 1, 'Russian');
    Params = CalcAndCheckParams(Params, 'Russian');

    Sig = ClassSig(Params, 'Russian');

% Формирование OFDM-синала
    N = Sig.NumFFT;

    ActiveSubcarrier = 214;

    TxGrid = zeros(Sig.NumSC, Sig.LenFrame);

    TxGrid(ActiveSubcarrier, :) = 1;

    TxSignal = Sig.StepTx(TxGrid(:));

% Доплеровский сдвиг
    NormFreqOffset = Params.Channel.NormFreqOffset;

    SampleIdx = 0 : length(TxSignal) - 1;

    DopplerRotation = exp(1j * 2 * pi * NormFreqOffset * SampleIdx / N);

    RxSignal = TxSignal .* DopplerRotation;

% Прием 
    RxGrid = Sig.StepRx(RxSignal); % этот дружок возвращает полную сетку!

    SubcarrierIdx = Sig.NumGI + ActiveSubcarrier;

    RxSymbols = RxGrid(SubcarrierIdx, :);

% Анализ результатов 
    SymbolNumber = (1 : Sig.LenFrame).';

    Amplitude = abs(RxSymbols).';

    PhaseDeg = rad2deg(unwrap(angle(RxSymbols))).';

    Results = table(SymbolNumber, Amplitude, PhaseDeg);

    disp(Results);


%% Теоретический расчет 
% Тут я хочу следующее: 
% Определить начальный отсчет полезной части каждого символа;
% Рассчитать фазу в начале полезной части;
% Рассчитать фазу в центре полезной части;
% Сопоставить результаты с экспериментом;
% Отобразить фазовый поворот и сигнальное созвездие;
    
    SymbolIdx    = 0 : Sig.LenFrame - 1;
    SymbolStart  = SymbolIdx * (N + Sig.LenCP) + Sig.LenCP;
    SymbolCenter = SymbolStart + (N - 1) / 2;
    
    PhaseStart  = 2*pi*NormFreqOffset * SymbolStart  / N;
    PhaseCenter = 2*pi*NormFreqOffset * SymbolCenter / N;

    PhaseStartDeg  = rad2deg(PhaseStart) .';
    PhaseCenterDeg = rad2deg(PhaseCenter).';

    PhaseErrorDeg = PhaseDeg - PhaseCenterDeg;

    Results = table(SymbolNumber, PhaseDeg, PhaseStartDeg, ...
        PhaseCenterDeg, PhaseErrorDeg);

    disp(Results);

%% Визуализация фазового поворота
    figure;
    tiledlayout(1, 2);

    % Зависимость фазы от номера символа
    nexttile;
    plot(SymbolNumber, PhaseCenterDeg, 'b-', 'LineWidth', 1.5);
    hold on;

    plot(SymbolNumber, PhaseStartDeg, 'k-', 'LineWidth', 1.5);
    hold on;

    plot(SymbolNumber, PhaseDeg, 'r-', 'LineWidth', 1.5);
    grid on;

    xlabel('Номер OFDM-символа');
    ylabel('Фаза, град.');
    title('Фазовый поворот');

    legend('Теория (центр)', ...
           'Теория (начало)', ...
           'Моделирование', ...
           'Location', 'northwest');

    % Сигнальное созвездие
    nexttile;

    scatter(real(RxSymbols), imag(RxSymbols), ...
        60, SymbolNumber, 'filled');

    hold on;

    plot(1, 0, 'rx', ...
        'MarkerSize', 12, 'LineWidth', 2);

    theta = linspace(0, 2*pi, 500);

    plot(cos(theta), sin(theta), 'k--');

    axis equal;
    grid on;
    xlim([-1.2 1.2]);
    ylim([-1.2 1.2]);

    xlabel('I');
    ylabel('Q');
    title('Сигнальное созвездие');

    cb = colorbar;
    cb.Label.String = 'Номер OFDM-символа';

%% Компенсация фазового поворота
    CompensationStart  = exp(-1j * PhaseStart);
    CompensationCenter = exp(-1j * PhaseCenter);

    RxGridCompStart  = RxGrid .*  CompensationStart;
    RxGridCompCenter = RxGrid .* CompensationCenter;

    RxGridCompMethod = Sig.compensateDoppler(RxGrid, NormFreqOffset);
    RxSymbolsCompMethod = RxGridCompMethod(SubcarrierIdx, :);
    PhaseAfterMethod = rad2deg(angle(RxSymbolsCompMethod)).';

    RxSymbolsCompStart  = RxGridCompStart(SubcarrierIdx, :);
    RxSymbolsCompCenter = RxGridCompCenter(SubcarrierIdx, :);

% Анализ результатов
    PhaseAfterStart  = rad2deg(angle(RxSymbolsCompStart)).';
    PhaseAfterCenter = rad2deg(angle(RxSymbolsCompCenter)).';

    AmplitudeAfterCenter = abs(RxSymbolsCompCenter).';

    ResultsCompensation = table( ...
        SymbolNumber, ...
        PhaseDeg, ...
        PhaseAfterStart, ...
        PhaseAfterCenter, ...
        PhaseAfterMethod, ...
        AmplitudeAfterCenter);

    disp(ResultsCompensation);

    MaxError = max(abs(RxGridCompCenter - RxGridCompMethod), [], 'all');

fprintf('Максимальная ошибка компенсации: %.4e\n', MaxError);

%% Проверка извлечения информационных символов

    NoiseVarIn = zeros(Sig.NumSC, Sig.LenFrame);

    [RxData, ~] = Sig.extractDataFromGrid( ...
        RxGridCompMethod, NoiseVarIn);

    % Восстановление размерности ресурсной сетки
    RxDataGrid = reshape(RxData, Sig.NumSC, Sig.LenFrame);

    % Эталонный результат
    scIdx = Sig.NumGI + 1 : Sig.NumFFT - Sig.NumGI;

    ReferenceGrid = RxGridCompCenter(scIdx, :);

    % Сопоставление результатов
    MaxErrorExtract = max(abs( ...
        RxDataGrid - ReferenceGrid), [], 'all');

    fprintf('Ошибка извлечения символов: %.4e\n', ...
        MaxErrorExtract);

%% Проверка эквалайзера

    Params.Equalizer.isTransparent = false;
    Params.Equalizer.Type = 'ZF';

    Objs.Sig = Sig;

    Eq = ClassEqualizer(Params, Objs, 'Russian');

    % Исходная ресурсная сетка
    OriginalGrid = Sig.StepRx(TxSignal);

    % Искусственная передаточная характеристика
    H = 0.5 * exp(1j*pi/4) * ones(Sig.NumSC, Sig.LenFrame);

    % Дисперсия шума
    NoiseVarIn = 0.01;

    % Внесение искажений
    DistortedGrid = OriginalGrid;

    scIdx = Sig.NumGI + 1 : Sig.NumFFT - Sig.NumGI;

    DistortedGrid(scIdx, :) = OriginalGrid(scIdx, :) .* H;

    % Эквализация
    [EqualizedGrid, NoiseVarOut] = ...
        Eq.Step(DistortedGrid, H, NoiseVarIn);

    % Проверка результатов
    MaxErrorEq = max(abs(EqualizedGrid - OriginalGrid), [], 'all');

    fprintf('Ошибка эквализации: %.4e\n', MaxErrorEq);

    fprintf('Входная дисперсия шума: %.4f\n', NoiseVarIn);

    fprintf('Выходная дисперсия шума: %.4f\n', ...
        mean(NoiseVarOut, 'all'));