%% script_test_fcn_plotRoad_plotLL.m
% This is a script to exercise the function: fcn_plotRoad_plotLL.m
% This function was written on 2023_06_07 by S. Brennan, sbrennan@psu.edu
% and Vaishnavi Wagh, vbw5054@psu.edu

% REVISION HISTORY:
% 
% 2023_06_07 by Sean Brennan, sbrennan@psu.edu
% - First write of the code
% 
% 2025_11_01 - Aneesh Batchu
% - Updated the script to the latest format
%
% 2026_12_09 by S. Brennan, drafted with Claude
% - Second figure 20005 renumbered 20006 (figure numbers unique, X4)
% - Added TEST case 20007 (one-column LLdata gives a clear error) and FAST
%   case 80001 (figNum = -1 opens no figure), bug A9
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The fail-condition section is code again (it was commented out), with
%   case 90001: one-column LLdata (W009, X4)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10004 (the FigNum=
%   % form), TEST cases 20008 (both forms give the same plot, in figures
%   % 20008 and 20009), 20010 (both forms at once is an error), 20011
%   % (each bad input gives its own error ID), and FAST case 80002
%   % (FigNum=-1)
% - TEST case 20007 checks the new error ID plotRoad:plotLL:badLLdata
%   % (was fcn_plotRoad_plotLL:badLLdata)
% - Added TEST case 20012: LLdata with no figure number plots nothing,
%   % with no error (bug B008, Q054 A)
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The new Axes= option (W021, Q062 B): DEMO case 10005 (two maps in one
%   % figure) and TEST case 20013 (adding to a map, FigNum with Axes, and
%   % the error IDs badAxes and axesNotInFigure)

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

%% DEMO case: only opens and initializes plot

figNum = 10001; 
titleString = sprintf('DEMO case: only opens and initializes plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% call the function with empty inputs, and it should create the plot with
% the focus on the test track, satellite view
h_geoplot = fcn_plotRoad_plotLL;

% Check results
assert(ishandle(h_geoplot));

%% DEMO case: all defaults, no data. Also opens and initializes plot

figNum = 10002; 
titleString = sprintf('DEMO case: all defaults, no data. Also opens and initializes plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

LLdata = [];

% Test the function
plotFormat = [];
h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));

title(sprintf('Example %.0d: showing initializing plot to figure number',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% DEMO case: opens and inializes plot to the data point

figNum = 10003; 
titleString = sprintf('DEMO case: ppens and inializes plot to the data point');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

LLdata = [40.43073, -79.87261, 0];
% LLdata = [40.86368573, -77.83592832, 0];

% Test the function
plotFormat = [];
h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));

