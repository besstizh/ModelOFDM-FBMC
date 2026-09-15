function [fSC, HdB, contain] = PrototypeSpectrum(coeffs, ...
                                                 OverlapFactor, ...
                                                 NumFFT, ...
                                                 OversamplingFactor)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Функция выполняет построение спектра прототипного импульса по
% коэффициентам [Center, OneSided]
%
%   Входные аргументы: 
%       coeffs - вектор коэффициентов разложения в усеченный ряд Фурье  
%       M      - OverlapFactor
%       K      - NumFFT 
%
%   Выходные аргументы: 
%       fSC     - частотная ось в масштабе поднесущих
%       HdB     - АЧХ в дБ
%       contain - коэффициент утечки энергии 
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    % Обработка случая подачи неполного набора аргументов 
    if nargin == 3; OversamplingFactor = 16; end

    % Обработка случая подачи слишком неполного набора аргументов :)
    if nargin < 3
        error('PrototypeSpectrum: Not Enough Input Arguments');
    end

    % Выбор центрального коэффициента 
    PulseCenter = coeffs(1);
    OneSided    = coeffs(2:end);

    % Построение импульса
    Hk    = [fliplr(OneSided), PulseCenter, OneSided];
    Lpad  = NumFFT*OverlapFactor/2 - numel(OneSided);
    Sp    = [zeros(1, Lpad), Hk, zeros(1, Lpad - 1)]; 

    Pulse = ifft(ifftshift(Sp));    
    WindowLen = numel(Pulse);
    sampleIdx = (0 : WindowLen-1).';

    % Центрирование по энергии
    Energy     = abs(Pulse(:)).^2;
    MeanPhase  = angle(sum(Energy .* exp(1j*2*pi*sampleIdx/WindowLen)));
    EnergyCenterIdx = mod(round(MeanPhase/(2*pi) * WindowLen), WindowLen); 
    Pulse      = circshift(Pulse(:), round(WindowLen/2) - EnergyCenterIdx); 
    Pulse      = Pulse(:) / norm(Pulse) * sqrt(OverlapFactor*NumFFT);

    % Проверка локализации 
    contain = max(abs(Pulse([1 end]))) / max(abs(Pulse));

    % Построение спектра
    % LenSp = OverlapFactor * NumFFT;
    Padded = [Pulse; zeros(WindowLen*(OversamplingFactor-1), 1)]; 
    H     = fftshift(fft(Padded));
    HdB   = 20*log10(abs(H) / max(abs(H)));

    % Ось в шагах поднесущей (1 поднесущая = OverlapFactor бинов)
    CenterIdx = floor(numel(H)/2) + 1;
    fSC = ((1:numel(H)).' - CenterIdx) / (OverlapFactor * OversamplingFactor); 
end
