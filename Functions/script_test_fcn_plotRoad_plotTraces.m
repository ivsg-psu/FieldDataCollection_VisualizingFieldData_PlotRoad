%% script_test_fcn_plotRoad_plotTraces
% This is a script to exercise the function: fcn_plotRoad_plotTraces
% This function was written on 2023_03_25 by V. Wagh, vbw5054@psu.edu

% REVISION HISTORY:
% 
% 2023_03_25
% - First write of the code
% 
% 2024_08_14 - S Brennan
% - Changed the argument input to allow variable plot styles
% 
% 2025_11_01 - Aneesh Batchu
% - Updated the script to the latest format
% 
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu, sbrennan@psu.edu
% - Changed variable naming for consistency:
%    % figNum to figNum
% 
% 2025_11_06 - Aneesh Batchu
% - Added a test case with NaNs in the input data
% 
% 2026_02_22 by Sean Brennan, sbrennan@psu.edu, sbrennan@psu.edu
% - In script_test_fcn_plotRoad_plotTraces
%   % * Added output argument testing
%   % * Fixed incorrect input call sizes (STH)
%   % * Fixed assertions to agree even with NaN values
% - In fcn_plotRoad_plotTraces
%   % * Fixed header formatting
%   % * Fixed incorrect output listing
%   % * Fixed bug where LLA data output trace is a cell type, not matrix,
%   %   % for ENU inputs
%   % * Fixed bug where STH data output is missing height column
% 
% 2026_02_23 by Sean Brennan, sbrennan@psu.edu, sbrennan@psu.edu
% - In script_test_fcn_plotRoad_plotTraces
%   % * Added test cases for NaN separated values
%
% 2026_12_09 by S. Brennan, drafted with Claude
% - In script_test_fcn_plotRoad_plotTraces
%   % * Added TEST cases 20012 (lower-case coordinate type) and 20013
%   %   % (unknown type gives a clear error), bug A5
%   % * Added FAST case 80001 (last input -1: outputs only, no plot), A6
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added fail-condition cases 90001 (coordinate type missing) and 90002
%   (unknown coordinate type) (W009, X6)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): TEST case 20013 checks the new error
%   % ID plotRoad:plotTraces:badInputCoordinatesType; added TEST cases
%   % 20014 (each bad input gives its own error ID) and 20015 (inputs
%   % given as [] act as if left out). No FigNum= cases: the function
%   % takes three figure numbers, so it has no FigNum= option
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - With no figure number, plotTraces now plots nothing (W039): added TEST
%   % case 20016 for it. The cases that relied on the default plot (10001
%   % to 10003, 20007 to 20009) name their figure, and check it opened

% TO-DO:
% 
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu



%% Set up the workspace

close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% DEMO figures start with 1

close all;
fprintf(1,'Figure: 1XXXX: DEMO cases\n');

%% DEMO case: Input ENU coordinates and plot a trace in only LLA coordinates

figNum = 10001; 
titleString = sprintf('DEMO case: Input ENU coordinates and plot a trace in only LLA coordinates');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1
Trace_coordinates = 1.0e+02 * [

-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
-0.591458020164000  -1.513620272760000   0.225949259327000
-0.526826099435000  -1.557355626820000   0.226468769561000
-0.455230413850000  -1.601954836740000   0.226828212563000
-0.378844266810000  -1.644026018910000   0.227087638509000
-0.302039949257000  -1.680678797970000   0.227207090339000
-0.217481846757000  -1.715315663660000   0.227336509752000
-0.141767378277000  -1.742610853740000   0.227585981357000
-0.096035753167200  -1.756950994360000   0.227825672033000
];

input_coordinates_type = "ENU";
LLA_figNum = figNum; % the figure for the LLA plot; with no figure number, nothing is plotted
[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(Trace_coordinates, input_coordinates_type, [], [], [], LLA_figNum);

figHandle = findall(groot,'Type','figure','Number',figNum);
sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU')
	assert(isequaln(ENU_trace,Trace_coordinates));
elseif strcmp(input_coordinates_type,'STH') %#ok<UNRCH>
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type);
end


% Make sure plot opened up: this case's figure has map axes in it
assert(~isempty(findobj(figHandle,'Type','geoaxes')));

%% DEMO case: input LLA coordinates and plot a trace in only LLA coordinates
% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1

figNum = 10002; 
titleString = sprintf('DEMO case: input LLA coordinates and plot a trace in only LLA coordinates');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

Trace_coordinates = 1.0e+02 *[

0.408623854107731  -0.778367360663248   3.667869999985497
0.408623527614556  -0.778366824471459   3.667869999850096
0.408623228140075  -0.778366298073317   3.667860000095597
0.408622834336925  -0.778365531515185   3.668379999958485
0.408622432755178  -0.778364682365638   3.668739999760671
0.408622053936209  -0.778363776401051   3.669000000069386
0.408621723905615  -0.778362865478155   3.669120000111036
0.408621412026466  -0.778361862594228   3.669249999930642
0.408621166253217  -0.778360964599280   3.669500000276769
0.408621037130544  -0.778360422209667   3.669740000166511
];

