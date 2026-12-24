function [Bandwidth, InBandEnergy, OutBandEnergy]  = ...
    EnergyBandwidth(fSC, PowerSpectrum, EnergyLevels)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Расчет ширины полосы по заданной концентрации энергии
%
% Входные аргументы:
%   fSC           - нормированная частотная ось
%   PowerSpectrum - энергетический спектр импульса
%   EnergyLevels  - требуемая концентрация энергии, %
%
% Выходные аргументы:
%   Bandwidth     - ширина полосы в единицах межподнесущего интервала
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

    % Используем симметрию энергетического спектра
    Idx = fSC <= 0;

    f = -flipud(fSC(Idx));
    P = flipud(PowerSpectrum(Idx));

    % Накопление энергии
    CumulativeEnergy = cumtrapz(f, P);

    % Нормировка
    EnergyRatio = CumulativeEnergy / CumulativeEnergy(end);

    % Доля энергии в пределах одной поднесущей
    InBandEnergy = interp1(f, EnergyRatio, 0.5);

    % Доля энергии за пределами одной поднеущей
    OutBandEnergy = 1 - InBandEnergy;

    % Определение ширины полосы
    Bandwidth = zeros(size(EnergyLevels));

    for j = 1 : numel(EnergyLevels)
        
        Target = EnergyLevels(j) / 100;

        k = find(EnergyRatio >= Target, 1, 'first');

        % Линейная интерполяция
        fBoundary = interp1( ...
            EnergyRatio(k-1:k), f(k-1:k), Target);

        Bandwidth(j) = 2 * fBoundary;

    end

end