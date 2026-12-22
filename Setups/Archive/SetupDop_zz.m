%% OFDM | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'EVA';
Channel.DopplerFreq    = 70;
Channel.NormFreqOffset = 0.00;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'OFDM';
Sig.NumFFT            = 2048;
Sig.NumSC             = 400;
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'OFDM_D000_EVA70';
% End of Params

%% FBMC | Kim Han | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'EVA';
Channel.DopplerFreq    = 70;
Channel.NormFreqOffset = 0.00;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'FBMC';
Sig.NumSC             = 400;
Sig.LenCP             = 144;
Sig.PrototypeFilter   = 'Kim Han';
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'Kim_Han_D000_EVA70';
% End of Params

%% FBMC | g2 | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'EVA';
Channel.DopplerFreq    = 70;
Channel.NormFreqOffset = 0.00;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'FBMC';
Sig.NumSC             = 400;
Sig.LenCP             = 144;
Sig.PrototypeFilter   = 'Custom';
Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'g2_D000_EVA70';
% End of Params

%% OFDM | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'EVA';
Channel.DopplerFreq    = 70;
Channel.NormFreqOffset = 0.1;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'OFDM';
Sig.NumFFT            = 2048;
Sig.NumSC             = 400;
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'OFDM_D010_EVA70';
% End of Params

%% FBMC | Kim Han | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'EVA';
Channel.DopplerFreq    = 70;
Channel.NormFreqOffset = 0.10;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'FBMC';
Sig.NumSC             = 400;
Sig.LenCP             = 144;
Sig.PrototypeFilter   = 'Kim Han';
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'Kim_Han_D010_EVA70';
% End of Params

%% FBMC | g2 | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'EVA';
Channel.DopplerFreq    = 70;
Channel.NormFreqOffset = 0.10;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'FBMC';
Sig.NumSC             = 400;
Sig.LenCP             = 144;
Sig.PrototypeFilter   = 'Custom';
Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'g2_D010_EVA70';
% End of Params

%% OFDM | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'ETU';
Channel.DopplerFreq    = 300;
Channel.NormFreqOffset = 0.10;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'OFDM';
Sig.NumFFT            = 2048;
Sig.NumSC             = 400;
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'OFDM_D010_ETU300';
% End of Params

%% FBMC | Kim Han | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'ETU';
Channel.DopplerFreq    = 300;
Channel.NormFreqOffset = 0.10;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'FBMC';
Sig.NumSC             = 400;
Sig.LenCP             = 144;
Sig.PrototypeFilter   = 'Kim Han';
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'Kim_Han_D010_ETU300';
% End of Params

%% FBMC | g2 | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'ETU';
Channel.DopplerFreq    = 300;
Channel.NormFreqOffset = 0.10;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'FBMC';
Sig.NumSC             = 400;
Sig.LenCP             = 144;
Sig.PrototypeFilter   = 'Custom';
Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'g2_D010_ETU300';
% End of Params

%% OFDM | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'ETU';
Channel.DopplerFreq    = 300;
Channel.NormFreqOffset = 0.00;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'OFDM';
Sig.NumFFT            = 2048;
Sig.NumSC             = 400;
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'OFDM_D000_ETU300';
% End of Params

%% FBMC | Kim Han | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'ETU';
Channel.DopplerFreq    = 300;
Channel.NormFreqOffset = 0.00;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'FBMC';
Sig.NumSC             = 400;
Sig.LenCP             = 144;
Sig.PrototypeFilter   = 'Kim Han';
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'Kim_Han_D000_ETU300';
% End of Params

%% FBMC | g2 | Conv 1/2 | 16-QAM | Doppler 0 

Mapper.ModulationOrder = 16;
Mapper.DecisionMethod  = 'Approximate log-likelihood ratio';

Encoder.Type = 'Conv';
Encoder.R    = 1/2;

Channel.Type           = 'Fading';
Channel.FadingType     = 'ETU';
Channel.DopplerFreq    = 300;
Channel.NormFreqOffset = 0.00;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = false;

Sig.WaveformType      = 'FBMC';
Sig.NumSC             = 400;
Sig.LenCP             = 144;
Sig.PrototypeFilter   = 'Custom';
Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
Sig.AccountSelfInterf = false;

BER.h2dBInit     = 0;
BER.h2dBInitStep = 0.5;
BER.h2dBMaxStep  = 1;
BER.h2dBMinStep  = 0.1;
BER.h2dBMax      = 25;
BER.MinBER       = 1e-5;
BER.MinNumErBits = 1e4;
BER.MinNumErFrames = 200;
BER.MaxNumTrBits   = 1e8;

Common.NumWorkers    = 6;
Common.NumOneIterFrames = 120;
Common.SaveDirName   = 'Doppler_16QAM_Conv';
Common.SaveFileName  = 'g2_D000_ETU300';
% End of Params