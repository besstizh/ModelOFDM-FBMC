% %================================EPA 5==================================== 
% 
% %% QAM-4
% % Kim Han
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EPA';
% Channel.DopplerFreq    = 5;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Case-A';
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EPA5_QPSK';
% Common.SaveFileName     = 'Kim_Han_EPA5';
% % End of Params
% 
% % g2
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EPA';
% Channel.DopplerFreq    = 5;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Custom';
% Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EPA5_QPSK';
% Common.SaveFileName     = 'Kosov_g2_EPA5';
% % End of Params
% 
% % g3
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EPA';
% Channel.DopplerFreq    = 5;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0013561678900402e+00   1.0373613881754693e+00 6.2931163416964775e-01   1.9260875672493079e-02 1.6347275421345116e-02  -5.7628430853391394e-02 -1.4933781220838580e-01   1.3378900513912530e-02 -2.1295483509660477e-03  -8.7856547940274893e-05 5.4259523319563916e-03  -2.4131452458313182e-03 2.0177989666319805e-03  -1.6308626133410649e-03 1.2347518290894105e-03  -1.0235517528634807e-03 8.2564349765977313e-04  -6.6929016295727052e-04 5.4806725725082054e-04  -4.5134859093000454e-04  3.7472100659188937e-04  -3.1319442921027212e-04 2.6363564471318889e-04  -2.2328065485515284e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EPA5_QPSK';
% Common.SaveFileName     = 'Kosov_g3_EPA5';
% % End of Params
% 
% % g4
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EPA';
% Channel.DopplerFreq    = 5;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0029630830994765e+00   1.0309703072962351e+00 6.2793827534187763e-01   7.1040561659709012e-02 1.4627035833916458e-02  -1.0790466260111393e-01 -1.4971600382403208e-01   1.9752098085651485e-02 -1.8531735949684804e-03  -2.5569134556700070e-03 9.3812318746854268e-03  -3.2770072542399084e-03 2.1724579485709900e-03  -1.4515710410369085e-03 8.9415113934400458e-04  -6.4542558017221662e-04 4.5033981103941533e-04  -3.1979294768007905e-04 2.3173808151094307e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EPA5_QPSK';
% Common.SaveFileName     = 'Kosov_g4_EPA5';
% % End of Params
% 
%% QAM-16
% Kim Han
Mapper.ModulationOrder = 16;
Channel.Type           = 'Fading';
Channel.FadingType     = 'EPA';
Channel.DopplerFreq    = 5;

Mapper.isTransparent      = false;
Encoder.isTransparent     = false;
Interleaver.isTransparent = false;
Channel.isTransparent     = false;
ChEstimator.isTransparent = false;
Equalizer.isTransparent   = true;

Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
Sig.UsePilots             = false;
Sig.AccountSelfInterf     = false;
Sig.NumSC                 = 400;
Sig.WaveformType          = 'FBMC';
Sig.OverlapFactor         = 4;
Sig.PrototypeFilter       = 'Kim Han';

BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.5;
BER.h2dBMaxStep        = 1; %1;
BER.h2dBMinStep        = 0.1;
BER.h2dBMax            = 25;
BER.MinNumErBits       = 1e4;
BER.MinNumErFrames     = 200;
BER.MaxNumTrBits       = 3e8;

