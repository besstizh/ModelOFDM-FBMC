%% OFDM | EPA5 | Conv 1/2 | 16-QAM | Ideal | D005

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'EPA';
Channel.DopplerFreq    = 5;
Channel.NormFreqOffset = 0.05;

ChEstimator.Type = 'Ideal';
Equalizer.Type   = 'ZF';

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'OFDM';
Sig.NumFFT            = 2048;
Sig.NumSC             = 400;
Sig.LenCP             = 144;
Sig.LenFrame          = 14;
Sig.UsePilots         = true;
Sig.AccountSelfInterf = false;

BER.h2dBInit       = 4;
BER.h2dBInitStep   = 1;
BER.h2dBMaxStep    = 1;
BER.h2dBMinStep    = 1;
BER.h2dBMax        = 12;
BER.MinBER         = 1e-5;
BER.MinNumErBits   = 500;
BER.MinNumErFrames = 20;
BER.MinNumTrFrames = 50;
BER.MaxNumTrBits   = 1e6;

Common.NumWorkers       = 1;
Common.NumOneIterFrames = 10;
Common.SaveDirName      = 'ReceiverCheck';
Common.SaveFileName     = 'OFDM_Ideal_D005';

% End of Params

%% FBMC | Kim Han | EPA5 | Conv 1/2 | 16-QAM | Ideal | D005

%% OFDM | EPA5 | Conv 1/2 | 16-QAM | Ideal | D005

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'EPA';
Channel.DopplerFreq    = 5;
Channel.NormFreqOffset = 0.05;

ChEstimator.Type = 'Ideal';
Equalizer.Type   = 'ZF';

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType    = 'FBMC';
Sig.OverlapFactor   = 4;
Sig.PrototypeFilter = 'Kim Han';
Sig.NumFFT            = 2048;
Sig.NumSC             = 400;
Sig.LenCP           = 0;
Sig.LenFrame          = 14;
Sig.UsePilots         = true;
Sig.AccountSelfInterf = false;

BER.h2dBInit       = 4;
BER.h2dBInitStep   = 1;
BER.h2dBMaxStep    = 1;
BER.h2dBMinStep    = 1;
BER.h2dBMax        = 12;
BER.MinBER         = 1e-5;
BER.MinNumErBits   = 500;
BER.MinNumErFrames = 20;
BER.MinNumTrFrames = 50;
BER.MaxNumTrBits   = 1e6;

Common.NumWorkers       = 1;
Common.NumOneIterFrames = 10;
Common.SaveDirName      = 'ReceiverCheck';
Common.SaveFileName = 'Kim_Han_Ideal_D005';
% End of Params