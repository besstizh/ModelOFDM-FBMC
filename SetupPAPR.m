%% OFDM 
Mapper.isTransparent      = false;
Mapper.ModulationOrder    = 16;
Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';

Encoder.isTransparent     = false;

Interleaver.isTransparent = false;

Channel.isTransparent     = false;
Channel.Type              = 'Fading';
Channel.FadingType       = 'EPA';
Channel.DopplerFreq       = 5;

ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType          = 'OFDM';

BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 1; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'fbmc_diff_pulses';
Common.SaveFileName     = 'for_papr';
% End of Params