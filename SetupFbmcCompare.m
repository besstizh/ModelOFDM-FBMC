% %$ FBMC AWGN
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'AWGN';
% 
% 
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'IOTA';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.5;
% BER.h2dBMaxStep        = 1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'FBMC_Compare_Pulses';
% Common.SaveFileName     = 'FBMC_AWGN_Reference_МКПК = 0.04';
% % End of Params
% 
% %% FBMC EPA5 Ideal
% Mapper.isTransparent   = false;
% Mapper.ModulationOrder = 16;
% Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent = false;
% Channel.Type          = 'Fading';
% Channel.FadingType    = 'EPA';
% Channel.DopplerFreq   = 5;
% 
% ChEstimator.isTransparent = false;
% ChEstimator.Type          = 'Ideal';
% 
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType    = 'FBMC';
% Sig.OverlapFactor   = 16;
% Sig.PrototypeFilter = 'IOTA';
% 
% BER.h2dBInit     = -1;
% BER.h2dBInitStep = 0.5;
% BER.h2dBMaxStep  = 1;
% BER.h2dBMinStep  = 0.1;
% BER.h2dBMax      = 15;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'FBMC_Compare_Pulses';
% Common.SaveFileName     = 'L16_G2_Ideal_МКПК = 0.02';
% % End of Params

% %% FBMC EVA70 Ideal
% Mapper.isTransparent   = false;
% Mapper.ModulationOrder = 16;
% Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent = false;
% Channel.Type          = 'Fading';
% Channel.FadingType    = 'EVA';
% Channel.DopplerFreq   = 70;
% 
% ChEstimator.isTransparent = false;
% ChEstimator.Type          = 'Ideal';
% 
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType    = 'FBMC';
% Sig.OverlapFactor   = 4;
% Sig.PrototypeFilter = 'IOTA';
% 
% BER.h2dBInit     = -1;
% BER.h2dBInitStep = 0.5;
% BER.h2dBMaxStep  = 1;
% BER.h2dBMinStep  = 0.1;
% BER.h2dBMax      = 15;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'FBMC_Compare_Pulses';
% Common.SaveFileName     = 'FBMC_EVA70_Reference_Ideal_МКПК = 0.04';
% % End of Params

% %% FBMC ETU300 Ideal
% Mapper.isTransparent   = false;
% Mapper.ModulationOrder = 16;
% Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent = false;
% Channel.Type          = 'Fading';
% Channel.FadingType    = 'ETU';
% Channel.DopplerFreq   = 300;
% 
% ChEstimator.isTransparent = false;
% ChEstimator.Type          = 'Ideal';
% 
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType    = 'FBMC';
% Sig.OverlapFactor   = 4;
% Sig.PrototypeFilter = 'IOTA';
% 
% BER.h2dBInit     = -1;
% BER.h2dBInitStep = 0.5;
% BER.h2dBMaxStep  = 1;
% BER.h2dBMinStep  = 0.1;
% BER.h2dBMax      = 15;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'FBMC_Compare_Pulses';
% Common.SaveFileName     = 'FBMC_ETU300_Reference_Ideal_МКПК = 0.04';
% % End of Params

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% Pilot Estimate
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% %% FBMC EPA5 Pilot
% Mapper.isTransparent   = false;
% Mapper.ModulationOrder = 16;
% Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent = false;
% Channel.Type          = 'Fading';
% Channel.FadingType    = 'EPA';
% Channel.DopplerFreq   = 5;
% 
% ChEstimator.isTransparent = false;
% ChEstimator.Type          = 'Pilots';
% 
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType    = 'FBMC';
% Sig.OverlapFactor   = 16;
% Sig.PrototypeFilter = 'IOTA';
% 
% BER.h2dBInit     = -1;
% BER.h2dBInitStep = 0.5;
% BER.h2dBMaxStep  = 1;
% BER.h2dBMinStep  = 0.1;
% BER.h2dBMax      = 15;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'FBMC_Compare_Pulses';
% Common.SaveFileName     = 'L16_G2_Pilot_МКПК = 0.02';
% % End of Params

