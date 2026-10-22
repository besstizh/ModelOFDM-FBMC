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
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'OFDM';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Custom';
Sig.CustomCoeffs = [9.9945009538109997e-01   1.0388638995811135e+00 6.3067598389499646e-01  -1.9859948552284550e-02 1.6902739486466482e-02  -1.8514078900190342e-02 -1.4977271876228807e-01  3.7481695189771126e-03 1.0787049013006936e-03   3.2499628026708355e-03 8.8782472392610369e-03];


BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Gamma = 2';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Custom';
Sig.CustomCoeffs = [1.0013561678900402e+00   1.0373613881754693e+00 6.2931163416964775e-01   1.9260875672493079e-02 1.6347275421345116e-02  -5.7628430853391394e-02 -1.4933781220838580e-01   1.3378900513912530e-02 -2.1295483509660477e-03  -8.7856547940274893e-05 5.4259523319563916e-03  -2.4131452458313182e-03 2.0177989666319805e-03  -1.6308626133410649e-03 1.2347518290894105e-03  -1.0235517528634807e-03 8.2564349765977313e-04  -6.6929016295727052e-04 5.4806725725082054e-04  -4.5134859093000454e-04 3.7472100659188937e-04  -3.1319442921027212e-04 2.6363564471318889e-04  -2.2328065485515284e-04];


BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Gamma = 3';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Custom';
Sig.CustomCoeffs = [1.0029630830994765e+00   1.0309703072962351e+00 6.2793827534187763e-01   7.1040561659709012e-02 1.4627035833916458e-02  -1.0790466260111393e-01 -1.4971600382403208e-01   1.9752098085651485e-02 -1.8531735949684804e-03  -2.5569134556700070e-03 9.3812318746854268e-03  -3.2770072542399084e-03 2.1724579485709900e-03  -1.4515710410369085e-03 8.9415113934400458e-04  -6.4542558017221662e-04 4.5033981103941533e-04  -3.1979294768007905e-04 2.3173808151094307e-04];

BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Gamma = 4';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Custom';
Sig.CustomCoeffs = [1.0043405598868864e+00   1.0400405827584764e+00 6.1703166941741949e-01   8.3983743456354926e-02 8.0173667863380066e-03  -1.0598178520146649e-01 -1.2184320641167533e-01  -5.1778248331635461e-03 3.2451763180080190e-03  -1.7342127571998254e-03 1.1136864564793292e-03  -5.6271216936409408e-04 3.2430550528798614e-04  -1.9284787547969393e-04 1.1873349039414378e-04  -7.5489208079231846e-05 4.9403714025259404e-05  -3.3185235402910694e-05 2.2822130458080099e-05  -1.6031584497479283e-05];


BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Gamma = 5';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Custom';
Sig.CustomCoeffs = [1.0041744942870596e+00   1.0420426682201402e+00 6.1694686114306985e-01   7.2908368308357244e-02 7.5341489057313372e-03  -9.3567245420969239e-02 -1.2293596009585864e-01  -8.4387158452590063e-03 4.6816096232871508e-03  -2.2498772161721192e-03 1.1557837240344683e-03  -5.6140165810756812e-04 2.9424581658793112e-04  -1.6042149512443744e-04 9.0888247608920456e-05  -5.3321685315803258e-05 3.2281034327882589e-05  -2.0103723119019759e-05 1.2843942111576598e-05];


BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Gamma = 6';

% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Custom';
Sig.CustomCoeffs = [1.0032059369771480e+00   1.0577854548537926e+00 6.0624631000454809e-01  -1.6338405227029066e-02 3.0783110360976725e-04   1.0335792313801684e-02 -9.5770398803542253e-02  -2.6612889980065536e-02 9.0310592298144324e-03  -2.8047287587960042e-03 8.4225212079404332e-04  -2.1387045023218764e-04 2.9618373132258378e-05   1.9908940936088227e-05 -2.7894594022194136e-05   2.4401219247342628e-05 -1.8829404558898468e-05   1.3854159623903899e-05 -1.0005850669937743e-05   7.1881380491923833e-06 -5.1710414828596220e-06   3.7383868405405537e-06 -2.7212171906225825e-06   1.9963771711035484e-06 -1.4767852672722633e-06   1.1016503988126932e-06];


BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Gamma = 7';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Custom';
Sig.CustomCoeffs = [1.0310539600009434e+00   1.0210242494936896e+00 6.2526982140009069e-01   9.7767418753907029e-02 -1.0676913901289930e-02  -7.4538394930381641e-02 -1.3515259310327463e-01  -3.7353318198187671e-02 1.0908418051415078e-02  -1.4183613726075105e-03 9.7512303644845173e-05   1.5677250719504121e-04 -1.3066462027452487e-04   8.3848293711524165e-05 -5.0223596465482281e-05   2.9544364290833878e-05 -1.7448310104439651e-05   1.0428668146117640e-05 -6.3318278715657114e-06   3.9108603293631456e-06 -2.4579562491906718e-06];
 

BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Gamma = 8';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Custom';
Sig.CustomCoeffs = [1.0753495723425870e+00   9.2678652489706559e-01 6.3428893675181219e-01   3.1032329906074385e-01 -3.9382421084297167e-02  -2.1176915959587872e-01 -1.3205550675927882e-01  -1.9568626221083098e-02 6.0304728889644674e-03   4.7920450026084778e-04 -1.8820216262998237e-04   9.1672368268284627e-05 -2.3765297860033883e-05   1.3854986273790520e-06];


BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Gamma = 9';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'IOTA';

BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'IOTA';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Case-A';

BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Case-A';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Case-B';

BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Case-B';
% End of Params

%% FBMC 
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

Sig.WaveformType          = 'FBMC';
Sig.PrototypeFilter       = 'Case-C';

BER.h2dBInit           = 0;
BER.h2dBInitStep       = 0.5; %0.1;
BER.h2dBMaxStep        = 0; %0.1;
BER.h2dBMinStep        = 0.1; 

BER.h2dBMax            = 0;
Common.NumWorkers       = 6;
Common.NumOneIterFrames = 10002;
Common.SaveDirName      = 'PAPR';
Common.SaveFileName     = 'Case-C';
% End of Params
