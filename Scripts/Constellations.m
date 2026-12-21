close;
% Подгрузка 
    % load("han_const.mat");
    % load("Kosov_g2.mat");
    % load("g3.mat");
    % load("g4.mat");
    load("kim_han_16.mat");
    load("g2_16.mat");
    load("g3_16.mat");
    load("g4_16.mat");

% Построение 
    figure('Position', [100, 100, 800, 800]);  

    tiledlayout(2, 2, 'TileSpacing', 'compact', 'Padding', 'compact');
    % subplot(2, 2, 1);
    nexttile;
    plot(real(kim_han_16), imag(kim_han_16), '.');
    xlim([-1.5 1.5])
    axis square;
    title('Kim Han');
    % subplot(2, 2, 2); 
    nexttile;
    plot(real(g2_16), imag(g2_16), '.', 'Color', 'r');
    axis square;
    title('Kosov g_2');
    % subplot(2, 2, 3);
    nexttile;
    plot(real(g3_16), imag(g3_16), '.', 'Color', 'g');
    axis square;
    title('Kosov g_3');
    % subplot(2, 2, 4);
    nexttile;
    plot(real(g4_16), imag(g4_16), '.', 'Color', 'c');
    axis square;
    title('Kosov g_4');