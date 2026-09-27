% Скрипт выполняет сквозное тестирование LTE турбо-кодека

% Полная цепочка с использованием встроенных функций MATLAB
% Размер транспортного блока и RV
    trBlkLen = 1008;  
    rv = 0;
% Биты 
    bits = randi(2, 1008, 1) - 1;
    % bits = zeros(trBlkLen, 1);
% Добавление CRC: 1008 + 24 = 1032 
    crced = lteCRCEncode(bits, '24A');

% Сегментация 1032 -> 1056 -> cell{1056x1} 
% Здесь добавились филлерные биты, чтобы дотянтуь до ближайшего возможного
% размера транспорного блока 
    cbs   = lteCodeBlockSegment(crced);

% Кодирование: 1056 -> 1056 * 3 + 12 = 3180. [S P1 P2]
    enc   = lteTurboEncode(cbs);

% Выравнивание скоростей: 3180 -> 2016
    rm    = lteRateMatchTurbo(enc, 2*trBlkLen, rv);
% LLR 
    LLR   = (2*double(rm) - 1) * 1000;
% Обратное выравнивание скоростей: 1008 + 24СRC + F = 1056
% 2016 LLR в 3180: выколотые позиции - 0, filler - большое положительное
    rec   = lteRateRecoverTurbo(LLR, trBlkLen, rv);
% Декодирование: 3180 -> 1056 
dec   = lteTurboDecode(rec, 5);

% Десегментация -> -24 филлерных бита, второй аргумент д.б. длиной с еще
% присутствующими CRC
    des   = lteCodeBlockDesegment(dec, trBlkLen + 24);

% Проверка и снятие CRC
[rx, err] = lteCRCDecode(des, '24A');

disp(isequal(rx, bits) && err==0)

%% Цепочка с локальной функцией обратного выравнивания скоростей\
% Параметры кадра из модели FBMC-QAM
    NumSC    = 1600;
    LenFrame = 14;
    StepPC   = 6;
    ModOrder = 16;
    R        = 1/2;
    rv       = 0;
    NumIter  = 5;   % кол-во итераций турбо кодера

% Расчет битового размера кадра (CalcAndCheckParams)
    NumPCperSym   = numel(1 : StepPC : NumSC);
    pilotFlags    = sort([1:7:LenFrame, 5:7:LenFrame]);
    NumPC         = numel(pilotFlags) * NumPCperSym;
    NumDCperFrame = NumSC * LenFrame - NumPC;
    NumBits4DC    = NumDCperFrame * log2(ModOrder); % кол-во кодовых бит

% Подсчет сегментации: С сегментов, E кодовых бит, K информационных
    [NumSegments, SegCodedLen, SegInfoLen] = pickSegmentation(NumBits4DC, R);
    NumBitsPerFrame = NumSegments * SegInfoLen; % кол-во информационных бит

% Debug
    fprintf(['NumBits4DC=%d | C=%d | K(SegInfoLen)=%d | E(SegCodedLen)=%d |' ...
        'NumBitsPerFrame=%d | R_факт=%.4f\n'], NumBits4DC, NumSegments, ...
        SegInfoLen, SegCodedLen, NumBitsPerFrame, NumBitsPerFrame/NumBits4DC);
    
% Генерация информационного блока 
    % bits = randi(2, NumBitsPerFrame, 1) - 1;
    bits = zeros(NumBitsPerFrame, 1);

% Турбо-кодирование по сегментам и выравнивание скоростей 
    segs    = reshape(bits, SegInfoLen, NumSegments); % столбец - сегмент
    rmBits  = zeros(NumBits4DC, 1);
    for c = 1 : NumSegments
        encBits = lteTurboEncode(segs(:, c));                   % K -> L
        rm      = lteRateMatchTurbo(encBits, SegCodedLen, rv);  % l -> E
        rmBits((c-1)*SegCodedLen + (1:SegCodedLen)) = rm;
    end

% Формирование LLR 
    llr   = (2*double(rmBits) - 1) * 1000;

% Обратное выравнивание скоростей по сегментам и декодирование
    [srcIdx, L] = buildRateMatchMap(SegInfoLen, SegCodedLen, rv);
    decBits     = zeros(NumBitsPerFrame, 1);

    for c = 1 : NumSegments
        llrSeg = llr((c-1)*SegCodedLen + (1:SegCodedLen)); % E LLR
        soft   = accumarray(srcIdx, llrSeg, [L 1]);  
        dec    = lteTurboDecode(soft, NumIter);
        decBits((c-1)*SegInfoLen + (1 : SegInfoLen)) = dec; 
    end

% Проверка 
    disp(isequal(double(decBits), double(bits)));

% Функция обратного выравнивания скоростей 
    function [srcIdx, L] = buildRateMatchMap(K, E, rv)
        L = 3*(K + 4);
        nb = ceil(log2(L));
        srcIdx = zeros(E, 1);
    
        for b = 0:nb-1
            probe = double(bitget((0:L-1).', b+1));
            y = double(lteRateMatchTurbo(probe, E, rv));
            srcIdx = srcIdx + y*2^b;
        end
        srcIdx = srcIdx + 1;
    end

% Подбор сегментации: K выбирается ближайшим валидным
    function [C, E, K] = pickSegmentation(NumBits4DC, R)
        % Валидные размеры турбо интерливела LTE 
        validK = [40:8:512, 528:16:1024, 1056:32:2048, 2112:64:6144];
        % Необходимое количество сегментов
        Cmin   = ceil( round(NumBits4DC * R) / max(validK) );

        % Наименьший делитель емкости >= Cmin
        C = Cmin;
        while mod(NumBits4DC, C) ~= 0
            C = C + 1;
            if C > NumBits4DC, error('Делителя нет'); end
        end
        E = NumBits4DC / C;

        % Ближайший валидный размер к K * R
        Ktarget = round(E * R);
        [~, i]  = min(abs(validK - Ktarget));
        K = validK(i);

        if 3*(K+4) < E
            warning('L < E: карта с повторением');
        end
    end