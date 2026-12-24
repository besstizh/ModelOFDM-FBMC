function [MaxLevel, MaxFreq, LobeLevels, LobeFreqs] = ...
    SidelobeLevel(fSC, HdB, MainHalfWidth, NumLobes)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Расчет характеристик боковых лепестков спектра
%
% Входные аргументы:
%   fSC           - нормированная частотная ось
%   HdB           - нормированная АЧХ, дБ
%   MainHalfWidth - половина ширины главного лепестка
%   NumLobes      - количество исследуемых боковых лепестков
%
% Выходные аргументы:
%   MaxLevel      - максимальный уровень боковых лепестков, дБ
%   MaxFreq       - положение максимального бокового лепестка
%   LobeLevels    - уровни первых боковых лепестков, дБ
%   LobeFreqs     - положения первых боковых лепестков
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    if nargin < 4
        NumLobes = 3;
    end
    
    % Выделение памяти
    LobeLevels = nan(1, NumLobes);
    LobeFreqs  = nan(1, NumLobes);

    % Область за пределами главного лепестка
    Idx = fSC > MainHalfWidth;

    if ~any(Idx)
        MaxLevel = NaN;
        MaxFrrq  = NaN;
        return;
    end

    % Максимальный боковой лепесток
    f = fSC(Idx);
    h = HdB(Idx);

    [MaxLevel, k] = max(h);
    MaxFreq = f(k);
    
    % Поиск локальных максимумов
    PeakIdx = find(islocalmax(HdB) & Idx, NumLobes, 'first');

    % Количество найденых лепестков
    NumFound = numel(PeakIdx);

    % Уровни и положения боковых лепестков
    LobeLevels(1:NumFound) = HdB(PeakIdx);
    LobeFreqs(1:NumFound)  = fSC(PeakIdx);
end