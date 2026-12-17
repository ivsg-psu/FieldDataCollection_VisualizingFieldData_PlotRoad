%% script_test_fcn_plotRoad_plotHeadTailLL
% This is a script to exercise the function: fcn_plotRoad_plotHeadTailLL
% This function was written on 2024_08_14 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
% 
% 2024_08_14
% - First write of the code
% 
% 2025_11_01 - Aneesh Batchu
% - Updated the script to the latest format
% 
% 2025_11_06 - Aneesh Batchu
% - Added a test case with NaNs in the input data
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TEST 20005: figNum last (new order) draws the same 4 marks as figNum
%   % second (old order); TEST 20007: no figNum plots nothing (W014)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10003 (the FigNum=
%   % form), TEST cases 20008 (FigNum= draws the same marks as both
%   % older orders), 20009 (both forms at once is an error), 20010 (each
%   % bad input gives its own error ID), and FAST case 80003 (FigNum=-1)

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

%% DEMO case: Plot data onto an empty figure

% Plot data onto an empty figure. This will force the code to check to see
% if the figure has data inside it, and if not, it will prepare the figure
% the same way as a new figure.


figNum = 10001; 
titleString = sprintf('DEMO case: Plot data onto an empty figure');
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
fcn_plotRoad_plotHeadTailLL(LLdata, figNum, plotFormat);

title(sprintf('Example %.0d: showing plotting of data',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));


%% DEMO case: Call the function with empty inputs

figNum = 10002; 
titleString = sprintf('DEMO case: Call the function with empty inputs');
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
fcn_plotRoad_plotHeadTailLL(LLdata, figNum, plotFormat);

