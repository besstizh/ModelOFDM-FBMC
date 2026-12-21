%% Скрипт выполняет построение сечений тела неопределенности 
% прототипного импульса 

% Коэффициент перекрытия 
    M = 4;
% NumFFT 
    N = 2048; 
% Коэффициенты прототипного импульса 
    coeffs = [1 -1.0570, 0.6257, -0.1257, 0.0228, 0.1771, -0.1419];
% Частотные сдвиги кратные 1/Nfft 
    kList = 0:2;
% Временное окно 
    maxLag = 2.5*N;

% Формирование импульса
    center   = coeffs(1);
    oneSided = coeffs(2:end);
    Lpad     = N*M/2 - numel(oneSided);
    Hk       = [fliplr(oneSided), center, oneSided];
    freqBinIdx = -length(oneSided) : length(oneSided);   % индекс частотного отсчёта от центра
    Hk = Hk .* (-1).^freqBinIdx; 
    Sp       = [zeros(1, Lpad), Hk, zeros(1, Lpad - 1)];
    g        = fftshift(ifft(ifftshift(Sp)));
    g        = g(:) / norm(g) * sqrt(M * N);

    figure; plot(real(g)); grid on;

% Сечения тела неопределенности 
    L    = length(g);
    n    = (0:L-1).';
    lags = (-(L-1):(L-1)).';
    sel  = lags >= 0 & lags <= maxLag;

    figure; hold on; grid on;
    for k = kList
        a = g .* exp(-1j*2*pi*k*n/N);
        c = conv(a, conj(flipud(g))) / (M*N);
        plot(lags(sel), abs(c(sel)), 'DisplayName', sprintf('FreqShift = %d', k), LineWidth=2);
    end
    % ylim([-80 5]);
    % xlabel('\tau, отсчеты'); 
    xticks([0, N, 2*N]);
    xticklabels({'0', 'N_{FFT}', '2N_{FFT}'});

    ylabel('|A_g(\tau)|');
    title('Сечения тела неопределенности'); 
    legend('show');