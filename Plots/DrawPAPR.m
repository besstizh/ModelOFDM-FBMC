function DrawPAPR(DirName)
% Функция прорисовки CCDF PAPR

    % Директория, из которой будут взяты результаты
        if nargin == 0
            DirName = 'Results';
        end

    % Получим информацию о содержимом директории
        Listing = dir(DirName);

    % Инициализируем cell-массив для хранения имён файлов, из которых потом
    % сделаем легенду
        Names = cell(0);

    % Цикл по всем файлам директории
        for k = 1:length(Listing)
            % Надо проверять, чтобы рассматриваемый элемент был файлом и
            % имел расширение mat
                if ~Listing(k).isdir
                    FName = Listing(k).name;
                    if length(FName) > 4
                        if isequal(FName(end-3:end), '.mat')
                            % Добавим имя файла к списку
                                Names{end+1} = FName(1:end-4); %#ok<AGROW>
                        end
                    end
                end
        end

        if isempty(Names)
            error('Не найдены файлы с результатами!');
        end

    % Прорисовка CCDF PAPR
        figure;
        ax = axes; 
        hold on; grid on;
        PlotNames = cell(0);

        for k = 1:length(Names)
        
            FileName = fullfile(DirName, [Names{k}, '.mat']);
        
            Data = load(FileName, 'Res');
        
            if ~isfield(Data, 'Res') || ...
               ~isfield(Data.Res, 'PAPRs') || ...
               isempty(Data.Res.PAPRs)
                continue
            end
        
            PAPR = Data.Res.PAPRs(:);
        
            if any(~isfinite(PAPR))
                warning('Некорректные значения PAPR в %s', Names{k});
                continue
            end
        
            fprintf('%s: %d кадров\n', Names{k}, numel(PAPR));
        
            [F, x] = ecdf(PAPR);
        
            CCDF = 1 - F;
        
            ValidIdx = CCDF > 0;
        
            stairs(ax, x(ValidIdx), CCDF(ValidIdx), ...
                'LineWidth', 1.5);
        
            PlotNames{end+1} = Names{k};
        
        end

        if isempty(PlotNames)
            error('В файлах нет поля Res.PAPRs')
        end

    % Оформление 
        set(ax, 'YScale', 'log');
        title('CCDF PAPR');
        xlabel('PAPR_0, дБ');
        ylabel('P(PAPR > PAPR_0)');
        legend(PlotNames, 'Interpreter','none');
end
