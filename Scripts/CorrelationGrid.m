clear; clc; close all;

% Исходные параметры
    NumFFT = 2048;
    OverlapFactor = 4;


    PrototypeFilterCoeffs = [9.9945009538109997e-01   1.0388638995811135e+00 ... 
                            6.3067598389499646e-01  -1.9859948552284550e-02 ...  
                            1.6902739486466482e-02  -1.8514078900190342e-02 ... 
                            -1.4977271876228807e-01  3.7481695189771126e-03 ...  
                            1.0787049013006936e-03   3.2499628026708355e-03 ...  
                            8.8782472392610369e-03];
    PrototypeFilterName = '\gamma = 2, МКПК = 0.04';

    TimeOffsets = -3 : 3;
    FreqOffsets = -5 : 5;

    NormFreqOffset = 0.1;

% Восстановление формирующего импульса
    L = OverlapFactor * NumFFT;
    Center = PrototypeFilterCoeffs(1);
    OneSided = PrototypeFilterCoeffs(2:end);

    % Формирование спектра
    H = [fliplr(OneSided), Center, OneSided];
    Lpad = L/2 - length(OneSided);
    Spectrum = [zeros(1, Lpad), H, zeros(1, Lpad - 1)];
    
    % Восстановление импульса 
    g = ifft(ifftshift(Spectrum));

    % Центрирование импульса
    g = fftshift(g);

    % Нормировка энергии 
    g = g(:) / norm(g);

    % Номера отсчетов относительно центра импульса
    n = (-L/2 : L/2 - 1).';

% Визуализация формирующего импульса
    figure;
    plot(n/NumFFT, real(g), 'LineWidth', 1.5);
    grid on; hold on;
    yline(0,'k--'); xline(0, 'k--');
    xlabel('Нормированное время, t/T');
    ylabel('g(t)');
    title(['Формирующий импульс', PrototypeFilterName]);
    xlim([-OverlapFactor/2 OverlapFactor/2]);
    xticks(-OverlapFactor/2 : 0.5 : OverlapFactor/2);

%$ Расчет матрицы коэффициентов корреляции
    NumTimeOffsets = length(TimeOffsets);
    NumFreqOffsets = length(FreqOffsets);

    CorrelationMatrix = complex( zeros( NumFreqOffsets, NumTimeOffsets) );

    for timeIdx = 1 : NumTimeOffsets
        q = TimeOffsets(timeIdx);
        TimeShift = q * NumFFT;
        
        ShiftedPulse = zeros(L, 1);

        if abs(TimeShift) >= L
            continue
        end

        if TimeShift >= 0
            ShiftedPulse(1 + TimeShift : end) = g(1:end-TimeShift);
        else
            ShiftedPulse(1 : end+TimeShift) = g(1 - TimeShift:end);
        end

        for freqIdx = 1 : NumFreqOffsets
            p = FreqOffsets(freqIdx);
            FreqShift = exp(-1j*2*pi*(p - NormFreqOffset) * n/NumFFT);

            CorrelationMatrix(freqIdx, timeIdx) = ...
                sum(g .* conj(ShiftedPulse) .* FreqShift);
        end
    end

%% Вывод матрицы коэффициентов корреляции 
    AbsCorrelationMatrix = abs(CorrelationMatrix);
    fprintf('\nМатрица модулей коэффициентов корреляции\n\n');
    fprintf('%8s', 'p\q');
    fprintf('%10d', TimeOffsets);
    fprintf('\n');

    for j = NumFreqOffsets:-1:1

        fprintf('%8d', FreqOffsets(j));
        fprintf('%10.5f', AbsCorrelationMatrix(j,:));
        fprintf('\n');

    end

%% Расчет суммарных характеристик корреляции 

% Определение положения центрального элемента
    CenterTimeIdx = find(TimeOffsets == 0);
    CenterFreqIdx = find(FreqOffsets == 0);

% Амплитуда полезной составляющей 
    SignalAmplitude = AbsCorrelationMatrix(CenterFreqIdx, CenterTimeIdx);

% Мощность полезной составляющей 
    SignalPower = SignalAmplitude^2;

% Исключение полезной составляющей
    InterferenceMatrix = AbsCorrelationMatrix;
    InterferenceMatrix(CenterFreqIdx, CenterTimeIdx) = 0;

% Максимальный модуль коэффициента парциальной корреляции 
    MaxCorrelation = max(InterferenceMatrix, [], 'all');

% Сумма модулей коэффициентов корреляции
    SumCorrelation = sum(InterferenceMatrix, 'all');

% Суммарная мощность интерференции
    InterferencePower = sum(InterferenceMatrix.^2, 'all');

% Отношение сигнал/интерференция
    SIR = 10 * log10(SignalPower / InterferencePower);

%% Вывод суммарных характеристик 

fprintf('\nХарактеристики формирующего импульса\n');
fprintf('--------------------------------------------------\n');

fprintf('Нормированное смещение частоты:    %.4f\n', NormFreqOffset);
fprintf('Амплитуда полезной составляющей:   %.8f\n', SignalAmplitude);
fprintf('Мощность полезной составляющей:    %.8f\n', SignalPower);
fprintf('МКПК:                              %.8f\n', MaxCorrelation);
fprintf('Сумма модулей коэффициентов:       %.8f\n', SumCorrelation);
fprintf('Мощность интерференции:            %.8f\n', InterferencePower);
fprintf('SIR:                               %.4f дБ\n', SIR);

fprintf('--------------------------------------------------\n');
