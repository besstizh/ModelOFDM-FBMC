function Metrics = CalculateInterferenceMetrics( ...
    CorrelationMatrix, FreqOffsets, TimeOffsets)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Расчет характеристик интерференции по матрице коэффициентов корреляции
%
% Входные аргументы:
%   CorrelationMatrix - матрица комплексных коэффициентов корреляции
%   FreqOffsets       - частотные сдвиги
%   TimeOffsets       - временные сдвиги
%
% Выходные аргументы:
%   Metrics           - структура характеристик интерференции
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
    
    % Определение положения центрального элемента
    CenterFreqIdx = find(FreqOffsets == 0);
    CenterTimeIdx = find(TimeOffsets == 0);

    % Матрица модулей коэффициентов корреляции
    AbsCorrelationMatrix = abs(CorrelationMatrix);

    % Амплитуда и мощность полезной составляющей
    Metrics.SignalAmplitude = ...
        AbsCorrelationMatrix(CenterFreqIdx, CenterTimeIdx);

    Metrics.SignalPower = Metrics.SignalAmplitude^2;

    % Исключение полезной составляющей
    InterferenceMatrix = AbsCorrelationMatrix;
    InterferenceMatrix(CenterFreqIdx, CenterTimeIdx) = 0;

    % Максимальный модуль коэффициента парциальной корреляции
    Metrics.MaxCorrelation = max(InterferenceMatrix, [], 'all');

    % Сумма модулей коэффициентов корреляции
    Metrics.SumCorrelation = sum(InterferenceMatrix, 'all');

    % Матрица мощностей интерференционных составляющих
    PowerMatrix = InterferenceMatrix.^2;

    % Мощность межсимвольной интерференции
    Metrics.ISIPower = sum(PowerMatrix(CenterFreqIdx, :));    

    % Мощность интерференции от других поднесущих
    Metrics.ICIPower = sum(PowerMatrix(FreqOffsets ~= 0, :), 'all');

    % Суммарная мощность интерференции
    Metrics.InterferencePower = Metrics.ISIPower + Metrics.ICIPower;

    % Отношение сигнал/интерференция
    Metrics.SIRdB = 10*log10( ...
        Metrics.SignalPower / Metrics.InterferencePower);

end