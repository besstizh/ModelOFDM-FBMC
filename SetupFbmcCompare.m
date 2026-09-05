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
%$ FBMC AWGN Coder Off
Mapper.isTransparent      = false;
Mapper.ModulationOrder    = 16;
Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';

Encoder.isTransparent     = true;

Interleaver.isTransparent = false;

Channel.isTransparent     = false;
Channel.Type              = 'AWGN';


ChEstimator.isTransparent = true;
Equalizer.isTransparent   = true;

Sig.WaveformType          = 'FBMC';
Sig.OverlapFactor         = 4;
Sig.PrototypeFilter       = 'IOTA';

BER.h2dBInit           = -1;
BER.h2dBInitStep       = 0.5;
BER.h2dBMaxStep        = 1;
BER.h2dBMinStep        = 0.1;

BER.h2dBMax            = 15;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName      = 'fbmc_vs_ofdm_awgn_coder_off';
Common.SaveFileName     = 'fbmc_reference_awgn_coder_off';
% End of Params

%$ OFDM AWGN Coder Off
Mapper.isTransparent      = false;
Mapper.ModulationOrder    = 16;
Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';

Encoder.isTransparent     = true;

Interleaver.isTransparent = false;

Channel.isTransparent     = false;
Channel.Type              = 'AWGN';


ChEstimator.isTransparent = true;
Equalizer.isTransparent   = true;

Sig.WaveformType          = 'OFDM';

BER.h2dBInit           = -1;
BER.h2dBInitStep       = 0.5;
BER.h2dBMaxStep        = 1;
BER.h2dBMinStep        = 0.1;

BER.h2dBMax            = 15;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName      = 'fbmc_vs_ofdm_awgn_coder_off';
Common.SaveFileName     = 'ofdm_reference_awgn_coder_off';
% End of Params

