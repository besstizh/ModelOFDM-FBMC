% Скрипт выполняет сквозное тестирование LTE турбо-кодека

%% Полныая цепочка с использованием встроенных функций MATLAB
% % Размер транспортного блока и RV
%     trBlkLen = 1008;  
%     rv = 0;
% % Биты 
%     bits = randi(2, 1008, 1) - 1;
%     % bits = zeros(trBlkLen, 1);
% % Добавление CRC: 1008 + 24 = 1032 
%     crced = lteCRCEncode(bits, '24A');
% 
% % Сегментация 1032 -> 1056 -> cell{1056x1} 
% % Здесь добавились филлерные биты, чтобы дотянтуь до ближайшего возможного
% % размера транспорного блока 
%     cbs   = lteCodeBlockSegment(crced);
% 
% % Кодирование: 1056 -> 1056 * 3 + 12 = 3180. [S P1 P2]
%     enc   = lteTurboEncode(cbs);
% 
% % Выравнивание скоростей: 3180 -> 2016
%     rm    = lteRateMatchTurbo(enc, 2*trBlkLen, rv);
% % LLR 
%     LLR   = (2*double(rm) - 1) * 1000;
% % Обратное выравнивание скоростей: 1008 + 24СRC + F = 1056
% % 2016 LLR в 3180: выколотые позиции - 0, filler - большое положительное
%     rec   = lteRateRecoverTurbo(LLR, trBlkLen, rv);
% % Декодирование: 3180 -> 1056 
% dec   = lteTurboDecode(rec, 5);
% 
% % Десегментация -> -24 филлерных бита, второй аргумент д.б. длиной с еще
% % присутствующими CRC
%     des   = lteCodeBlockDesegment(dec, trBlkLen + 24);
% 
% % Проверка и снятие CRC
% [rx, err] = lteCRCDecode(des, '24A');
% 
% disp(isequal(rx, bits) && err==0)

%% Цепочка с локальной функцией обратного выравнивания скоростей 

% Размер транспортного блока и RV
    trBlkLen = 1008;  
    rv = 0;

% Биты 
    bits = randi(2, 1008, 1) - 1;

% Турбо-кодирование и выравнивание скоростей 
    encBits = lteTurboEncode(bits);
    rmBits  = lteRateMatchTurbo(encBits, 2*trBlkLen, rv);

% Формирование LLR 
    llr   = (2*double(rmBits) - 1) * 1000;

% Здесь должна быть функция обратного выравнивания скоростей
    [srcIdx, L] = buildRateMatchMap(trBlkLen, 2*trBlkLen, rv);
    soft = accumarray(srcIdx, llr, [L 1]);

% Декодирование
    decBits = lteTurboDecode(soft, 5);

% Проверка 
    disp(isequal(double(decBits), double(bits)));


% Функция обратного выраввнивания скоростей 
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
