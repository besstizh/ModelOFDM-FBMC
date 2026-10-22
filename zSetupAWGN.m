% Сетап для прогона импульсов на канале АБГШ: 
% 1. Порядок модуляции QAM: 4, 16
% 2. Оценка канала: идеальная, реальная
% 3. Кодирование: сверточное, турбо (1/2) скорость

%%%%%%%%%%%%%%%%%%%%%%%%% FBMC g = 2, МКПК = 0.04 %%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% QAM-16
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% Сверточное кодирование
    % Mapper.ModulationOrder    = 16;
    % 
    % Mapper.isTransparent      = false;
    % Encoder.isTransparent     = false;
    % Interleaver.isTransparent = false;
    % Channel.isTransparent     = true;
    % ChEstimator.isTransparent = true;
    % Equalizer.isTransparent   = true;
    % 
    % Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    % Channel.Type              = 'AWGN';
    % Sig.WaveformType          = 'FBMC';
    % Sig.OverlapFactor         = 4;
    % Sig.PrototypeFilter       = 'Custom';
    % Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
    % 
    % BER.h2dBInit           = -1;
    % BER.h2dBInitStep       = 0.5; %0.5;
    % BER.h2dBMaxStep        = 1; %1;
    % BER.h2dBMinStep        = 0.1;
    % BER.h2dBMax            = 15;
    % 
    % Common.NumWorkers       = 6;
    % Common.NumOneIterFrames = 120;
    % Common.SaveDirName      = 'fbmc_awgnnnn';
    % Common.SaveFileName     = 'fbmc_awgn_qam16_conv_enc';
    % % End of Params
% 
%% Турбо кодирование
    Mapper.ModulationOrder    = 16;
    Encoder.Type              = 'Turbo';

    Mapper.isTransparent      = false;
    Encoder.isTransparent     = false;
    Interleaver.isTransparent = false;
    Channel.isTransparent     = false;
    ChEstimator.isTransparent = true;
    Equalizer.isTransparent   = true;

    Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    Channel.Type              = 'AWGN';
    Sig.WaveformType          = 'FBMC';
    Sig.OverlapFactor         = 4;
    Sig.PrototypeFilter       = 'Custom';
    Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];

    BER.h2dBInit           = -1;
    BER.h2dBInitStep       = 0.5; %0.5;
    BER.h2dBMaxStep        = 1; %1;
    BER.h2dBMinStep        = 0.1;
    BER.h2dBMax            = 15;

    Common.NumWorkers       = 6;
    Common.NumOneIterFrames = 120;
    Common.SaveDirName      = 'fbmc_awgn';
    Common.SaveFileName     = 'fbmc_awgn_qam16_turbo_enc';
    % End of Params

% %% Без кодирования
%     Mapper.ModulationOrder    = 16;
% 
%     Mapper.isTransparent      = false;
%     Encoder.isTransparent     = true;
%     Interleaver.isTransparent = false;
%     Channel.isTransparent     = false;
%     ChEstimator.isTransparent = true;
%     Equalizer.isTransparent   = true;
% 
%     Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
%     Channel.Type              = 'AWGN';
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
%     Common.SaveDirName      = 'fbmc_awgn';
%     Common.SaveFileName     = 'fbmc_awgn_qam16_noncoded';
%     % End of Params

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% QAM-4
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% %% Сверточное кодирование
%     Mapper.ModulationOrder    = 4;
%     Channel.Type              = 'AWGN';
% 
%     Mapper.isTransparent      = false;
%     Encoder.isTransparent     = false;
%     Interleaver.isTransparent = false;
%     Channel.isTransparent     = false;
%     ChEstimator.isTransparent = true;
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
%     Common.SaveDirName      = 'fbmc_awgn';
%     Common.SaveFileName     = 'fbmc_awgn_qam4_conv_enc';
%     % End of Params

%% Турбо кодирование
    Mapper.ModulationOrder    = 4;
    Encoder.Type              = 'Turbo';

    Mapper.isTransparent      = false;
    Encoder.isTransparent     = false;
    Interleaver.isTransparent = false;
    Channel.isTransparent     = false;
    ChEstimator.isTransparent = true;
    Equalizer.isTransparent   = true;

    Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
    Channel.Type              = 'AWGN';
    Sig.WaveformType          = 'FBMC';
    Sig.OverlapFactor         = 4;
    Sig.PrototypeFilter       = 'Custom';
    Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];

    BER.h2dBInit           = -1;
    BER.h2dBInitStep       = 0.5; %0.5;
    BER.h2dBMaxStep        = 1; %1;
    BER.h2dBMinStep        = 0.1;
    BER.h2dBMax            = 15;

    Common.NumWorkers       = 6;
    Common.NumOneIterFrames = 120;
    Common.SaveDirName      = 'fbmc_awgn';
    Common.SaveFileName     = 'fbmc_awgn_qam4_turbo_enc';
    % End of Params

% %% Без кодирования
%     Mapper.ModulationOrder    = 4;
%     Channel.Type              = 'AWGN';
% 
%     Mapper.isTransparent      = false;
%     Encoder.isTransparent     = true;
%     Interleaver.isTransparent = false;
%     Channel.isTransparent     = false;
%     ChEstimator.isTransparent = true;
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
%     Common.SaveDirName      = 'fbmc_awgn';
%     Common.SaveFileName     = 'fbmc_awgn_qam4_noncoded';
%     % End of Params