title(sprintf('Example %.0d: showing initializing plot to figure number',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% DEMO case: Giving the figure number as FigNum=

figNum = 10004;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

LLdata = [
    40.86426763900005, -77.83108116099999
    40.86432365200005, -77.83098509099995
    40.86435301300003, -77.83093857199998
    40.86439877000004, -77.83087253399998];

% Test the function. LLdata: the [Latitude Longitude] points; 'r.-': red
% dots joined by lines; FigNum=figNum: the figure to plot into ([] for a
% new figure, -1 for fast mode)
h_geoplot = fcn_plotRoad_plotLL(LLdata, 'r.-', FigNum=figNum);

% Check results: a line, in this figure
assert(ishandle(h_geoplot));
assert(isequal(ancestor(h_geoplot,'figure'), findall(groot,'Type','figure','Number',figNum)));

%% DEMO case: two maps side by side in one figure, with Axes=

figNum = 10005;
titleString = sprintf('DEMO case: two maps side by side in one figure, with Axes=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

LLdata = [
    40.86426763900005, -77.83108116099999
    40.86432365200005, -77.83098509099995
    40.86435301300003, -77.83093857199998
    40.86439877000004, -77.83087253399998];

% The figure and its two map axes, made first
figHandle = figure(figNum);
leftMap = geoaxes('Parent', figHandle, 'Position', [0.05 0.1 0.42 0.8]);
rightMap = geoaxes('Parent', figHandle, 'Position', [0.55 0.1 0.42 0.8]);

figuresBefore = numel(findall(groot,'Type','figure'));   % (for automatic testing only)

% LLdata: the [Latitude Longitude] points; 'r.-' and 'b.-': the plot
% styles; Axes=leftMap / Axes=rightMap: the map axes to plot into (no
% figure number needed)
h_left = fcn_plotRoad_plotLL(LLdata, 'r.-', Axes=leftMap);
h_right = fcn_plotRoad_plotLL(LLdata, 'b.-', Axes=rightMap);

% Check results: each line in its own map, and no other figure opened
assert(isequal(h_left.Parent, leftMap) && isequal(h_right.Parent, rightMap));
assert(isequal(numel(findall(groot,'Type','figure')), figuresBefore));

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

%% Test case: Plot LL data 

% Plot data onto an empty figure. This will force the code to check to see
% if the figure has data inside it, and if not, it will prepare the figure
% the same way as a new figure.

figNum = 20001;
titleString = sprintf('Test case: Plot LL data');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in some dummy data (East curve from scenario 1_1)

data3 = [
    -77.83108116099999,40.86426763900005,0
    -77.83098509099995,40.86432365200005,0
    -77.83093857199998,40.86435301300003,0
    -77.83087253399998,40.86439877000004,0
    -77.83080882499996,40.86444684500003,0
    -77.83075077399997,40.86449883100005,0
    -77.83069596999997,40.86455288200005,0
    -77.83064856399994,40.86461089600004,0
    -77.83060707999994,40.86467151800008,0
    -77.83057291199998,40.86473474700006,0
    -77.83054614799994,40.86479999100004,0
    -77.83052443199995,40.86486635700004,0
    -77.83051053899999,40.86493399600005,0
    -77.83050385699994,40.86500232600008,0
    -77.83050469499995,40.86507096000003,0
    -77.83051096999998,40.86513880700005,0
    -77.83051548199995,40.86516167900004,0
    -77.83052813799998,40.86520696400004,0
    -77.83055303799995,40.86527300500006,0
    -77.83058410099994,40.86533739600003,0
    -77.83062308399997,40.86539921800005,0
    -77.83066833899994,40.86545839100006,0
    -77.83071974699999,40.86551445800006,0
    -77.83077704999994,40.86556697700007,0
    -77.83084030799995,40.86561520700008,0
    -77.83090661499995,40.86566081200004,0
    -77.83097722599996,40.86570252900003,0
    -77.83105323399997,40.86573830000003,0
    -77.83113270799998,40.86576916300004,0
    -77.83121508099998,40.86579495800004,0
    -77.83129931099995,40.86581674200005,0
    -77.83138581099996,40.86583237300005,0
    -77.83147340899995,40.86584355000008,0
    -77.83156186599996,40.86584960200003,0
    -77.83165067999994,40.86585007100007,0
    -77.83173939599999,40.86584604200004,0
    -77.83182788999994,40.86583809200005,0
    -77.83191641299999,40.86582709200007,0
    -77.83198191299994,40.86581637600005,0
    -77.83211176999998,40.86579081600007,0
    ];

% NOTE: above data is in BAD column order, so we
% have to manually rearrange it.
LLdata = [data3(:,2), data3(:,1), data3(:,3)];

% Test the function
plotFormat = [];
h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));

title(sprintf('Example %.0d: showing plotting of data',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% Test case: plot data onto an existing figure

figNum = 20002;
titleString = sprintf('Test case: Plot data onto an existing figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% call the function with empty inputs, but with a figure number,
% and it should create the plot with
% the focus on the test track, satellite view
LLdata = [];

% Test the function
plotFormat = [];
h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));

% Check results
assert(ishandle(h_geoplot));


% Now call the function again to plot data into an existing figure to check
% that this works
data3 = [
    -77.83108116099999,40.86426763900005,0
    -77.83098509099995,40.86432365200005,0
    -77.83093857199998,40.86435301300003,0
    -77.83087253399998,40.86439877000004,0
    -77.83080882499996,40.86444684500003,0
    -77.83075077399997,40.86449883100005,0
    -77.83069596999997,40.86455288200005,0
    -77.83064856399994,40.86461089600004,0];

% NOTE: above data is in BAD column order, so we
% have to manually rearrange it.
LLdata = [data3(:,2), data3(:,1), data3(:,3)];

% Test the function
plotFormat = [];
h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));

