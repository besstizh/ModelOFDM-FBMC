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

        for k = 1 : length(Names)
            % Загрузка результатов 
                load([DirName, '\', Names{k}, '.mat'], 'Res');
                fprintf('%s: %d кадров\n', Names{k}, numel(Res.PAPRs));
            % Пропуск файлов, где PAPR нет 
                if ~isfield(Res, 'PAPRs') || isempty(Res.PAPRs)
                    continue;
                end
            % CCDF: P(PAPR > PAPRo)
                [F, x] = ecdf(Res.PAPRs(:));
                plot(x, 1 - F);
                PlotNames{end+1} = Names{k}; %#ok<AGROW>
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