Common.NumWorkers       = 1;
Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EPA5_QAM_16';
% Common.SaveFileName     = 'Kim_Han_EPA5';
% End of Params
% 
% % g2
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EPA';
% Channel.DopplerFreq    = 5;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;   
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Custom';
% Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EPA5_QAM_16';
% Common.SaveFileName     = 'Kosov_g2_EPA5';
% % End of Params
% 
% % g3
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EPA';
% Channel.DopplerFreq    = 5;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0013561678900402e+00   1.0373613881754693e+00 6.2931163416964775e-01   1.9260875672493079e-02 1.6347275421345116e-02  -5.7628430853391394e-02 -1.4933781220838580e-01   1.3378900513912530e-02 -2.1295483509660477e-03  -8.7856547940274893e-05 5.4259523319563916e-03  -2.4131452458313182e-03 2.0177989666319805e-03  -1.6308626133410649e-03 1.2347518290894105e-03  -1.0235517528634807e-03 8.2564349765977313e-04  -6.6929016295727052e-04 5.4806725725082054e-04  -4.5134859093000454e-04  3.7472100659188937e-04  -3.1319442921027212e-04 2.6363564471318889e-04  -2.2328065485515284e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EPA5_QAM_16';
% Common.SaveFileName     = 'Kosov_g3_EPA5';
% % End of Params
% 
% % g4
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EPA';
% Channel.DopplerFreq    = 5;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0029630830994765e+00   1.0309703072962351e+00 6.2793827534187763e-01   7.1040561659709012e-02 1.4627035833916458e-02  -1.0790466260111393e-01 -1.4971600382403208e-01   1.9752098085651485e-02 -1.8531735949684804e-03  -2.5569134556700070e-03 9.3812318746854268e-03  -3.2770072542399084e-03 2.1724579485709900e-03  -1.4515710410369085e-03 8.9415113934400458e-04  -6.4542558017221662e-04 4.5033981103941533e-04  -3.1979294768007905e-04 2.3173808151094307e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EPA5_QAM_16';
% Common.SaveFileName     = 'Kosov_g4_EPA5';
% % End of Params

% % ================================EVA 70=================================== 
% 
% %% QAM-4
% % Kim Han
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EVA';
% Channel.DopplerFreq    = 70;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Case-A';
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EVA70_QPSK';
% Common.SaveFileName     = 'Kim_Han_EVA70';
% % End of Params
% 
% % g2
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EVA';
% Channel.DopplerFreq    = 70;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Custom';
% Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EVA70_QPSK';
% Common.SaveFileName     = 'Kosov_g2_EVA70';
% % End of Params
% 
% % g3
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EVA';
% Channel.DopplerFreq    = 70;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0013561678900402e+00   1.0373613881754693e+00 6.2931163416964775e-01   1.9260875672493079e-02 1.6347275421345116e-02  -5.7628430853391394e-02 -1.4933781220838580e-01   1.3378900513912530e-02 -2.1295483509660477e-03  -8.7856547940274893e-05 5.4259523319563916e-03  -2.4131452458313182e-03 2.0177989666319805e-03  -1.6308626133410649e-03 1.2347518290894105e-03  -1.0235517528634807e-03 8.2564349765977313e-04  -6.6929016295727052e-04 5.4806725725082054e-04  -4.5134859093000454e-04  3.7472100659188937e-04  -3.1319442921027212e-04 2.6363564471318889e-04  -2.2328065485515284e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EVA70_QPSK';
% Common.SaveFileName     = 'Kosov_g3_EVA70';
% % End of Params
% 
% % g4
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EVA';
% Channel.DopplerFreq    = 70;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0029630830994765e+00   1.0309703072962351e+00 6.2793827534187763e-01   7.1040561659709012e-02 1.4627035833916458e-02  -1.0790466260111393e-01 -1.4971600382403208e-01   1.9752098085651485e-02 -1.8531735949684804e-03  -2.5569134556700070e-03 9.3812318746854268e-03  -3.2770072542399084e-03 2.1724579485709900e-03  -1.4515710410369085e-03 8.9415113934400458e-04  -6.4542558017221662e-04 4.5033981103941533e-04  -3.1979294768007905e-04 2.3173808151094307e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EVA70_QPSK';
% Common.SaveFileName     = 'Kosov_g4_EVA70';
% % End of Params