% %% FBMC EVA70 Pilot
% Mapper.isTransparent   = false;
% Mapper.ModulationOrder = 16;
% Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent = false;
% Channel.Type          = 'Fading';
% Channel.FadingType    = 'EVA';
% Channel.DopplerFreq   = 70;
% 
% ChEstimator.isTransparent = false;
% ChEstimator.Type          = 'Pilots';
% 
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType    = 'FBMC';
% Sig.OverlapFactor   = 4;
% Sig.PrototypeFilter = 'IOTA';
% 
% BER.h2dBInit     = -1;
% BER.h2dBInitStep = 0.5;
% BER.h2dBMaxStep  = 1;
% BER.h2dBMinStep  = 0.1;
% BER.h2dBMax      = 15;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'FBMC_Compare_Pulses';
% Common.SaveFileName     = 'FBMC_EVA70_Reference_Pilot_МКПК = 0.04';
% % End of Params

% %% FBMC ETU300 Pilot
% Mapper.isTransparent   = false;
% Mapper.ModulationOrder = 16;
% Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent = false;
% Channel.Type          = 'Fading';
% Channel.FadingType    = 'ETU';
% Channel.DopplerFreq   = 300;
% 
% ChEstimator.isTransparent = false;
% ChEstimator.Type          = 'Pilots';
% 
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType    = 'FBMC';
% Sig.OverlapFactor   = 4;
% Sig.PrototypeFilter = 'IOTA';
% 
% BER.h2dBInit     = -1;
% BER.h2dBInitStep = 0.5;
% BER.h2dBMaxStep  = 1;
% BER.h2dBMinStep  = 0.1;
% BER.h2dBMax      = 15;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'FBMC_Compare_Pulses';
% Common.SaveFileName     = 'FBMC_ETU300_Reference_Pilot_МКПК = 0.04';
% % End of Params

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% FBMC vs OFDM without coder AWGN on reference
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% %$ FBMC AWGN Coder Off
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = true;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'AWGN';
% 
% 
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'IOTA';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.5;
% BER.h2dBMaxStep        = 1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_vs_ofdm_awgn_coder_off';
% Common.SaveFileName     = 'fbmc_reference_awgn_coder_off';
% % End of Params

% %$ OFDM AWGN Coder Off
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = true;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'AWGN';
% 
% 
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'OFDM';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.5;
% BER.h2dBMaxStep        = 1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_vs_ofdm_awgn_coder_off';
% Common.SaveFileName     = 'ofdm_reference_awgn_coder_off';
% % End of Params


%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% FBMC different pulses. OFDM - reference
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% % FBMC IOTA
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType       = 'EPA';
% Channel.DopplerFreq       = 5;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'IOTA';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_epa5_iota';
% % End of Params

% % FBMC Cases
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType       = 'EPA';
% Channel.DopplerFreq       = 5;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Case-A';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_epa5_case_a';
% % End of Params

% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType       = 'EVA';
% Channel.DopplerFreq       = 70;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Case-B';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses_eva70';
% Common.SaveFileName     = 'fbmc_eva70_case_b';
% % End of Params

% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType       = 'EPA';
% Channel.DopplerFreq       = 5;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Case-C';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_epa5_case_c';
% % End of Params

% % FBMC Custom g = 2, МКПК = 0.04
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType       = 'EPA';
% Channel.DopplerFreq       = 5;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_epa5_g2_cpc_0.04';
% % End of Params

