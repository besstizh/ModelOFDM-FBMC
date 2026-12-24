function Pulse = BuildPrototypeFilter(Filter, NumFFT)
% Восстановление формирующего импульса по коэффициентам 
% разложения в усеченный ряд Фурье

    % Параметры импульса
        L = Filter.OverlapFactor;
        K = Filter.K;

    % Длительность импульса в отсчетах
        NumSamples = L * NumFFT;

    % Выделение коэффициентов
        Center   = Filter.Coeffs(1);
        OneSided = Filter.Coeffs(2:end);

    % Формирование симметричного набора коэффициентов
        H = [fliplr(OneSided), Center, OneSided];

    % Корректировка знаков коэффициентов
        if Filter.ApplySign
            FreqBinIdx = -K : K;
            H = H .* (-1).^FreqBinIdx;
        end
    
    % Дополнение спектра нулями
        Lpad = NumSamples/2 - K;

        Spectrum = [zeros(1, Lpad), H, zeros(1, Lpad - 1)];

    % Восстановление импульса
        Pulse = ifft(ifftshift(Spectrum));

    % Восстановление импульса
        Pulse = fftshift(Pulse);

    % Преобразование в вектор-столбец
        Pulse = Pulse(:);

    % Нормировка энергии 
        Pulse = Pulse / norm(Pulse);

end