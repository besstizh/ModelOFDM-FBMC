function [fSC, HdB, PowerSpectrum] = ...
    PrototypeSpectrum(Pulse, NumFFT, SpectrumFFTSize)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Функция выполняет расчет спектра формирующего импульса 
%
%   Входные аргументы: 
%       Pulse           - отсчеты формирующего импульса
%       NumFFT          - количество отсчетов на символьном интервале
%       SpectrumFFTSize - размер БПФ для расчета спектра
%
%   Выходные аргументы: 
%       fSC     - нормированная частотная ось
%       HdB     - нормированная АЧХ, дБ
%       PowerSpectrum   - энергетический спектр импульса
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    if nargin < 3
        SpectrumFFTSize = 2^20;
    end

    if SpectrumFFTSize < numel(Pulse)
        error('Размер БПФ меньше длины импульса');
    end

    % Дискретное преобразование Фурье
        H = fftshift(fft(Pulse(:), SpectrumFFTSize));

    % Энергетический спектр
        PowerSpectrum = abs(H).^2;

    % Нормированный спектр в дБ
        HdB = 10*log10(PowerSpectrum / max(PowerSpectrum));

    % Частотная ось в единицах межподнесущего интервала
        CenterIdx = floor(SpectrumFFTSize/2) + 1;

        fSC = ((1:SpectrumFFTSize).' - CenterIdx) ...
            * NumFFT / SpectrumFFTSize;
end
