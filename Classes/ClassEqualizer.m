classdef ClassEqualizer < handle
    properties (SetAccess = private)
        isTransparent;
        Type;
        NumFFT;
        NumSC;
        NumGI;
        LenFrame;
        LogLanguage;
    end
    methods
        function obj = ClassEqualizer(Params, Objs, LogLanguage)
            Equalizer         = Params.Equalizer;
            obj.isTransparent = Equalizer.isTransparent;
            obj.Type          = Equalizer.Type;          
            obj.NumFFT        = Objs.Sig.NumFFT;
            obj.NumSC         = Objs.Sig.NumSC;
            obj.NumGI         = Objs.Sig.NumGI;
            obj.LenFrame      = Objs.Sig.LenFrame;
            obj.LogLanguage   = LogLanguage;
        end

        function [OutGrid, NoiseVarOut] = Step(obj, InGrid, H, NoiseVarIn)
            
            % Инициализация выходной сетки
                OutGrid = InGrid;

            % Формирование матрицы дисперсии шума
                if isscalar(NoiseVarIn)
                    NoiseVarOut = NoiseVarIn * ones(obj.NumSC, obj.LenFrame);
                else
                    NoiseVarOut = NoiseVarIn;
                end

            % Отключенная эквализация
                if obj.isTransparent
                    return;
                end

            % Индексы активных поднесущих 
                scIdx = obj.NumGI + 1 : obj.NumFFT - obj.NumGI;

            % Эквализация
                switch obj.Type
                    case 'ZF'
                        OutGrid(scIdx, :) = InGrid(scIdx, :) ./ H;

                        NoiseVarOut = NoiseVarOut ./ abs(H).^2;

                    otherwise
                        error('Неизвестный тип эквалайзера: %s', obj.Type);
                end
        end
    end
end