function [CorrelationMatrix, FreqOffsets, TimeOffsets] = ...
    CalculateCorrelationMatrix(Pulse, NumFFT, NormFreqOffset)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Расчет частотно-временной матрицы коэффициентов парциальной корреляции
% формирующего импульса с использованием БПФ
%
% Входные аргументы:
%   Pulse             - отсчеты формирующего импульса
%   NumFFT            - количество отсчетов на символьном интервале
%   NormFreqOffset    - нормированное доплеровское смещение частоты
%
% Выходные аргументы:
%   CorrelationMatrix - матрица комплексных коэффициентов корреляции
%   FreqOffsets       - частотные сдвиги
%   TimeOffsets       - временные сдвиги
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    if nargin < 3
        NormFreqOffset = 0;
    end

    % Параметры формирующего импульса
    Pulse = Pulse(:);
    PulseLength = numel(Pulse);
    OverlapFactor = PulseLength / NumFFT;

    if mod(PulseLength, NumFFT) ~= 0 || mod(PulseLength, 2) ~= 0
        error('Некорректная длина формирующего импульса');
    end

    % Частотные и временные сдвиги
    FreqOffsets = -floor(NumFFT/2) : ceil(NumFFT/2) - 1;
    TimeOffsets = -(OverlapFactor-1) : (OverlapFactor-1);

    NumTimeOffsets = numel(TimeOffsets);

    % Номера отсчетов относитлеьно центра импульса
    n = (-PulseLength/2 : PulseLength/2 - 1).';

    % Доплеровский фазовый набег
    DopplerRotation = exp(1j*2*pi*NormFreqOffset*n/NumFFT);

    % Выделение памяти
    CorrelationMatrix = complex(zeros(NumFFT, NumTimeOffsets));

    % Расчет коэффициентов корреляции
    for timeIdx = 1 : NumTimeOffsets
        
        q = TimeOffsets(timeIdx);
        TimeShift = q * NumFFT;

        ShiftedPulse = zeros(PulseLength, 1);

        % Временной сдвиг импульсов
        if TimeShift >= 0
            ShiftedPulse(1+TimeShift:end) = ...
                Pulse(1:end - TimeShift);
        else
            ShiftedPulse(1:end+TimeShift) = ...
                Pulse(1- TimeShift:end);
        end

        % Произведение импульсов c учетом Доплера
        Product = Pulse .* conj(ShiftedPulse) .* DopplerRotation;
    
        % Перенос начала временной оси
        Product = ifftshift(Product);
    
        % Группировка и суммирование отсчетов
        ProductMatrix = reshape(Product, NumFFT, []);
        FoldedProduct = sum(ProductMatrix, 2);
    
        % Дискретное преобразование Фурье
        CorrelationMatrix(:, timeIdx) = fftshift(fft(FoldedProduct));
    end


end