title(sprintf('Example %.0d: showing plotting of data on existing figure',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% Test case: plot data with simple formatting string

figNum = 20003;
titleString = sprintf('Test case: Plot data with simple formatting string');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
data3 = [
    -77.83108116099999,40.86426763900005,0
    -77.83098509099995,40.86432365200005,0
    -77.83093857199998,40.86435301300003,0
    -77.83087253399998,40.86439877000004,0
    -77.83080882499996,40.86444684500003,0
    -77.83075077399997,40.86449883100005,0
    -77.83069596999997,40.86455288200005,0
    -77.83064856399994,40.86461089600004,0];

% NOTE: above data is in BAD column order, so we
% have to manually rearrange it.
LLdata = [data3(:,2), data3(:,1), data3(:,3)];

% Test the function
plotFormat = 'y.-';
h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));

title(sprintf('Example %.0d: showing use of simple formatting string',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% Test case: Plot data with user-given color vector

figNum = 20004;
titleString = sprintf('Test case: Plot data with user-given color vector');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
data3 = [
    -77.83108116099999,40.86426763900005,0
    -77.83098509099995,40.86432365200005,0
    -77.83093857199998,40.86435301300003,0
    -77.83087253399998,40.86439877000004,0
    -77.83080882499996,40.86444684500003,0
    -77.83075077399997,40.86449883100005,0
    -77.83069596999997,40.86455288200005,0
    -77.83064856399994,40.86461089600004,0];

% NOTE: above data is in BAD column order, so we
% have to manually rearrange it.
LLdata = [data3(:,2), data3(:,1), data3(:,3)];

% Test the function
plotFormat = [0 1 0];
h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));

title(sprintf('Example %.0d: showing use of color vector',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));


%% Test case: Plot data with structure input

figNum = 20005;
titleString = sprintf('Test case: Plot data with structure input');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function
clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (figNum));
fcn_plotRoad_plotHeadTailXY(XYdata, figNum, plotFormat);

title(sprintf('Example %.0d: showing  color numbers',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% Test case: Start of the PennDOT site 1 area

figNum = 20006;
titleString = sprintf('Test case: Start of the PennDOT site 1 area');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
LLdata = [
    40.4305,-79.873,0
];


% Test the function
clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));
% set(gca,'MapCenter',LLdata(1,1:2));

