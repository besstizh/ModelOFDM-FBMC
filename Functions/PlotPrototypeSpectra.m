function PlotPrototypeSpectra( ...
    SpectrumFreqs, SpectrumLevelsDb, FilterNames, ...
    PlotFreqLimit, PlotLevelLimit)
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Построение спектров формирующих импульсов FBMC-QAM
%
% Входные аргументы:
%   SpectrumFreqs    - массив частотных осей
%   SpectrumLevelsDb - массив нормированных спектров, дБ
%   FilterNames      - массив названий импульсов
%   PlotFreqLimit    - граница отображения по частоте
%   PlotLevelLimit   - нижняя граница отображения по уровню, дБ
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

        NumFilters = numel(FilterNames);
    
        if NumFilters == 0
            return;
        end

    % Постреоние графиков
        figure;
        hold on;
        grid on;
        box on;
    
    % Расширение стандартной цветовой палитры
        Colors = colororder;
        Colors = [Colors; 0.65 0.65 0.65];
        colororder(Colors);
    
        for i = 1 : NumFilters
    
            plot(SpectrumFreqs{i}, SpectrumLevelsDb{i}, ...
                'LineWidth', 1.5, ...
                'DisplayName', FilterNames{i});
    
        end
    
    % Оформление графиков
        xlabel('Нормированная частота, f/\Delta f');
        ylabel('Уровень, дБ');
    
        title('Спектры формирующих импульсов FBMC-QAM');
    
        xlim([-PlotFreqLimit PlotFreqLimit]);
        ylim([PlotLevelLimit 5]);
    
        xticks(-PlotFreqLimit : 1 : PlotFreqLimit);
        yticks(PlotLevelLimit : 10 : 0);
    
        legend('Location', 'best', 'Interpreter', 'none');
end