input_coordinates_type = "LLA";
LLA_figNum = figNum; % the figure for the LLA plot; with no figure number, nothing is plotted
[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(Trace_coordinates, input_coordinates_type, [], [], [], LLA_figNum);

figHandle = findall(groot,'Type','figure','Number',figNum);
sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); 
elseif strcmp(input_coordinates_type,'ENU') %#ok<UNRCH>
	assert(isequaln(ENU_trace,Trace_coordinates));
elseif strcmp(input_coordinates_type,'STH') 
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type);
end


% Make sure plot opened up: this case's figure has map axes in it
assert(~isempty(findobj(figHandle,'Type','geoaxes')));


%% DEMO case: input STH coordinates and plot a trace in only LLA coordinates

figNum = 10003; 
titleString = sprintf('DEMO case: input STH coordinates and plot a trace in only LLA coordinates');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

%
Trace_coordinates = 1.0e+02 * [
    -1.417887076590627  -0.734065638611450
    -1.403976165265653  -0.790324747332070
    -1.388899679423392  -0.843698168878688
    -1.364092650055747  -0.917689233677463
    -1.334276443299194  -0.996594401662616
    -1.299118841207131  -1.076398980722342
    -1.260339470150470  -1.152151801052434
    -1.214174858471968  -1.231009988940817
    -1.170580581946491  -1.298665344937900
    -1.142946654037681  -1.337823833081837
    ];
