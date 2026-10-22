% Сетап для прогона импульсов на канале EPA: 
% 1. Порядок модуляции QAM: 4, 16
% 2. Оценка канала: идеальная, реальная
% 3. Кодирование: сверточное, турбо (1/2) скорость
% 4. Доплер: 0, 5

%%%%%%%%%%%%%%%%%%%%%%%%% FBMC g = 2, МКПК = 0.04 %%%%%%%%%%%%%%%%%%%%%%%%%
                            %%% EPA5 %%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% 
% QAM-16
% 
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Идеальная оценка
    % Сверточное кодирование
        Mapper.ModulationOrder = 16;
        Channel.Type           = 'Fading';
        Channel.FadingType     = 'EPA';
        Channel.DopplerFreq    = 5;
        ChEstimator.Type       = 'Ideal';

        Mapper.isTransparent      = false;
        Encoder.isTransparent     = false;
        Interleaver.isTransparent = false;
        Channel.isTransparent     = false;
        ChEstimator.isTransparent = false;
        Equalizer.isTransparent   = true;

        Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
        Sig.WaveformType          = 'FBMC';
        Sig.OverlapFactor         = 4;
        Sig.PrototypeFilter       = 'Custom';
        Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];

        BER.h2dBInit           = 9;
        BER.h2dBInitStep       = 0.5; %0.5;
        BER.h2dBMaxStep        = 1; %1;
        BER.h2dBMinStep        = 0.1;
        BER.h2dBMax            = 15;

        Common.NumWorkers       = 1;
        Common.NumOneIterFrames = 120;
        Common.SaveDirName      = 'fbmc_epa5';
        Common.SaveFileName     = 'fbmc_epa5_qam16_ideal_est_conv_enc_temp';
        % End of Params

    % % Турбо кодирование
    %     Mapper.ModulationOrder = 16;
    %     Encoder.Type           = 'Turbo';
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam16_ideal_est_turbo_enc';
    %     % End of Params

    % % Без кодирования
    %     Mapper.ModulationOrder = 16;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = true;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam16_ideal_est_noncoded';
    %     % End of Params

%% Реальная оценка
    % % Сверточное кодирование
    %     Mapper.ModulationOrder = 16;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 1;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam16_pilots_est_conv_enc';
    %     % End of Params

    % % Турбо кодирование
    %     Mapper.ModulationOrder = 16;
    %     Encoder.Type           = 'Turbo';
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam16_pilots_est_turbo_enc';
    %     % End of Params

    % % Без кодирования
    %     Mapper.ModulationOrder = 16;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = true;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam16_piots_est_noncoded';
    %     % End of Params

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% QAM-4
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Идеальная оценка
    % % Сверточное кодирование
    %     Mapper.ModulationOrder = 4;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam4_ideal_est_conv_enc';
    %     % End of Params

    % % Турбо кодирование
    %     Mapper.ModulationOrder = 4;
    %     Encoder.Type           = 'Turbo';
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam4_ideal_est_turbo_enc';
    %     % End of Params

    % % Без кодирования
    %     Mapper.ModulationOrder = 4;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = true;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam4_ideal_est_noncoded';
    %     % End of Params

%% Реальная оценка
    % % Сверточное кодирование
    %     Mapper.ModulationOrder = 4;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam4_pilots_est_conv_enc';
    %     % End of Params

    % % Турбо кодирование
    %     Mapper.ModulationOrder = 4;
    %     Encoder.Type           = 'Turbo';
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam4_pilots_est_turbo_enc';
    %     % End of Params

    % % Без кодирования
    %     Mapper.ModulationOrder = 4;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 5;
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = true;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa5';
    %     Common.SaveFileName     = 'fbmc_epa5_qam4_piots_est_noncoded';
    %     % End of Params


                            %%% EPA0 %%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% QAM-16
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Идеальная оценка
    % % Сверточное кодирование
    %     Mapper.ModulationOrder = 16;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam16_ideal_est_conv_enc';
    %     % End of Params

    % % Турбо кодирование
    %     Mapper.ModulationOrder = 16;
    %     Encoder.Type           = 'Turbo';
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam16_ideal_est_turbo_enc';
    %     % End of Params

    % % Без кодирования
    %     Mapper.ModulationOrder = 16;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = true;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam16_ideal_est_noncoded';
    %     % End of Params

%% Реальная оценка
    % % Сверточное кодирование
    %     Mapper.ModulationOrder = 16;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam16_pilots_est_conv_enc';
    %     % End of Params

    % % Турбо кодирование
    %     Mapper.ModulationOrder = 16;
    %     Encoder.Type           = 'Turbo';
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam16_pilots_est_turbo_enc';
    %     % End of Params

    % % Без кодирования
    %     Mapper.ModulationOrder = 16;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = true;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam16_piots_est_noncoded';
    %     % End of Params

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% QAM-4
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Идеальная оценка
    % % Сверточное кодирование
    %     Mapper.ModulationOrder = 4;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam4_ideal_est_conv_enc';
    %     % End of Params

    % % Турбо кодирование
    %     Mapper.ModulationOrder = 4;
    %     Encoder.Type           = 'Turbo';
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam4_ideal_est_turbo_enc';
    %     % End of Params 

    % % Без кодирования
    %     Mapper.ModulationOrder = 4;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     ChEstimator.Type       = 'Ideal';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = true;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam4_ideal_est_noncoded';
    %     % End of Params

%% Реальная оценка
    % % Сверточное кодирование
    %     Mapper.ModulationOrder = 4;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam4_pilots_est_conv_enc';
    %     % End of Params

    % % Турбо кодирование
    %     Mapper.ModulationOrder = 4;
    %     Encoder.Type           = 'Turbo';
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = false;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam4_pilots_est_turbo_enc';
    %     % End of Params 

    % % Без кодирования
    %     Mapper.ModulationOrder = 4;
    %     Channel.Type           = 'Fading';
    %     Channel.FadingType     = 'EPA';
    %     Channel.DopplerFreq    = 0;
    %     ChEstimator.Type       = 'Pilots';
    % 
    %     Mapper.isTransparent      = false;
    %     Encoder.isTransparent     = true;
    %     Interleaver.isTransparent = false;
    %     Channel.isTransparent     = false;
    %     ChEstimator.isTransparent = false;
    %     Equalizer.isTransparent   = true;
    % 
    %     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    %     Sig.WaveformType          = 'FBMC';
    %     Sig.OverlapFactor         = 4;
    %     Sig.PrototypeFilter       = 'Custom';
    %     Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    %     BER.h2dBInit           = -1;
    %     BER.h2dBInitStep       = 0.5; %0.5;
    %     BER.h2dBMaxStep        = 1; %1;
    %     BER.h2dBMinStep        = 0.1;
    %     BER.h2dBMax            = 15;
    % 
    %     Common.NumWorkers       = 6;
    %     Common.NumOneIterFrames = 120;
    %     Common.SaveDirName      = 'fbmc_epa0';
    %     Common.SaveFileName     = 'fbmc_epa0_qam4_piots_est_noncoded';
    %     % End of Params