title(sprintf('Example %.0d: showing use of format structure',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% Test case: LLdata with one column gives a clear error
% Bug A9 (review of 2026-12-08): LLdata was never checked, so bad data
% failed deep inside geoplot with a message that did not say what was wrong.

figNum = 20007;
titleString = sprintf('Test case: LLdata with one column gives a clear error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Only latitudes, no longitudes
LLdata = [40.8642; 40.8643; 40.8644];

errorID = '';
try
    fcn_plotRoad_plotLL((LLdata), ([]), (figNum));
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:plotLL:badLLdata'));
close all;

%% Test case: the FigNum= form and the older 3rd-input form give the same plot

figNum = 20008;
titleString = sprintf('Test case: the FigNum= form and the 3rd-input form give the same plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);
figure(figNum+1); close(figNum+1);

LLdata = [
    40.86426763900005, -77.83108116099999
    40.86432365200005, -77.83098509099995
    40.86435301300003, -77.83093857199998];

% Old form, then new form, each into its own figure
h_geoplotOld = fcn_plotRoad_plotLL(LLdata, 'b.-', figNum);
h_geoplotNew = fcn_plotRoad_plotLL(LLdata, 'b.-', FigNum=figNum+1);

% Check results: the same data and style, each in the figure asked for.
% Figures are found by handle, not gcf (in hidden runs gcf can jump)
assert(isequal(ancestor(h_geoplotOld,'figure'), findall(groot,'Type','figure','Number',figNum)));
assert(isequal(ancestor(h_geoplotNew,'figure'), findall(groot,'Type','figure','Number',figNum+1)));
assert(isequal(h_geoplotOld.LatitudeData, h_geoplotNew.LatitudeData) ...
    && isequal(h_geoplotOld.LongitudeData, h_geoplotNew.LongitudeData));
assert(isequal(h_geoplotOld.Color, h_geoplotNew.Color) && strcmp(h_geoplotOld.Marker, h_geoplotNew.Marker) ...
    && strcmp(h_geoplotOld.LineStyle, h_geoplotNew.LineStyle));
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20010;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

LLdata = [40.8642 -77.8311; 40.8643 -77.8310];
errorID = '';
try
    fcn_plotRoad_plotLL(LLdata, 'b-', figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:plotLL:figNumTwice'));

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20011;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {[40.8642; 40.8643]},                    'plotRoad:plotLL:badLLdata';     % one column
    {'abc'},                                 'plotRoad:plotLL:badLLdata';     % not numbers
    {[40.8642 -77.8311], {'b-'}},            'plotRoad:plotLL:badPlotFormat'; % a cell array
    {[40.8642 -77.8311], 'blue-line'},       'plotRoad:plotLL:badPlotFormat'; % text longer than 4 characters
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_plotLL(badCases{ith_case,1}{:}, 'FigNum', figNum);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end
close all;

%% Test case: data with no figure number plots nothing, with no error
% Bug B008 (found 2026-12-17): with LLdata given and no figure number, the
% function called figure([]) and stopped with an error. Sean, Q054 A: it
% plots nothing, as the other PlotRoad functions do with no figure number.

figNum = 20012;
titleString = sprintf('Test case: data with no figure number plots nothing, with no error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);
close all;

LLdata = [40.8642 -77.8311; 40.8643 -77.8312];

% LLdata alone, then LLdata with a plotFormat
h_geoplot = fcn_plotRoad_plotLL(LLdata);
assert(isequal(h_geoplot,0));
h_geoplot = fcn_plotRoad_plotLL(LLdata, 'r.-');
assert(isequal(h_geoplot,0));

% No figure opened
assert(isempty(findall(groot,'Type','figure')));

%% Test case: Axes= adds to a map; with FigNum it must be the same figure; bad Axes give their own error IDs

figNum = 20013;
titleString = sprintf('Test case: Axes= adds to a map, matches FigNum, and bad Axes give their own error IDs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum); figure(figNum+1); close(figNum+1);
close all;

LLdata = [40.8642 -77.8311; 40.8643 -77.8312; 40.8645 -77.8314];
figHandle = figure(figNum);
mapAxes = geoaxes('Parent', figHandle);

% An empty map is set up, then a second call adds to it (two lines)
fcn_plotRoad_plotLL(LLdata, 'r.-', Axes=mapAxes);
fcn_plotRoad_plotLL(LLdata+0.0001, 'b.-', Axes=mapAxes);
assert(numel(findall(mapAxes,'Type','line'))==2);

% The same figure's number with Axes is fine; FigNum=-1 still plots
% nothing
h_same = fcn_plotRoad_plotLL(LLdata, 'g', FigNum=figNum, Axes=mapAxes);
assert(isequal(h_same.Parent, mapAxes));
h_fast = fcn_plotRoad_plotLL(LLdata, 'g', FigNum=-1, Axes=mapAxes);
assert(isequal(h_fast,0));
assert(numel(findall(mapAxes,'Type','line'))==3);

% Bad Axes: each with its own error ID
otherFigure = figure(figNum+1);
plainAxes = axes('Parent', otherFigure);
badCases = {
    {LLdata, 'r', 'Axes', plainAxes},                   'plotRoad:plotLL:badAxes';          % not map axes
    {LLdata, 'r', 'Axes', [mapAxes mapAxes]},           'plotRoad:plotLL:badAxes';          % two axes
    {LLdata, 'r', 'Axes', 5},                           'plotRoad:plotLL:badAxes';          % a number
    {LLdata, 'r', 'FigNum', figNum+1, 'Axes', mapAxes}, 'plotRoad:plotLL:axesNotInFigure';  % another figure
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_plotLL(badCases{ith_case,1}{:});
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end
close all;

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

%% FAST case: figNum = -1, nothing is plotted
% Bug A9 (review of 2026-12-08), fast-mode part: with figNum = -1 the
% function cleared figNum and opened a new figure to plot in.

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Fill in data
LLdata = [
    40.86426763900005, -77.83108116099999, 0
    40.86432365200005, -77.83098509099995, 0
    40.86435301300003, -77.83093857199998, 0];

% Test the function in fast mode
h_geoplot = fcn_plotRoad_plotLL((LLdata), ([]), (-1));

% Nothing plotted: the handle stays at its starting value
assert(isequal(h_geoplot,0));

% Make sure no figure opened
assert(isempty(findall(groot,'Type','figure')));

%% FAST case: FigNum=-1, nothing is plotted

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

LLdata = [
    40.86426763900005, -77.83108116099999, 0
    40.86432365200005, -77.83098509099995, 0];

% Test the function in fast mode
h_geoplot = fcn_plotRoad_plotLL(LLdata, [], FigNum=-1);

% Nothing plotted, and no figure opened
assert(isequal(h_geoplot,0));
assert(isempty(findall(groot,'Type','figure')));

% %% Basic example - NO FIGURE
% 
% figNum = 80001;
% fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
% figure(figNum); close(figNum);
% 
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% 
% %% Basic example - NO FIGURE
% 
% figNum = 80002;
% fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% figure(figNum); close(figNum);
% 
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% %% Compare speeds of pre-calculation versus post-calculation versus a fast variant
% 
% figNum = 80003;
% fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
% figure(figNum); close(figNum);
% 
% Niterations = 100;
% 
% % Do calculation without pre-calculation
% tic;
% for ith_test = 1:Niterations
% 
% 
% 
% end
% slow_method = toc;
% 
% % Do calculation with pre-calculation, FAST_MODE on
% tic;
% 
% for ith_test = 1:Niterations
% 
% 
% 
% end
% fast_method = toc;
% 
% 
% % Plot results as bar chart
% figure(373737);
% clf;
% hold on;
% 
% X = categorical({'Normal mode','Fast mode'});
% X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
% Y = [slow_method fast_method ]*1000/Niterations;
% bar(X,Y)
% ylabel('Execution time (Milliseconds)')
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));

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

    %% FAIL 1: LLdata must have 2 or 3 columns (latitude, longitude, (altitude))

    figNum = 90001;
    fprintf(1,'Figure: %.0f: FAIL case, LLdata with one column\n',figNum);
    figure(figNum); close(figNum);

    LLdata = [40.86426763900005; 40.86432365200005];
    fcn_plotRoad_plotLL((LLdata), ([]), (figNum));

end


% %% testing speed of function
% 
% 
% % Now call the function again to plot data into an existing figure to check
% % that this works
% data3 = [
%     -77.83108116099999,40.86426763900005,0
%     -77.83098509099995,40.86432365200005,0
%     -77.83093857199998,40.86435301300003,0
%     -77.83087253399998,40.86439877000004,0
%     -77.83080882499996,40.86444684500003,0
%     -77.83075077399997,40.86449883100005,0
%     -77.83069596999997,40.86455288200005,0
%     -77.83064856399994,40.86461089600004,0];
% 
% % NOTE: above data is in BAD column order, so we
% % have to manually rearrange it.
% LLdata = [data3(:,2), data3(:,1), data3(:,3)];
% 
% % Test the function
% clear plotFormat
% plotFormat.Color = [0 1 1];
% plotFormat.Marker = '.';
% plotFormat.MarkerSize = 10;
% plotFormat.LineStyle = '-';
% plotFormat.LineWidth = 3;
% labelText = 'Test of text';
% 
% % Speed Test Calculation
% figNum=[];
% REPS=5; minTimeSlow=Inf;
% tic;
% % Slow mode calculation - code copied from plotVehicleXYZ
% for i=1:REPS
%     tstart=tic;
%     h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));
%     telapsed=toc(tstart);
%     minTimeSlow=min(telapsed,minTimeSlow);
% end
% averageTimeSlow=toc/REPS;
% % Slow mode END
% 
% close all;
% 
% % Fast Mode Calculation
% figNum = -1;
% minTimeFast = Inf;
% tic;
% for i=1:REPS
%     tstart = tic;
%     h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));
%     telapsed = toc(tstart);
%     minTimeFast = min(telapsed,minTimeFast);
% end
% averageTimeFast = toc/REPS;
% 
% % Display Console Comparison
% if 1==1
%     fprintf(1,'\n\nComparison of fcn_plotRoad_plotLL without speed setting (slow) and with speed setting (fast):\n');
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
% assert(averageTimeFast<2*averageTimeSlow);
