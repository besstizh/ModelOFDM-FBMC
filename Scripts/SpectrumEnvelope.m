function [fEnvelope, HdBEnvelope] = ...
    SpectrumEnvelope(fSC, HdB, MainHalfWidth)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Построение огибающей боковых лепестков спектра
%
% Входные аргументы:
%   fSC           - нормированная частотная ось
%   HdB           - нормированная АЧХ, дБ
%   MainHalfWidth - половина ширины главного лепестка
%
% Выходные аргументы:
%   fEnvelope     - частотная ось огибающей
%   HdBEnvelope   - огибающая спектра, дБ
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    % Поиск максимумов боковых лепестков
    PeakIdx = find(islocalmax(HdB) & fSC > MainHalfWidth);

    if numel(PeakIdx) < 2
        fEnvelope   = [];
        HdBEnvelope = [];
        return;
    end

    % Отсчеты главного бокового лепестка
    MainIdx = find(fSC >= 0 & ...
                   fSC <= MainHalfWidth & ...
                   HdB >= -3);
    
    % Объединение опорных точек
    EnvelopeIdx = [MainIdx(:); PeakIdx(:)];

    % Положение и уровни максимумов
    PeakFreqs  = fSC(EnvelopeIdx);
    PeakLevels = HdB(EnvelopeIdx);

    % Частотная ось огибающей
    Idx = fSC >= PeakFreqs(1) & fSC <= PeakFreqs(end);
    fEnvelope = fSC(Idx);

    % Интерполяция между максимумами
    HdBEnvelope = interp1( ...
        PeakFreqs, PeakLevels, fEnvelope, 'pchip');
end