% %% QAM-16
% % Kim Han
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EVA';
% Channel.DopplerFreq    = 70;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Case-A';
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EVA70_QAM_16';
% Common.SaveFileName     = 'Kim_Han_EVA70';
% % End of Params
% 
% % g2
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EVA';
% Channel.DopplerFreq    = 70;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Custom';
% Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EVA70_QAM_16';
% Common.SaveFileName     = 'Kosov_g2_EVA70';
% % End of Params
% 
% % g3
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EVA';
% Channel.DopplerFreq    = 70;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0013561678900402e+00   1.0373613881754693e+00 6.2931163416964775e-01   1.9260875672493079e-02 1.6347275421345116e-02  -5.7628430853391394e-02 -1.4933781220838580e-01   1.3378900513912530e-02 -2.1295483509660477e-03  -8.7856547940274893e-05 5.4259523319563916e-03  -2.4131452458313182e-03 2.0177989666319805e-03  -1.6308626133410649e-03 1.2347518290894105e-03  -1.0235517528634807e-03 8.2564349765977313e-04  -6.6929016295727052e-04 5.4806725725082054e-04  -4.5134859093000454e-04  3.7472100659188937e-04  -3.1319442921027212e-04 2.6363564471318889e-04  -2.2328065485515284e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EVA70_QAM_16';
% Common.SaveFileName     = 'Kosov_g3_EVA70';
% % End of Params
% 
% % g4
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'EVA';
% Channel.DopplerFreq    = 70;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0029630830994765e+00   1.0309703072962351e+00 6.2793827534187763e-01   7.1040561659709012e-02 1.4627035833916458e-02  -1.0790466260111393e-01 -1.4971600382403208e-01   1.9752098085651485e-02 -1.8531735949684804e-03  -2.5569134556700070e-03 9.3812318746854268e-03  -3.2770072542399084e-03 2.1724579485709900e-03  -1.4515710410369085e-03 8.9415113934400458e-04  -6.4542558017221662e-04 4.5033981103941533e-04  -3.1979294768007905e-04 2.3173808151094307e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'EVA70_QAM_16';
% Common.SaveFileName     = 'Kosov_g4_EVA70';
% % End of Params

% ================================ETU 300=================================== 

% %% QAM-4
% % Kim Han
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'ETU';
% Channel.DopplerFreq    = 300;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Case-A';
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'ETU300_QPSK';
% Common.SaveFileName     = 'Kim_Han_ETU300';
% % End of Params
% 
% % g2
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'ETU';
% Channel.DopplerFreq    = 300;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Custom';
% Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'ETU300_QPSK';
% Common.SaveFileName     = 'Kosov_g2_ETU300';
% % End of Params
% 
% % g3
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'ETU';
% Channel.DopplerFreq    = 300;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0013561678900402e+00   1.0373613881754693e+00 6.2931163416964775e-01   1.9260875672493079e-02 1.6347275421345116e-02  -5.7628430853391394e-02 -1.4933781220838580e-01   1.3378900513912530e-02 -2.1295483509660477e-03  -8.7856547940274893e-05 5.4259523319563916e-03  -2.4131452458313182e-03 2.0177989666319805e-03  -1.6308626133410649e-03 1.2347518290894105e-03  -1.0235517528634807e-03 8.2564349765977313e-04  -6.6929016295727052e-04 5.4806725725082054e-04  -4.5134859093000454e-04  3.7472100659188937e-04  -3.1319442921027212e-04 2.6363564471318889e-04  -2.2328065485515284e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'ETU300_QPSK';
% Common.SaveFileName     = 'Kosov_g3_ETU300';
% % End of Params
% 
% % g4
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'ETU';
% Channel.DopplerFreq    = 300;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0029630830994765e+00   1.0309703072962351e+00 6.2793827534187763e-01   7.1040561659709012e-02 1.4627035833916458e-02  -1.0790466260111393e-01 -1.4971600382403208e-01   1.9752098085651485e-02 -1.8531735949684804e-03  -2.5569134556700070e-03 9.3812318746854268e-03  -3.2770072542399084e-03 2.1724579485709900e-03  -1.4515710410369085e-03 8.9415113934400458e-04  -6.4542558017221662e-04 4.5033981103941533e-04  -3.1979294768007905e-04 2.3173808151094307e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'ETU300_QPSK';
% Common.SaveFileName     = 'Kosov_g4_ETU300';
% % End of Params
% 
% %% QAM-16
% % Kim Han
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'ETU';
% Channel.DopplerFreq    = 300;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Case-A';
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'ETU300_QAM_16';
% Common.SaveFileName     = 'Kim_Han_ETU300';
% % End of Params
% 
% % g2
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'ETU';
% Channel.DopplerFreq    = 300;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Custom';
% Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'ETU300_QAM_16';
% Common.SaveFileName     = 'Kosov_g2_ETU300';
% % End of Params
% 
% % g3
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'ETU';
% Channel.DopplerFreq    = 300;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0013561678900402e+00   1.0373613881754693e+00 6.2931163416964775e-01   1.9260875672493079e-02 1.6347275421345116e-02  -5.7628430853391394e-02 -1.4933781220838580e-01   1.3378900513912530e-02 -2.1295483509660477e-03  -8.7856547940274893e-05 5.4259523319563916e-03  -2.4131452458313182e-03 2.0177989666319805e-03  -1.6308626133410649e-03 1.2347518290894105e-03  -1.0235517528634807e-03 8.2564349765977313e-04  -6.6929016295727052e-04 5.4806725725082054e-04  -4.5134859093000454e-04  3.7472100659188937e-04  -3.1319442921027212e-04 2.6363564471318889e-04  -2.2328065485515284e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'ETU300_QAM_16';
% Common.SaveFileName     = 'Kosov_g3_ETU300';
% % End of Params
% 
% % g4
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'Fading';
% Channel.FadingType     = 'ETU';
% Channel.DopplerFreq    = 300;
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = false;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0029630830994765e+00   1.0309703072962351e+00 6.2793827534187763e-01   7.1040561659709012e-02 1.4627035833916458e-02  -1.0790466260111393e-01 -1.4971600382403208e-01   1.9752098085651485e-02 -1.8531735949684804e-03  -2.5569134556700070e-03 9.3812318746854268e-03  -3.2770072542399084e-03 2.1724579485709900e-03  -1.4515710410369085e-03 8.9415113934400458e-04  -6.4542558017221662e-04 4.5033981103941533e-04  -3.1979294768007905e-04 2.3173808151094307e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'ETU300_QAM_16';
% Common.SaveFileName     = 'Kosov_g4_ETU300';
% % End of Params