title(sprintf('Example %.0d: showing plotting of data on existing figure',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% DEMO case: Giving the figure number as FigNum=

figNum = 10003;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

LLdata = [
    40.86426763900005 -77.83108116099999 0
    40.86432365200005 -77.83098509099995 0
    40.86435301300003 -77.83093857199998 0
    40.86439877000004 -77.83087253399998 0
    40.86444684500003 -77.83080882499996 0
    40.86449883100005 -77.83075077399997 0];
fcn_plotRoad_plotLL(LLdata, 'y.-', figNum);

% Mark the head and tail. LLdata: the [Lat Lon Alt] points; 'y.-': the
% plot style (the marks are drawn green and red in its line width);
% FigNum=figNum: the figure to plot into ([] for no plot, -1 for fast mode)
fcn_plotRoad_plotHeadTailLL(LLdata, 'y.-', FigNum=figNum);

% Check results: map axes in this figure
assert(~isempty(findall(findall(groot,'Type','figure','Number',figNum),'Type','geoaxes')));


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

%% Test case: Plot data with simple formatting string

figNum = 20001;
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
fcn_plotRoad_plotHeadTailLL(LLdata, figNum, plotFormat);

title(sprintf('Example %.0d: showing use of simple formatting string',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% Test case: Plot data with user-given color vector

figNum = 20002;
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
fcn_plotRoad_plotHeadTailLL(LLdata, figNum, plotFormat);

title(sprintf('Example %.0d: showing use of color vector',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% Test case: Plot data with user-given color vector

figNum = 20003;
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
clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));
fcn_plotRoad_plotHeadTailLL(LLdata, figNum, plotFormat);

title(sprintf('Example %.0d: showing use of format structure',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% Test case: Plotting when input data (LLdata) contains NaNs

figNum = 20004;
titleString = sprintf('Test case: Plotting when input data (LLdata) contains NaNs');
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
    -77.83064856399994,40.86461089600004,0
    nan nan nan];

% NOTE: above data is in BAD column order, so we
% have to manually rearrange it.
LLdata = [data3(:,2), data3(:,1), data3(:,3)];

% Test the function
plotFormat = 'y.-';
h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum));
fcn_plotRoad_plotHeadTailLL(LLdata, figNum, plotFormat);

title(sprintf('Example %.0d: showing use of simple formatting string',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_geoplot));

%% Test case: figNum last (new order) draws the same marks as figNum second (old order)

figNum = 20005;
titleString = sprintf('Test case: figNum last (new order) draws the same marks as figNum second (old order)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

LLdata = [
    40.86426763900005 -77.83108116099999 0
    40.86432365200005 -77.83098509099995 0
    40.86435301300003 -77.83093857199998 0
    40.86439877000004 -77.83087253399998 0
    40.86444684500003 -77.83080882499996 0
    40.86449883100005 -77.83075077399997 0];
plotFormat = 'y.-';

% The call in the new order, as every other PlotRoad function takes it:
fcn_plotRoad_plotHeadTailLL(LLdata, plotFormat, figNum);
title(sprintf('Example %.0d: figNum last',figNum), 'Interpreter','none');

% For automatic testing only: the old order, figNum second, into a second
% figure, must draw the same number of marks
numberNewOrder = numel(findobj(figHandle,'Type','line'));
oldOrderFigNum = 20006;
oldOrderFigHandle = figure(oldOrderFigNum); clf(oldOrderFigHandle);
fcn_plotRoad_plotHeadTailLL(LLdata, oldOrderFigNum, plotFormat);
numberOldOrder = numel(findobj(oldOrderFigHandle,'Type','line'));
close(oldOrderFigHandle);

% Check results: 4 marks (head point, tail point, head line, tail line)
assert(isequal(numberNewOrder, 4), 'new order drew %.0f marks, expected 4', numberNewOrder);
assert(isequal(numberOldOrder, numberNewOrder), 'old order drew %.0f marks, new order %.0f', numberOldOrder, numberNewOrder);

% Make sure plot opened up: this case's figure has map axes in it
assert(~isempty(findobj(figHandle,'Type','geoaxes')));

%% Test case: Only LLdata, or only plotFormat, plots nothing

figNum = 20007;
titleString = sprintf('Test case: Only LLdata, or only plotFormat, plots nothing');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

LLdata = [
    40.86426763900005 -77.83108116099999 0
    40.86432365200005 -77.83098509099995 0
    40.86435301300003 -77.83093857199998 0];

% For automatic testing only: no figure number means no plot, so no new
% figure may open
figuresBefore = numel(findall(groot,'Type','figure'));
fcn_plotRoad_plotHeadTailLL(LLdata);
fcn_plotRoad_plotHeadTailLL(LLdata, 'y.-');
figuresAfter = numel(findall(groot,'Type','figure'));

% Check results
assert(isequal(figuresAfter, figuresBefore), 'a figure opened with no figNum');

%% Test case: FigNum= draws the same marks as both older orders

figNum = 20008;
titleString = sprintf('Test case: FigNum= draws the same marks as both older orders');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

LLdata = [
    40.86426763900005 -77.83108116099999 0
    40.86432365200005 -77.83098509099995 0
    40.86435301300003 -77.83093857199998 0
    40.86439877000004 -77.83087253399998 0
    40.86444684500003 -77.83080882499996 0
    40.86449883100005 -77.83075077399997 0];
plotFormat = 'y.-';

% FigNum= form, figNum-last form and figNum-second form, each into its own
% figure. Figures are found by handle, not gcf (in hidden runs gcf can jump)
fcn_plotRoad_plotHeadTailLL(LLdata, plotFormat, FigNum=figNum);
fcn_plotRoad_plotHeadTailLL(LLdata, plotFormat, figNum+100);
fcn_plotRoad_plotHeadTailLL(LLdata, figNum+200, plotFormat);
linesNew    = findall(findall(groot,'Type','figure','Number',figNum),'Type','line');
linesLast   = findall(findall(groot,'Type','figure','Number',figNum+100),'Type','line');
linesSecond = findall(findall(groot,'Type','figure','Number',figNum+200),'Type','line');

% Check results: the same number of marks, with the same data and colours
assert(~isempty(linesNew));
assert(numel(linesNew)==numel(linesLast) && numel(linesNew)==numel(linesSecond));
for ith_line = 1:numel(linesNew)
    assert(isequal(linesNew(ith_line).LatitudeData, linesLast(ith_line).LatitudeData, linesSecond(ith_line).LatitudeData));
    assert(isequal(linesNew(ith_line).LongitudeData, linesLast(ith_line).LongitudeData, linesSecond(ith_line).LongitudeData));
    assert(isequal(linesNew(ith_line).Color, linesLast(ith_line).Color, linesSecond(ith_line).Color));
end
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20009;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

LLdata = [
    40.86426763900005 -77.83108116099999 0
    40.86432365200005 -77.83098509099995 0
    40.86435301300003 -77.83093857199998 0];

% Both older orders, each with FigNum= as well
callsToTry = {
    {LLdata, 'y-', figNum}    % figNum last
    {LLdata, figNum, 'y-'}    % figNum second
    {LLdata, figNum}          % figNum alone
    };
for ith_call = 1:numel(callsToTry)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value
        fcn_plotRoad_plotHeadTailLL(callsToTry{ith_call}{:}, 'FigNum', figNum);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, 'plotRoad:plotHeadTailLL:figNumTwice'), 'call %.0f: error ID ''%s''', ith_call, errorID);
end

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20010;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

goodLL = [40.864 -77.831 0; 40.865 -77.830 0];

% Each row: the inputs, then the error ID expected
badCases = {
    {goodLL(:,1:2)},                'plotRoad:plotHeadTailLL:badLLdata';     % two columns (three needed)
    {[goodLL goodLL(:,1)]},         'plotRoad:plotHeadTailLL:badLLdata';     % four columns
    {'abc'},                        'plotRoad:plotHeadTailLL:badLLdata';     % not numbers
    {goodLL, {'b-'}},               'plotRoad:plotHeadTailLL:badPlotFormat'; % a cell array
    {goodLL, 'blue-line'},          'plotRoad:plotHeadTailLL:badPlotFormat'; % text longer than 4 characters
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_plotHeadTailLL(badCases{ith_case,1}{:}, 'FigNum', figNum);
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

%% FAST case: empty figNum, nothing is plotted
% Bug A4 (review of 2026-12-08): the function always set flag_do_plots = 1,
% so with no figure number it still called plotLL, which opened a figure.

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

% Fill in data (columns: longitude, latitude, altitude; rearranged below)
data3 = [
    -77.83108116099999,40.86426763900005,0
    -77.83098509099995,40.86432365200005,0
    -77.83093857199998,40.86435301300003,0
    -77.83087253399998,40.86439877000004,0
    -77.83080882499996,40.86444684500003,0];
LLdata = [data3(:,2), data3(:,1), data3(:,3)];

% Test the function: no figure number given (empty)
fcn_plotRoad_plotHeadTailLL(LLdata, []);

% Make sure no figure opened
assert(isempty(findall(groot,'Type','figure')));

%% FAST case: figNum = -1, fastest mode, nothing is plotted
% Bug A3 (review of 2026-12-08): fast mode was tested on the last input
% (plotFormat), not on figNum, so figNum = -1 never turned it on.

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Fill in data (columns: longitude, latitude, altitude; rearranged below)
data3 = [
    -77.83108116099999,40.86426763900005,0
    -77.83098509099995,40.86432365200005,0
    -77.83093857199998,40.86435301300003,0
    -77.83087253399998,40.86439877000004,0
    -77.83080882499996,40.86444684500003,0];
LLdata = [data3(:,2), data3(:,1), data3(:,3)];

% Test the function in fast mode
fcn_plotRoad_plotHeadTailLL(LLdata, -1);

% Make sure no figure opened
assert(isempty(findall(groot,'Type','figure')));

%% FAST case: FigNum=-1, fastest mode, nothing is plotted

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

LLdata = [
    40.86426763900005 -77.83108116099999 0
    40.86432365200005 -77.83098509099995 0
    40.86435301300003 -77.83093857199998 0];

% Test the function in fast mode, with and without a plotFormat
fcn_plotRoad_plotHeadTailLL(LLdata, FigNum=-1);
fcn_plotRoad_plotHeadTailLL(LLdata, 'y-', FigNum=-1);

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
if 1==0

    %% Should throw error because LLdata must have 3 columns

    figNum = 90001;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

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
    h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (-1));
    fcn_plotRoad_plotHeadTailLL(LLdata(:,1:2), figNum, plotFormat);


    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));
end
