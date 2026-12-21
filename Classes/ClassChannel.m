 classdef ClassChannel < handle
    properties (SetAccess = private) % Переменные из параметров
        isTransparent;
        LogLanguage;
        log2M;
        NumFFT;
        Rate;
        SNRcoeff;
        Type;
        DelayProfile;
        DopplerFreq;
        SamplingRate;
        Seed;
        RayChan;
        FilterDelay;
        ChannelFiltCoeff;
        PathDelaySamples;
        Ps;
        NormFreqOffset;
    end
    properties (SetAccess = private) % Вычисляемые переменные
    end
    methods
        function obj = ClassChannel(Params, Objs, LogLanguage)
       % Конструктор
            obj.Ps = mean(abs(Objs.Mapper.Constellation).^2) / Objs.Sig.OverlapFactor;

            Channel           = Params.Channel;
            obj.isTransparent = Channel.isTransparent;
            obj.LogLanguage   = LogLanguage;
            obj.log2M         = Objs.Mapper.log2M;

            obj.NumFFT        = Objs.Sig.NumFFT;
            obj.SNRcoeff      = Params.Sig.SNRcoef;

            obj.Type            = Channel.Type;
            obj.DelayProfile    = Channel.FadingType;
            obj.DopplerFreq     = Channel.DopplerFreq;
            obj.SamplingRate    = Channel.SamplingRate;    
            obj.Seed            = Channel.Seed;

            obj.NormFreqOffset  = Channel.NormFreqOffset;

            if Objs.Encoder.isTransparent
                obj.Rate = 1;
            else
                obj.Rate = Objs.Encoder.R;
            end

            if ~obj.isTransparent && strcmp(obj.Type, 'Fading')
                switch obj.DelayProfile
                    case 'EPA'
                        pathDelays = [0 30 70 90 110 190 410] * 1e-9;
                        pathGains  = [0 -1 -2 -3 -8 -17.2 -20.8];
                    case 'EVA'
                        pathDelays = [0 30 150 310 370 710 1090 1730 2510]*1e-9;
                        pathGains  = [0 -1.5 -1.4 -3.6 -0.6 -9.1 -7.0 -12.0 -16.9];
                    case 'ETU'
                        pathDelays = [0 50 120 200 230 500 1600 2300 5000]*1e-9;
                        pathGains  = [-1 -1 -1 0 0 0 -3 -5 -7];
                    otherwise
                        pathDelays = 0;
                        pathGains  = 0;
                end

                obj.RayChan = comm.RayleighChannel( ...
                    "SampleRate",           obj.SamplingRate,      ...
                    "PathDelays",           pathDelays,            ...
                    "AveragePathGains",     pathGains,             ...
                    "NormalizePathGains",   true,                  ...
                    "MaximumDopplerShift",  obj.DopplerFreq,       ...
                    "RandomStream",         "Global stream",       ...      %"mt19937ar with seed", ...
                    ...                                                     % "Seed",                 obj.Seed,              ...
                    "PathGainsOutputPort",  true);
    
                obj.FilterDelay      = info(obj.RayChan).ChannelFilterDelay;
                obj.ChannelFiltCoeff = info(obj.RayChan).ChannelFilterCoefficients.';
                obj.PathDelaySamples = pathDelays * obj.SamplingRate;
            end
        end
        function [OutData, InstChannelParams] = Step(obj, InData, h2dB)
            if obj.isTransparent
                OutData = InData;
                InstChannelParams.NoiseVar = 1;
                return
            end
             
            % Многолучевость
                if strcmp(obj.Type, 'Fading')
                    % Опорный незашумленный сигнал на выход для чит оценки
                        InstChannelParams.TxSignal = InData;
                        InData = InData.';
                    
                    % Сброс состояния канала на каждый кадр 
                        reset(obj.RayChan);

                    % Прохождение сигнала через канал Рэлея
                        [FadeSignal, pg] = obj.RayChan(InData);

                    % Выравнивание задержки фильтра канала
                        D          = obj.FilterDelay;
                        FadeSignal = [FadeSignal(D+1 : end); zeros(D, 1)];
                        InData = FadeSignal.';

                    % Затухание лучей, задержки фильтра и лучей
                        InstChannelParams.PathGains        = pg;
                        InstChannelParams.ChannelFiltCoeff = obj.ChannelFiltCoeff;
                        InstChannelParams.FilterDelay      = obj.FilterDelay;
                        InstChannelParams.PathDelaySamples = obj.PathDelaySamples;
                end

            % Уход частоты
                sampleIdx = 0 : length(InData) - 1;
                InData    = InData .* exp(1j*2*pi*obj.NormFreqOffset*sampleIdx / obj.NumFFT);

            % Сохранение сигнала до того, как он прошел через шум
                if strcmp(obj.Type, 'Fading')
                    InstChannelParams.FadedSignal = InData;
                end

            % Считаем мощность сигнала                
                % Ps  = mean(abs(InData).^2);
                Pb  = obj.Ps / obj.log2M;
                Pbd = Pb /  obj.Rate;

            % Сформируем АБГШ
                Sigma = sqrt(Pbd / obj.SNRcoeff * 10^(-h2dB/10) / 2);
                InstChannelParams.NoiseVar = 2*Sigma^2; 
                Noise =  ( randn( size(InData) ) ...
                    + 1i * randn( size(InData) )) * Sigma;

            % Добавим его к сигналу
                OutData = InData + Noise;
        end
    end
end