%================================ AWGN ==================================== 

% %% QAM-4
% % Kim Han
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'AWGN';
% 
% 
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Case-A';
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'AWGN_QPSK';
% Common.SaveFileName     = 'Kim_Han';
% % End of Params
% 
% % g2
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'AWGN';
% 
% 
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Custom';
% Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'AWGN_QPSK';
% Common.SaveFileName     = 'Kosov_g2';
% % End of Params
% 
% % g3
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'AWGN';
% 
% 
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0013561678900402e+00   1.0373613881754693e+00 6.2931163416964775e-01   1.9260875672493079e-02 1.6347275421345116e-02  -5.7628430853391394e-02 -1.4933781220838580e-01   1.3378900513912530e-02 -2.1295483509660477e-03  -8.7856547940274893e-05 5.4259523319563916e-03  -2.4131452458313182e-03 2.0177989666319805e-03  -1.6308626133410649e-03 1.2347518290894105e-03  -1.0235517528634807e-03 8.2564349765977313e-04  -6.6929016295727052e-04 5.4806725725082054e-04  -4.5134859093000454e-04  3.7472100659188937e-04  -3.1319442921027212e-04 2.6363564471318889e-04  -2.2328065485515284e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'AWGN_QPSK';
% Common.SaveFileName     = 'Kosov_g3';
% % End of Params
% 
% % g4
% Mapper.ModulationOrder = 4;
% Channel.Type           = 'AWGN';
% 
% 
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0029630830994765e+00   1.0309703072962351e+00 6.2793827534187763e-01   7.1040561659709012e-02 1.4627035833916458e-02  -1.0790466260111393e-01 -1.4971600382403208e-01   1.9752098085651485e-02 -1.8531735949684804e-03  -2.5569134556700070e-03 9.3812318746854268e-03  -3.2770072542399084e-03 2.1724579485709900e-03  -1.4515710410369085e-03 8.9415113934400458e-04  -6.4542558017221662e-04 4.5033981103941533e-04  -3.1979294768007905e-04 2.3173808151094307e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'AWGN_QPSK';
% Common.SaveFileName     = 'Kosov_g4';
% % End of Params
% 
% %% QAM-16
% % Kim Han
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'AWGN';
% 
% 
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Case-A';
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'AWGN_QAM_16';
% Common.SaveFileName     = 'Kim_Han';
% % End of Params
% 
% % g2
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'AWGN';
% 
% 
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = true;   
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod = 'Approximate log-likelihood ratio';
% Sig.UsePilots         = false;
% Sig.AccountSelfInterf = false;
% Sig.NumSC             = 400;
% Sig.WaveformType      = 'FBMC';
% Sig.OverlapFactor     = 4;
% Sig.PrototypeFilter   = 'Custom';
% Sig.CustomCoeffs      = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'AWGN_QAM_16';
% Common.SaveFileName     = 'Kosov_g2';
% % End of Params
% 
% % g3
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'AWGN';
% 
% 
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0013561678900402e+00   1.0373613881754693e+00 6.2931163416964775e-01   1.9260875672493079e-02 1.6347275421345116e-02  -5.7628430853391394e-02 -1.4933781220838580e-01   1.3378900513912530e-02 -2.1295483509660477e-03  -8.7856547940274893e-05 5.4259523319563916e-03  -2.4131452458313182e-03 2.0177989666319805e-03  -1.6308626133410649e-03 1.2347518290894105e-03  -1.0235517528634807e-03 8.2564349765977313e-04  -6.6929016295727052e-04 5.4806725725082054e-04  -4.5134859093000454e-04  3.7472100659188937e-04  -3.1319442921027212e-04 2.6363564471318889e-04  -2.2328065485515284e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'AWGN_QAM_16';
% Common.SaveFileName     = 'Kosov_g3';
% % End of Params
% 
% % g4
% Mapper.ModulationOrder = 16;
% Channel.Type           = 'AWGN';
% 
% 
% 
% Mapper.isTransparent      = false;
% Encoder.isTransparent     = false;
% Interleaver.isTransparent = false;
% Channel.isTransparent     = false;
% ChEstimator.isTransparent = true;
% Equalizer.isTransparent   = true;
% 
% Mapper.DecisionMethod     = 'Approximate log-likelihood ratio';
% Sig.UsePilots             = false;
% Sig.AccountSelfInterf     = false;
% Sig.NumSC                 = 400;
% Sig.WaveformType          = 'FBMC';
% Sig.OverlapFactor         = 4;
% Sig.PrototypeFilter       = 'Custom';
% Sig.CustomCoeffs      = [1.0029630830994765e+00   1.0309703072962351e+00 6.2793827534187763e-01   7.1040561659709012e-02 1.4627035833916458e-02  -1.0790466260111393e-01 -1.4971600382403208e-01   1.9752098085651485e-02 -1.8531735949684804e-03  -2.5569134556700070e-03 9.3812318746854268e-03  -3.2770072542399084e-03 2.1724579485709900e-03  -1.4515710410369085e-03 8.9415113934400458e-04  -6.4542558017221662e-04 4.5033981103941533e-04  -3.1979294768007905e-04 2.3173808151094307e-04];
% 
% BER.h2dBInit           = 0;
% BER.h2dBInitStep       = 0.5; %0.5;
% BER.h2dBMaxStep        = 1; %1;
% BER.h2dBMinStep        = 0.1;
% BER.h2dBMax            = 25;
% BER.MinNumErBits       = 1e4;
% BER.MinNumErFrames     = 200;
% % BER.MaxNumTrBits       = 3e8;
% 
% Common.NumWorkers       = 6;
% Common.NumOneIterFrames = 120;
% Common.SaveDirName      = 'AWGN_QAM_16';
% Common.SaveFileName     = 'Kosov_g4';
% % End of Params