Trace_coordinates(:,3) = Trace_coordinates(:,1)*0;
input_coordinates_type = "STH";
LLA_figNum = figNum; % the figure for the LLA plot; with no figure number, nothing is plotted
[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(Trace_coordinates, input_coordinates_type, [], [], [], LLA_figNum);

figHandle = findall(groot,'Type','figure','Number',figNum);
sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU')
	assert(isequaln(ENU_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'STH') 
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type); %#ok<UNRCH>
end


% Make sure plot opened up: this case's figure has map axes in it
assert(~isempty(findobj(figHandle,'Type','geoaxes')));


%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  _______ ______  _____ _______ _____
% |__   __|  ____|/ ____|__   __/ ____|
%    | |  | |__  | (___    | | | (___
%    | |  |  __|  \___ \   | |  \___ \
%    | |  | |____ ____) |  | |  ____) |
%    |_|  |______|_____/   |_| |_____/
%
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=TESTS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TEST figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% Test case: input ENU coordinates and plot a trace in only ENU

figNum = 20001;
titleString = sprintf('Test case: input ENU coordinates and plot a trace in only ENU');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;
 

% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1
Trace_coordinates = 1.0e+02 * [

-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
-0.591458020164000  -1.513620272760000   0.225949259327000
-0.526826099435000  -1.557355626820000   0.226468769561000
-0.455230413850000  -1.601954836740000   0.226828212563000
-0.378844266810000  -1.644026018910000   0.227087638509000
-0.302039949257000  -1.680678797970000   0.227207090339000
-0.217481846757000  -1.715315663660000   0.227336509752000
-0.141767378277000  -1.742610853740000   0.227585981357000
-0.096035753167200  -1.756950994360000   0.227825672033000
];

input_coordinates_type = "ENU";
LLA_figNum =[];
ENU_figNum = figNum;
STH_figNum = [];
reference_unit_tangent_vector =[];
flag_plot_headers_and_tailers =[];

hard_coded_reference_unit_tangent_vector_outer_lanes   = [0.793033249943519   0.609178351949592];
hard_coded_reference_unit_tangent_vector_LC_south_lane = [0.794630317120972   0.607093616431785];

plotFormat = [];

[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, input_coordinates_type,...
    (plotFormat),...
    (reference_unit_tangent_vector),...
    (flag_plot_headers_and_tailers),...
    (LLA_figNum), (ENU_figNum), (STH_figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU')
	assert(isequaln(ENU_trace,Trace_coordinates));
elseif strcmp(input_coordinates_type,'STH') %#ok<UNRCH>
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type);
end


% Make sure plot opened up
assert(isequaln(get(gcf,'Number'),figNum));



%% Test case: input ENU coordinates and plot a trace in only STH

figNum = 20002;
titleString = sprintf('Test case: input ENU coordinates and plot a trace in only STH');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;
 

% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1
Trace_coordinates = 1.0e+02 * [

-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
-0.591458020164000  -1.513620272760000   0.225949259327000
-0.526826099435000  -1.557355626820000   0.226468769561000
-0.455230413850000  -1.601954836740000   0.226828212563000
-0.378844266810000  -1.644026018910000   0.227087638509000
-0.302039949257000  -1.680678797970000   0.227207090339000
-0.217481846757000  -1.715315663660000   0.227336509752000
-0.141767378277000  -1.742610853740000   0.227585981357000
-0.096035753167200  -1.756950994360000   0.227825672033000
];


plotFormat = [];
input_coordinates_type = "ENU";
LLA_figNum =[];
ENU_figNum = [];
STH_figNum = figNum;
reference_unit_tangent_vector =[];
flag_plot_headers_and_tailers =[];


[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, input_coordinates_type,...
    (plotFormat),...
    (reference_unit_tangent_vector),...
    (flag_plot_headers_and_tailers),...
    (LLA_figNum), (ENU_figNum), (STH_figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU')
	assert(isequaln(ENU_trace,Trace_coordinates));
elseif strcmp(input_coordinates_type,'STH') %#ok<UNRCH>
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type);
end


% Make sure plot opened up
assert(isequaln(get(gcf,'Number'),figNum));



%% Test case: input STH coordinates and plot a trace in only STH

figNum = 20003;
titleString = sprintf('Test case: input STH coordinates and plot a trace in only STH');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1
Trace_coordinates = 1.0e+02 * [
    -1.417887076590627  -0.734065638611450
    -1.403976165265653  -0.790324747332070
    -1.388899679423392  -0.843698168878688
    -1.364092650055747  -0.917689233677463
    -1.334276443299194  -0.996594401662616
    -1.299118841207131  -1.076398980722342
    -1.260339470150470  -1.152151801052434
    -1.214174858471968  -1.231009988940817
    -1.170580581946491  -1.298665344937900
    -1.142946654037681  -1.337823833081837
    ];
Trace_coordinates(:,3) = Trace_coordinates(:,1)*0;
plotFormat = [];

input_coordinates_type = "STH";
LLA_figNum =[];
ENU_figNum = [];
STH_figNum = figNum;
reference_unit_tangent_vector =[];
flag_plot_headers_and_tailers =[];

[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, input_coordinates_type,...
    (plotFormat),...
    (reference_unit_tangent_vector),...
    (flag_plot_headers_and_tailers),...
    (LLA_figNum), (ENU_figNum), (STH_figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU')
	assert(isequaln(ENU_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'STH') 
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type); %#ok<UNRCH>
end


% Make sure plot opened up
assert(isequaln(get(gcf,'Number'),figNum));



%% Test case: input STH coordinates and plot a trace in only LLA

figNum = 20004;
titleString = sprintf('Test case: input STH coordinates and plot a trace in only LLA');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1
Trace_coordinates = 1.0e+02 * [
    -1.417887076590627  -0.734065638611450
    -1.403976165265653  -0.790324747332070
    -1.388899679423392  -0.843698168878688
    -1.364092650055747  -0.917689233677463
    -1.334276443299194  -0.996594401662616
    -1.299118841207131  -1.076398980722342
    -1.260339470150470  -1.152151801052434
    -1.214174858471968  -1.231009988940817
    -1.170580581946491  -1.298665344937900
    -1.142946654037681  -1.337823833081837
    ];
Trace_coordinates(:,3) = Trace_coordinates(:,1)*0;

plotFormat = [];
input_coordinates_type = "STH";
LLA_figNum =figNum;
ENU_figNum = [];
STH_figNum = [];
reference_unit_tangent_vector =[];
flag_plot_headers_and_tailers =[];

[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, input_coordinates_type,...
    (plotFormat),...
    (reference_unit_tangent_vector),...
    (flag_plot_headers_and_tailers),...
    (LLA_figNum), (ENU_figNum), (STH_figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU')
	assert(isequaln(ENU_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'STH') 
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type); %#ok<UNRCH>
end


% Make sure plot opened up
assert(isequaln(get(gcf,'Number'),figNum));



%% Test case: input STH coordinates and plot a trace in only ENU

figNum = 20005;
titleString = sprintf('Test case: input STH coordinates and plot a trace in only ENU');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1
Trace_coordinates = 1.0e+02 * [
    -1.417887076590627  -0.734065638611450
    -1.403976165265653  -0.790324747332070
    -1.388899679423392  -0.843698168878688
    -1.364092650055747  -0.917689233677463
    -1.334276443299194  -0.996594401662616
    -1.299118841207131  -1.076398980722342
    -1.260339470150470  -1.152151801052434
    -1.214174858471968  -1.231009988940817
    -1.170580581946491  -1.298665344937900
    -1.142946654037681  -1.337823833081837
    ];
Trace_coordinates(:,3) = Trace_coordinates(:,1)*0;
plotFormat = [];
input_coordinates_type = "STH";
LLA_figNum =[];
ENU_figNum = figNum;
STH_figNum = [];
reference_unit_tangent_vector =[];
flag_plot_headers_and_tailers =[];

[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, input_coordinates_type,...
    (plotFormat),...
    (reference_unit_tangent_vector),...
    (flag_plot_headers_and_tailers),...
    (LLA_figNum), (ENU_figNum), (STH_figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU')
	assert(isequaln(ENU_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'STH') 
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type); %#ok<UNRCH>
end


% Make sure plot opened up
assert(isequaln(get(gcf,'Number'),figNum));


%% Test case: input LLA coordinates and plot all traces
% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1

figNum = 20006;
titleString = sprintf('Test case: input LLA coordinates and plot all traces');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

Trace_coordinates = 1.0e+02 *[

0.408623854107731  -0.778367360663248   3.667869999985497
0.408623527614556  -0.778366824471459   3.667869999850096
0.408623228140075  -0.778366298073317   3.667860000095597
0.408622834336925  -0.778365531515185   3.668379999958485
0.408622432755178  -0.778364682365638   3.668739999760671
0.408622053936209  -0.778363776401051   3.669000000069386
0.408621723905615  -0.778362865478155   3.669120000111036
0.408621412026466  -0.778361862594228   3.669249999930642
0.408621166253217  -0.778360964599280   3.669500000276769
0.408621037130544  -0.778360422209667   3.669740000166511
];

clear plotFormat
plotFormat.Color = [1 1 1];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;


input_coordinates_type = "LLA";
LLA_figNum = figNum + 1073;
ENU_figNum = figNum + 1074;
STH_figNum = figNum;
reference_unit_tangent_vector =[];
flag_plot_headers_and_tailers =[];

[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, input_coordinates_type,...
    (plotFormat),...
    (reference_unit_tangent_vector),...
    (flag_plot_headers_and_tailers),...
    (LLA_figNum), (ENU_figNum), (STH_figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); 
elseif strcmp(input_coordinates_type,'ENU') %#ok<UNRCH>
	assert(isequaln(ENU_trace,Trace_coordinates));
elseif strcmp(input_coordinates_type,'STH') 
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type);
end


% Make sure plot opened up
assert(isequaln(get(gcf,'Number'),figNum));


%% Test case: Plot the electric poles on the test track

figNum = 20007;
titleString = sprintf('Test case: Plot the electric poles on the test track');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Power Pole by the garage, Height ~ 8 meters
Trace_coordinates = [
    -41.54388324160499 -111.0086546354483 -12.592103434894112
    -41.569363315580546 -110.75959350573615 -12.613099216676304
    -41.34223821788768 -110.66675022734344 -12.70109625294922
    -41.162258919321594 -110.78811147949827 -12.855097101992692
    ];

input_coordinates_type = "ENU";
LLA_figNum = figNum; % the figure for the LLA plot; with no figure number, nothing is plotted
[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(Trace_coordinates, input_coordinates_type, [], [], [], LLA_figNum);

figHandle = findall(groot,'Type','figure','Number',figNum);
sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU')
	assert(isequaln(ENU_trace,Trace_coordinates));
elseif strcmp(input_coordinates_type,'STH') %#ok<UNRCH>
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type);
end

% Make sure plot opened up: this case's figure has map axes in it
assert(~isempty(findobj(figHandle,'Type','geoaxes')));


%% Test case: Plotting when input data (Trace_coordinates) contains NaNs

figNum = 20008; 
titleString = sprintf('DEMO case: Plotting when input data (Trace_coordinates) contains NaNs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1
Trace_coordinates = 1.0e+02 * [

-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
-0.591458020164000  -1.513620272760000   0.225949259327000
-0.526826099435000  -1.557355626820000   0.226468769561000
-0.455230413850000  -1.601954836740000   0.226828212563000
-0.378844266810000  -1.644026018910000   0.227087638509000
-0.302039949257000  -1.680678797970000   0.227207090339000
-0.217481846757000  -1.715315663660000   0.227336509752000
-0.141767378277000  -1.742610853740000   0.227585981357000
-0.096035753167200  -1.756950994360000   0.227825672033000
nan nan nan
];

input_coordinates_type = "ENU";
LLA_figNum = figNum; % the figure for the LLA plot; with no figure number, nothing is plotted
[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(Trace_coordinates, input_coordinates_type, [], [], [], LLA_figNum);

figHandle = findall(groot,'Type','figure','Number',figNum);
sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)-1); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)-1); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU')
	assert(isequaln(ENU_trace,Trace_coordinates));
elseif strcmp(input_coordinates_type,'STH') %#ok<UNRCH>
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type);
end


%% Test case: Plotting when ENU input data (Trace_coordinates) contains NaN separated values

figNum = 20009; 
titleString = sprintf('DEMO case: Plotting when ENU input data (Trace_coordinates) contains NaN separated values');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1
Trace_coordinates = 1.0e+02 * [

-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
-0.591458020164000  -1.513620272760000   0.225949259327000
-0.526826099435000  -1.557355626820000   0.226468769561000
nan nan nan
-0.455230413850000  -1.601954836740000   0.226828212563000
-0.378844266810000  -1.644026018910000   0.227087638509000
-0.302039949257000  -1.680678797970000   0.227207090339000
nan nan nan
-0.217481846757000  -1.715315663660000   0.227336509752000
-0.141767378277000  -1.742610853740000   0.227585981357000
-0.096035753167200  -1.756950994360000   0.227825672033000
];

input_coordinates_type = "ENU";
LLA_figNum = figNum; % the figure for the LLA plot; with no figure number, nothing is plotted
[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(Trace_coordinates, input_coordinates_type, [], [], [], LLA_figNum);

figHandle = findall(groot,'Type','figure','Number',figNum);
sgtitle(figHandle, titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU')
	assert(isequaln(ENU_trace,Trace_coordinates));
elseif strcmp(input_coordinates_type,'STH') %#ok<UNRCH>
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type);
end

%% Test case: Plotting when LLA input data (Trace_coordinates) contains NaN separated values
% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1

figNum = 20010;
titleString = sprintf('Test case: Plotting when LLA input data (Trace_coordinates) contains NaN separated values');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

Trace_coordinates = 1.0e+02 *[

0.408623854107731  -0.778367360663248   3.667869999985497
0.408623527614556  -0.778366824471459   3.667869999850096
0.408623228140075  -0.778366298073317   3.667860000095597
nan nan nan
0.408622834336925  -0.778365531515185   3.668379999958485
0.408622432755178  -0.778364682365638   3.668739999760671
0.408622053936209  -0.778363776401051   3.669000000069386
0.408621723905615  -0.778362865478155   3.669120000111036
nan nan nan
0.408621412026466  -0.778361862594228   3.669249999930642
0.408621166253217  -0.778360964599280   3.669500000276769
0.408621037130544  -0.778360422209667   3.669740000166511
];

clear plotFormat
plotFormat.Color = [1 1 1];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;


input_coordinates_type = "LLA";
LLA_figNum = figNum + 1073;
ENU_figNum = figNum + 1074;
STH_figNum = figNum;
reference_unit_tangent_vector =[];
flag_plot_headers_and_tailers =[];

[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, input_coordinates_type,...
    (plotFormat),...
    (reference_unit_tangent_vector),...
    (flag_plot_headers_and_tailers),...
    (LLA_figNum), (ENU_figNum), (STH_figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); 
elseif strcmp(input_coordinates_type,'ENU') %#ok<UNRCH>
	assert(isequaln(ENU_trace,Trace_coordinates));
elseif strcmp(input_coordinates_type,'STH') 
	assert(isequaln(STH_trace,Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type);
end


% Make sure plot opened up
assert(isequaln(get(gcf,'Number'),figNum));

%% Test case: Plotting when STH input data (Trace_coordinates) contains NaN separated values
% FieldMeasurements_OriginalTrackLane_OuterMarkerClusterSolidWhite_1

figNum = 20011;
titleString = sprintf('Test case: Plotting when STH input data (Trace_coordinates) contains NaN separated values');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

Trace_coordinates = 1.0e+02 * [
    -1.417887076590627  -0.734065638611450
    -1.403976165265653  -0.790324747332070
    -1.388899679423392  -0.843698168878688
	nan nan
    -1.364092650055747  -0.917689233677463
    -1.334276443299194  -0.996594401662616
    -1.299118841207131  -1.076398980722342
    -1.260339470150470  -1.152151801052434
	nan nan
    -1.214174858471968  -1.231009988940817
    -1.170580581946491  -1.298665344937900
    -1.142946654037681  -1.337823833081837
    ];

clear plotFormat
plotFormat.Color = [1 1 1];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;


input_coordinates_type = "STH";
LLA_figNum = figNum;
ENU_figNum = [];
STH_figNum = [];
reference_unit_tangent_vector =[];
flag_plot_headers_and_tailers =[];

[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, input_coordinates_type,...
    (plotFormat),...
    (reference_unit_tangent_vector),...
    (flag_plot_headers_and_tailers),...
    (LLA_figNum), (ENU_figNum), (STH_figNum));

sgtitle(titleString, 'Interpreter','none');

% Check variable types
assert(isnumeric(LLA_trace));
assert(isnumeric(ENU_trace));
assert(isnumeric(STH_trace));

% Check variable sizes
assert(size(LLA_trace,1)==size(Trace_coordinates,1)); 
assert(size(LLA_trace,2)==size(Trace_coordinates,2)+1); 

assert(size(ENU_trace,1)==size(Trace_coordinates,1)); 
assert(size(ENU_trace,2)==size(Trace_coordinates,2)+1); 

assert(size(STH_trace,1)==size(Trace_coordinates,1)); 
assert(size(STH_trace,2)==size(Trace_coordinates,2)+1); 

% Check variable values
if strcmp(input_coordinates_type,'LLA')
	assert(isequaln(LLA_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'ENU') 
	assert(isequaln(ENU_trace,Trace_coordinates)); %#ok<UNRCH>
elseif strcmp(input_coordinates_type,'STH') 
	assert(isequaln(STH_trace(:,1:2),Trace_coordinates));
else
	error('Unrecognized input_coordinates_type: %s', input_coordinates_type); %#ok<UNRCH>
end


% Make sure plot opened up
assert(isequaln(get(gcf,'Number'),figNum));

%% Test case: coordinate type in lower case ('enu') works like "ENU"
% Bug A5 (review of 2026-12-08): the coordinate type was never checked, so
% anything but exactly "LLA", "ENU" or "STH" fell through every branch and
% the call stopped with "Unrecognized ... LLA_positions_cell_array".

figNum = 20012;
titleString = sprintf('Test case: coordinate type in lower case works like upper case');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% A short piece of the outer lane marker trace, in ENU
Trace_coordinates = 1.0e+02 * [
-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
-0.591458020164000  -1.513620272760000   0.225949259327000
-0.526826099435000  -1.557355626820000   0.226468769561000
];

% The same call twice: type given in upper case, then in lower case
[LLA_upper, ENU_upper, STH_upper] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, "ENU", ([]), ([]), ([]), ([]), (figNum), ([]));
[LLA_lower, ENU_lower, STH_lower] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, 'enu', ([]), ([]), ([]), ([]), (figNum), ([]));

% Same results both ways
assert(isequaln(LLA_upper, LLA_lower));
assert(isequaln(ENU_upper, ENU_lower));
assert(isequaln(STH_upper, STH_lower));

%% Test case: an unknown coordinate type gives a clear error
% Bug A5 (review of 2026-12-08), second part: say what is wrong.

figNum = 20013;
titleString = sprintf('Test case: an unknown coordinate type gives a clear error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

Trace_coordinates = 1.0e+02 * [
-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
];

errorID = '';
try
    fcn_plotRoad_plotTraces(Trace_coordinates, "XYZ");
catch thisError
    errorID = thisError.identifier;
end
% The ID was fcn_plotRoad_plotTraces:unknownCoordinateType before
% 2026_12_17 (function template v1.2, W025)
assert(strcmp(errorID, 'plotRoad:plotTraces:badInputCoordinatesType'));
close all;

%% Test case: each bad input gives its own error ID

figNum = 20014;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

goodTrace = 1.0e+02 * [
-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
];

% Each row: the inputs, then the error ID expected
badCases = {
    {goodTrace(:,1), "ENU"},                  'plotRoad:plotTraces:badTraceCoordinates';     % one column
    {[goodTrace goodTrace(:,1)], "ENU"},      'plotRoad:plotTraces:badTraceCoordinates';     % four columns
    {'abc', "ENU"},                           'plotRoad:plotTraces:badTraceCoordinates';     % not numbers
    {goodTrace, "XYZ"},                       'plotRoad:plotTraces:badInputCoordinatesType'; % unknown type
    {goodTrace, 7},                           'plotRoad:plotTraces:badInputCoordinatesType'; % a number, not a type
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_plotTraces(badCases{ith_case,1}{:});
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end
close all;

%% Test case: optional inputs given as [] act as if left out
% Function template v1.2 (W025): the inputs are now declared in an
% arguments block, with [] as each default. An older call that gives []
% for an input must give the same result as one that leaves it out.

figNum = 20015;
titleString = sprintf('Test case: optional inputs given as [] act as if left out');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

Trace_coordinates = 1.0e+02 * [
-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
-0.591458020164000  -1.513620272760000   0.225949259327000
];

% 3 inputs (no figure number, so outputs only) vs. all 8 (plotted)
[LLA_short, ENU_short, STH_short] = fcn_plotRoad_plotTraces(Trace_coordinates, "ENU", ([]));
[LLA_long, ENU_long, STH_long] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, "ENU", ([]), ([]), ([]), (figNum), ([]), ([]));

% Same outputs both ways
assert(isequaln(LLA_short, LLA_long));
assert(isequaln(ENU_short, ENU_long));
assert(isequaln(STH_short, STH_long));

% The long call plotted into figNum. Figures are found by handle, not gcf
assert(~isempty(findall(groot,'Type','figure','Number',figNum)));
close all;

%% Test case: with no figure number, nothing is plotted
% Before 2026_12_23 the LLA trace went into figure 678532, which the caller
% had not named (W039, Q099 A; review A6)

figNum = 20016;
titleString = sprintf('Test case: with no figure number, nothing is plotted');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
close all;

Trace_coordinates = 1.0e+02 * [
-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
-0.591458020164000  -1.513620272760000   0.225949259327000
];

% Each coordinate type, with the figure numbers left out, then given as []
[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(Trace_coordinates, "ENU");
fcn_plotRoad_plotTraces(LLA_trace, "LLA");
fcn_plotRoad_plotTraces(STH_trace, "STH");
fcn_plotRoad_plotTraces(Trace_coordinates, "ENU", [], [], [], [], [], []);

% The outputs are still computed
assert(isequaln(ENU_trace, Trace_coordinates));
assert(isequal(size(LLA_trace), size(Trace_coordinates)));
assert(isequal(size(STH_trace), size(Trace_coordinates)));

% Make sure no figure opened
assert(isempty(findall(groot,'Type','figure')));

%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% FAST Mode figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: TEST mode cases\n');

%% FAST case: last figure number = -1, nothing is plotted
% Bug A6, fast-mode part (review of 2026-12-08): with the last input set
% to -1 the function still plotted (into its default figure 678532).

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, STH_figNum=-1\n',figNum);
figure(figNum); close(figNum);

Trace_coordinates = 1.0e+02 * [
-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
-0.591458020164000  -1.513620272760000   0.225949259327000
-0.526826099435000  -1.557355626820000   0.226468769561000
];

% Test the function in fast mode: all 8 inputs, the last one -1
[LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(...
    Trace_coordinates, "ENU", ([]), ([]), ([]), ([]), ([]), (-1));

% The outputs are still computed
assert(isequaln(ENU_trace, Trace_coordinates));
assert(size(LLA_trace,1)==size(Trace_coordinates,1));
assert(size(STH_trace,1)==size(Trace_coordinates,1));

% Make sure no figure opened
assert(isempty(findall(groot,'Type','figure')));


%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

% close all;
% fprintf(1,'Figure: 9XXXXXX: TEST mode cases\n');

%% BUG

%% Fail conditions
% These calls are meant to stop with an error, so they never run in the
% test suite; change 1==0 to 1==1 to see each error message.
if 1==0

    %% FAIL 1: only one input (the coordinate type is required)
    figNum = 90001;
    fprintf(1,'Figure: %.0f: FAIL case, coordinate type missing\n',figNum);
    figure(figNum); close(figNum);

    Trace_coordinates = 1.0e+02 * [
        -0.681049494040000  -1.444101004200000   0.225959982543000
        -0.635840916402000  -1.480360972130000   0.225959615156000
        ];

    fcn_plotRoad_plotTraces(Trace_coordinates);

    %% FAIL 2: an unknown coordinate type (only "LLA", "ENU" or "STH")
    figNum = 90002;
    fprintf(1,'Figure: %.0f: FAIL case, unknown coordinate type\n',figNum);
    figure(figNum); close(figNum);

    Trace_coordinates = 1.0e+02 * [
        -0.681049494040000  -1.444101004200000   0.225959982543000
        -0.635840916402000  -1.480360972130000   0.225959615156000
        ];

    fcn_plotRoad_plotTraces(Trace_coordinates, "XYZ");

end

%% testing speed of function
% NOTHING to test - plot requires figNum input 
%
% % load inputs
% Trace_coordinates = [
%     -41.54388324160499 -111.0086546354483 -12.592103434894112
%     -41.569363315580546 -110.75959350573615 -12.613099216676304
%     -41.34223821788768 -110.66675022734344 -12.70109625294922
%     -41.162258919321594 -110.78811147949827 -12.855097101992692
%     ];
% 
% input_coordinates_type = "ENU";
% plot_color = [];
% line_width = [];
% reference_unit_tangent_vector =[];
% flag_plot_headers_and_tailers =[];
% flag_plot_points =[];
% % Speed Test Calculation
% figNum=[];
% REPS=5; minTimeSlow=Inf;
% tic;
% %slow mode calculation - code copied from plotVehicleXYZ
% for i=1:REPS
%     tstart=tic;
%     [LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(Trace_coordinates, input_coordinates_type,...
%         plot_color,line_width,...
%         figNum,figNum,figNum,reference_unit_tangent_vector,...
%         flag_plot_headers_and_tailers, flag_plot_points);
%     telapsed=toc(tstart);
%     minTimeSlow=min(telapsed,minTimeSlow);
% end
% averageTimeSlow=toc/REPS;
% %slow mode END
% %Fast Mode Calculation
% figNum = -1;
% minTimeFast = Inf;
% tic;
% for i=1:REPS
%     tstart = tic;
%     [LLA_trace, ENU_trace, STH_trace] = fcn_plotRoad_plotTraces(Trace_coordinates, input_coordinates_type,...
%         plot_color,line_width,...
%         figNum,figNum,figNum,reference_unit_tangent_vector,...
%         flag_plot_headers_and_tailers, flag_plot_points);
%     telapsed = toc(tstart);
%     minTimeFast = min(telapsed,minTimeFast);
% end
% averageTimeFast = toc/REPS;
% %Display Console Comparison
% if 1==1
%     fprintf(1,'\n\nComparison of fcn_plotRoad_plotTraces without speed setting (slow) and with speed setting (fast):\n');
%     fprintf(1,'N repetitions: %.0d\n',REPS);
%     fprintf(1,'Slow mode average speed per call (seconds): %.5f\n',averageTimeSlow);
%     fprintf(1,'Slow mode fastest speed over all calls (seconds): %.5f\n',minTimeSlow);
%     fprintf(1,'Fast mode average speed per call (seconds): %.5f\n',averageTimeFast);
%     fprintf(1,'Fast mode fastest speed over all calls (seconds): %.5f\n',minTimeFast);
%     fprintf(1,'Average ratio of fast mode to slow mode (unitless): %.3f\n',averageTimeSlow/averageTimeFast);
%     fprintf(1,'Fastest ratio of fast mode to slow mode (unitless): %.3f\n',minTimeSlow/minTimeFast);
% end
% %Assertion on averageTime NOTE: Due to the variance, there is a chance that
% %the assertion will fail.
% assert(averageTimeFast<averageTimeSlow);

%%
% % Power pole by the gas tank, Height ~ 10 meters
% Trace_coordinates = [
%     -21.40996058267557 -155.877934772639 -12.619945213934377
%     -21.696278918166733 -155.5923098173332 -12.799939125302663
%     -21.49622204557925 -155.39168323388697 -13.076933568764803
%     -21.303510770519477 -155.80328193434454 -12.990942944232422
%     ];
% 
% 
% % Power pole by the detour, Height ~ 9 meters
% Trace_coordinates = [
%     78.71383357714284 -60.13763178116716 -10.848769161102917
%     79.03023381125868 -60.32544193559029 -10.837774873095212
%     79.10750861899513 -59.97611791541015 -10.928772508608263
%     ];
% 
% % Pole by the power box
% Trace_coordinates = [
%     177.25079175008634 -65.87782891848394 -10.944800271314927
%     177.15685372419267 -65.77935090065267 -10.904796673066361
%     177.31311993605033 -65.64101993680194 -10.965799568491546
%     177.14152953801488 -65.55493136920194 -10.938793925945527
%     ];
% 
% % Pole by the lane test area,Height ~ 10.5 meters
% Trace_coordinates = [
%     261.5226068612395 0.9362222334994122 -10.041353704834773
%     ];
% 
% % Pole at the crash test area - East, Height ~ 13 meters
% Trace_coordinates = [
%     236.28759539790076 183.8291816550618 -7.3790257131302175
%     236.05407107157055 183.5837907686659 -7.360009986409101
%     236.3207845599469 183.41359282485251 -7.457014939358887
%     236.5685821050103 183.69361452995355 -7.392032167109995
%     ];
% 
% % Pole at the crash test area - Middle, Height ~ 13 meters
% Trace_coordinates = [
%     128.68142817896114 169.2357589741786 -8.40854669915419
%     128.62742879585699 169.6217723298374 -8.4625559274015
%     128.25611223548336 169.41805880145833 -8.259542975238142
%     ];
% 
% 
% % Pole with the time led, Height ~ 13 meters
% Trace_coordinates = [
%     29.746349250935626 124.74785860585521 -9.039292080071405
%     29.447189318890306 124.39763191177158 -8.900283825174755
%     30.176223319201664 124.77931428005161 -9.054294749489568
%     28.094379928955114 124.17387655376811 -15.252273398621956
%     ];
% 
% 
% Pole - white pipe
% 241.20944407887026 -72.95601156337904 -9.364972520487274
% 
% Pole - opposite box
% 200.0578802380644 -46.661535005989734 -9.5033039405793
% 
% Pole on the grass by the storage bin
% 382.36760523575947 109.15657120766576 -8.940380675262062
% 
% Power box by the road
% 393.94356305208527 95.94396223194781 -10.592871155655226
% 
% Power box no lid
% 382.1248461037517 90.26906282091701 -10.351070077201964
% 
% Light Pole east corner
% 468.7771748930397 128.66683330454703 -8.282502229370525
% Height 22 meters
% 
% Light Pole North Corner
% 419.5481152890079 210.2952422867348 -9.173253201708432
% Height 12 meters
% 
% Light pole by the bridge
% -111.36353729525754 21.531683473911414 -10.675007158762758
% Height 12 meters
% 
% 
% Light pole by the road
% -54.9088363936229 -218.70867368807137 -14.809994690085148
% Height 8 meters
% 
% 