% % FBMC Custom g = 2, МКПК = 0.05
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType        = 'EVA';
% Channel.DopplerFreq       = 70;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs = [  1.0016548770697111e+00   1.0480442649898478e+00   6.2236736704498197e-01  -3.3796635506145159e-02   1.9961815136019957e-02  -1.3382954201418976e-02  -1.0245509074294741e-01   1.5276602574296779e-02  -9.8209870189445384e-03   6.3434253503032124e-03  -2.7081848160209979e-03   2.5689267554788128e-03  -1.8188809133451954e-03   1.2998472622367566e-03];
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_eva70_g2_cpc_0.05';
% % End of Params
% 
% % FBMC Custom g = 2, МКПК = 0.06
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType        = 'EVA';
% Channel.DopplerFreq       = 70;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs = [  1.0038675012346232e+00   1.0578563590390704e+00   6.0914814459659339e-01  -2.5815886209582251e-02   1.3200232711618479e-02  -8.4438049335960625e-03  -6.9392750121949578e-02   1.3067780230768064e-02  -8.1489026982651969e-03   5.1723964506667428e-03  -2.7483430368456024e-03   2.1552874911363756e-03];
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_eva70_g2_cpc_0.06';
% % End of Params
% 
% % FBMC Custom g = 2, МКПК = 0.07
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType        = 'EVA';
% Channel.DopplerFreq       = 70;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs = [  1.0057962676558949e+00   1.0675652326404812e+00   5.9399078353505241e-01  -1.5023680218046625e-02   5.3953950331237198e-03  -3.9593341143637920e-03  -3.6190661321078330e-02   7.3268545905336817e-03  -4.5008799547254031e-03   2.8197707034337671e-03  -1.6585795160846996e-03   1.2053480021969939e-03];
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_eva70_g2_cpc_0.07';
% % End of Params
% 
% % FBMC Custom g = 2, МКПК = 0.08
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType        = 'EVA';
% Channel.DopplerFreq       = 70;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs = [  1.0072774491472767e+00   1.0770319078890733e+00   5.7678577994645119e-01  -1.4619495202049736e-03  -3.1610262680036296e-03  -3.6613650653770445e-04  -2.0596563897553265e-03];
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_eva70_g2_cpc_0.08';
% % End of Params
% 
% % FBMC Custom g = 2, МКПК = 0.09
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType        = 'EVA';
% Channel.DopplerFreq       = 70;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs = [  1.0088038961169421e+00   1.0861628568810906e+00   5.5778923293783322e-01  -1.5681688533419502e-02   5.2546743173423208e-03  -2.0815803245980468e-03   9.5373270942654344e-04];
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_eva70_g2_cpc_0.09';
% % End of Params

% %% OFDM AWGN
% 
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = false;
% 
% Interleaver.isTransparent = false;
% 
% Channel.isTransparent     = false;
% Channel.Type              = 'Fading';
% Channel.FadingType       = 'EPA';
% Channel.DopplerFreq       = 5;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = false;
% 
% Sig.WaveformType          = 'OFDM';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1; 
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'ofdm_epa5';
% % End of Params

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
% For watch scatterplot
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% % FBMC IOTA
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = true;
% 
% Interleaver.isTransparent = true;
% 
% Channel.isTransparent     = true;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'IOTA';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 1;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_iota';
% % End of Params

% FBMC Custom g = 2, МКПК = 0.04
Mapper.isTransparent      = false;
Mapper.ModulationOrder    = 16;
Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';

Encoder.isTransparent     = true;
Interleaver.isTransparent = true;
Channel.isTransparent     = true;
ChEstimator.isTransparent = true;
Equalizer.isTransparent   = true;

Sig.WaveformType          = 'FBMC';
Sig.OverlapFactor         = 4;
Sig.PrototypeFilter       = 'Custom';
Sig.CustomCoeffs = [  9.9945009538109997e-01   1.0388638995811135e+00   6.3067598389499646e-01  -1.9859948552284550e-02   1.6902739486466482e-02  -1.8514078900190342e-02  -1.4977271876228807e-01   3.7481695189771126e-03   1.0787049013006936e-03   3.2499628026708355e-03   8.8782472392610369e-03];

BER.h2dBInit           = -1;
BER.h2dBInitStep       = 0.1; %0.5;
BER.h2dBMaxStep        = 0.1; %1;
BER.h2dBMinStep        = 0.1;

BER.h2dBMax            = 15;
Common.NumWorkers       = 1;
Common.NumOneIterFrames = 120;
Common.SaveDirName      = 'fbmc_diff_pulses';
Common.SaveFileName     = 'fbmc_epa5_g2_cpc_0.04';
% End of Params

% % FBMC A
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = true;
% 
% Interleaver.isTransparent = true;
% 
% Channel.isTransparent     = true;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Case-A';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 1;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_iota';
% % End of Params

% % FBMC B
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = true;
% 
% Interleaver.isTransparent = true;
% 
% Channel.isTransparent     = true;
% 
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Case-B';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 1;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_iota';
% % End of Params

% % FBMC C
% Mapper.isTransparent      = false;
% Mapper.ModulationOrder    = 16;
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% 
% Encoder.isTransparent     = true;
% 
% Interleaver.isTransparent = true;
% 
% Channel.isTransparent     = true;
% 
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Case-C';
% 
% BER.h2dBInit           = -1;
% BER.h2dBInitStep       = 0.1; %0.5;
% BER.h2dBMaxStep        = 0.1; %1;
% BER.h2dBMinStep        = 0.1;
% 
% BER.h2dBMax            = 15;
% Common.NumWorkers       = 1;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'fbmc_diff_pulses';
% Common.SaveFileName     = 'fbmc_iota';
% % End of Params