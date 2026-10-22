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
        MIMOCorrelation;
        Seed;
        RayChan;
        FilterDelay;
    end
    properties (SetAccess = private) % Вычисляемые переменные
        % % Значение средней мощности модуляционного символа
        %     Ps;
        % % Значение средней мощности модуляционного бита
        %     Pb;
        % % Значение средней мощности информационного бита
        %     Pbd;
    end
    methods
        function obj = ClassChannel(Params, Objs, LogLanguage)
        % Конструктор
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
            obj.MIMOCorrelation = Channel.MIMOCorrelation;
            obj.Seed            = Channel.Seed;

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
            end

            obj.RayChan = comm.RayleighChannel( ...
                "SampleRate",           obj.SamplingRate,      ...
                "PathDelays",           pathDelays,            ...
                "AveragePathGains",     pathGains,             ...
                "NormalizePathGains",   true,                  ...
                "MaximumDopplerShift",  obj.DopplerFreq,       ...
                "RandomStream",         "mt19937ar with seed", ...
                "Seed",                 obj.Seed,              ...
                "PathGainsOutputPort",  true);

            obj.FilterDelay = info(obj.RayChan).ChannelFilterDelay;
        end
        function [OutData, InstChannelParams] = Step(obj, InData, h2dB)
            if obj.isTransparent
                OutData = InData;
                InstChannelParams.NoiseVar = 1;
                return
            end
             
            % Многолучевость
                if strcmp(obj.Type, 'Fading')
                    cfg.NRxAnts         = 1;
                    cfg.DelayProfile    = obj.DelayProfile;
                    cfg.DopplerFreq     = obj.DopplerFreq;
                    cfg.MIMOCorrelation = obj.MIMOCorrelation;
                    cfg.SamplingRate    = obj.SamplingRate;
                    cfg.InitTime        = 0; % сброс состояния канала
                    cfg.Seed            = obj.Seed;

                    % Для плоского канала с нулевой задержкой и одним путем
                    if strcmp(obj.DelayProfile, 'Custom')
                        cfg.PathDelays       = 0;
                        cfg.AveragePathGaindB = 0;
                    end

                    % Сохранение исходного Тх-сигнала ДО канала
                    InstChannelParams.TxSignal = InData;
    
                    InData = InData.';
                    [FadeSignal, ChInfo] = lteFadingChannel(cfg, InData);
                    d = ChInfo.ChannelFilterDelay;
                    FadeSignal = [FadeSignal(d+1 : end); zeros(d, 1)];

                    InData     = FadeSignal.';

                    % Сохранение сигнала до того, как он прошел через шум
                    InstChannelParams.FadedSignal = FadeSignal.';
                end

            % Считаем мощность сигнала                
                Ps  = mean(abs(InData).^2);
                Pb  = Ps / obj.log2M;
                Pbd = Pb /  obj.Rate;

            % Сформируем АБГШ
                Sigma = sqrt(Pbd / obj.SNRcoeff * 10^(-h2dB/10) / 2);
                InstChannelParams.NoiseVar = 2*Sigma^2; 
                Noise = ( randn( size(InData) ) + 1i * randn( size(InData) ))* Sigma;

            % Добавим его к сигналу
                OutData = InData + Noise;
        end
    end
end