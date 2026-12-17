%% script_test_fcn_plotRoad_animateHandlesDataSlide
% This is a script to exercise the function:
% fcn_plotRoad_animateHandlesDataSlide
% This function was written on 2024_08_15 by S. Brennan, sbrennan@psu.edu


% REVISION HISTORY:
% 
% 2024_08_15 by Sean Brennan, sbrennan@psu.edu
% - Wrote the code originally
% 
% 2025_10_31 - Aneesh Batchu
% - Updated the script to the latest format
% 
% 2025_11_06 - Aneesh Batchu
% - Added a test case with NaNs in the input data
%
% 2026_12_09 by S. Brennan, drafted with Claude
% - Second figure 20001 renumbered 20003 (figure numbers unique, X3)
% - Added TEST case 20004: animation stays in the handles' figure (A13)
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added FAST cases 80001 (empty figNum) and 80002 (-1 moves the handles
%   exactly as normal mode does); neither opens a figure (W009, X1)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Each case keeps its figure's handle, and "Make sure plot opened up"
%   % looks for axes (or map axes) in that figure, as the test script v1.2
%   % of the IVSG template does, in place of checking gcf, which in hidden
%   % runs can jump to an earlier figure (template v1.6 move, W012)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The animation pauses wait only when MATLAB's desktop is open, so
%   % someone can watch: pause(0.02*usejava('desktop')). Hidden runs
%   % (matlab -batch, the release check run hidden) skip them (W029)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10003 (the FigNum=
%   % form), TEST cases 20006 (both forms move the handles the same way),
%   % 20007 (both forms at once is an error), 20008 (each bad input gives
%   % its own error ID), 20009 (the after-points go into the handles' own
%   % axes, not the current ones), and FAST case 80003 (FigNum=-1).
%   % (Figure 20005 is the "other figure" of TEST case 20004.)

% TO-DO:
% 
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu
% NOTE: There are no plots in the debug section of the function. 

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


%% DEMO case: Showing animation of simple points in XY 

figNum = 10001; 
titleString = sprintf('DEMO case: Showing animation of simple points in XY');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
time = linspace(0,15,100)';
ydata = sin(time);

% Fill in some plot handles by plotting the first Ncolor points
Ncolors = 4;
colorMapMatrix = colormap('winter');
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
h_plots = zeros(Ncolors,1);

for ith_plot = 1:Ncolors
    dataToPlot = [time(ith_plot,1) ydata(ith_plot,1)];
    h_plots(ith_plot) = fcn_plotRoad_plotXY(dataToPlot, (reducedColorMap(ith_plot,:)), (figNum));
end
title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesDataSlide',figNum), 'Interpreter','none');
subtitle('Showing animation of XY data');

%%%% Do the animation 
handleList = h_plots;
Xdata = time;
Ydata = ydata;
afterPlotColor = [];
for timeIndex = 1:400
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, handleList, Xdata, Ydata, (afterPlotColor), (figNum))
    pause(0.02*usejava('desktop'));
end

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% DEMO case: Do an animation of line segments in XY

figNum = 10002; 
titleString = sprintf('DEMO case: Do an animation of line segments in XY');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
Npoints = 200;
time = linspace(0,15,Npoints)';
ydata = sin(time);

clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;

% Fill in some plot handles by plotting the first Ncolor points
Ncolors = 5;
colorMapMatrix = colormap('turbo');
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
h_plots = zeros(Ncolors,1);
range=4;

for ith_plot = 1:Ncolors
    dataToPlot = [time(ith_plot:ith_plot+range,1) ydata(ith_plot:ith_plot+range,1)];
    plotFormat.Color = reducedColorMap(ith_plot,:);
    h_plots(ith_plot) = fcn_plotRoad_plotXY(dataToPlot, (plotFormat), (figNum));
end
title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesDataSlide',figNum), 'Interpreter','none');
subtitle('Showing animation of XY data');

%%%% Do the animation 
handleList = h_plots;
Xdata = time;
Ydata = ydata;
afterPlotColor = [];
for timeIndex = 1:406
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, handleList, Xdata, Ydata, (afterPlotColor), (figNum))
    pause(0.02*usejava('desktop'));
end

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% DEMO case: Giving fast mode as FigNum=-1

figNum = 10003;
titleString = sprintf('DEMO case: Giving fast mode as FigNum=-1');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
time = linspace(0,15,100)';
ydata = cos(time);

% Fill in 4 plot handles, one point each, to slide the data through
h_plots = zeros(4,1);
for ith_plot = 1:4
    h_plots(ith_plot) = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([1 0 0]*ith_plot/4), (figNum));
end

% Animate. timeIndex: the step of the animation; h_plots: the handles the
% data slides through; time, ydata: the [Kx1] X and Y data; [0.7 0.7 0.7]:
% the color of the points left behind; FigNum=-1: fast mode (no input
% checks), the usual choice inside an animation loop
for timeIndex = 1:100
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, h_plots, time, ydata, [0.7 0.7 0.7], FigNum=-1);
    pause(0.02*usejava('desktop'));
end

% The last handle starts with the newest point
lastHandleX = get(h_plots(end),'XData');
assert(lastHandleX(1)==time(100));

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

%% Test case: Points in XY with trail

figNum = 20001;
titleString = sprintf('Test case: Points in XY with trail');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
Npoints = 200;
time = linspace(0,15,Npoints)';
ydata = sin(time);

clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;

% Fill in some plot handles by plotting the first Ncolor points
Ncolors = 5;
colorMapMatrix = colormap('turbo');
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
h_plots = zeros(Ncolors,1);
range=4;

for ith_plot = 1:Ncolors
    dataToPlot = [time(ith_plot:ith_plot+range,1) ydata(ith_plot:ith_plot+range,1)];
    plotFormat.Color = reducedColorMap(ith_plot,:);
    h_plots(ith_plot) = fcn_plotRoad_plotXY(dataToPlot, (plotFormat), (figNum));
end
title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesDataSlide',figNum), 'Interpreter','none');
subtitle('Showing animation of XY data');


handleList = h_plots;
Xdata = time;
Ydata = ydata;
afterPlotColor = [0.5 0.5 0.5];
for timeIndex = 1:406
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, handleList, Xdata, Ydata, (afterPlotColor), (figNum))
    pause(0.02*usejava('desktop'));
end

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% Test case: geoplot XY with trail

figNum = 20002;
titleString = sprintf('Test case: geoplot XY with trail');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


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


clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;

% Fill in some plot handles by plotting the first Ncolor points
Ncolors = 5;
colorMapMatrix = colormap('turbo');
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
h_geoplots = zeros(Ncolors,1);
range=4;

for ith_plot = 1:Ncolors
    dataToPlot = [LLdata(ith_plot:ith_plot+range,1) LLdata(ith_plot:ith_plot+range,2)];
    plotFormat.Color = reducedColorMap(ith_plot,:);
    h_geoplots(ith_plot) = fcn_plotRoad_plotLL(dataToPlot, (plotFormat), (figNum));
end
title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesDataSlide',figNum), 'Interpreter','none');
subtitle('Showing geoplot animation of XY data');

%%%% animate results
handleList = h_geoplots;
Xdata = LLdata(:,1);
Ydata = LLdata(:,2);
afterPlotColor = [1 1 0]; % Yellow
for timeIndex = 1:40
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, handleList, Xdata, Ydata, (afterPlotColor), (figNum))
    pause(0.02*usejava('desktop'));
end

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));


%% Test case: Plotting when input data contains NaNs

figNum = 20003;
titleString = sprintf('Test case: Plotting when input data contains NaNs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
Npoints = 200;
time = linspace(0,15,Npoints)';
ydata = sin(time);

clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;

% Fill in some plot handles by plotting the first Ncolor points
Ncolors = 5;
colorMapMatrix = colormap('turbo');
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
h_plots = zeros(Ncolors,1);
range=4;

for ith_plot = 1:Ncolors
    dataToPlot = [time(ith_plot:ith_plot+range,1) ydata(ith_plot:ith_plot+range,1)];
    plotFormat.Color = reducedColorMap(ith_plot,:);
    h_plots(ith_plot) = fcn_plotRoad_plotXY(dataToPlot, (plotFormat), (figNum));
end
title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesDataSlide',figNum), 'Interpreter','none');
subtitle('Showing animation of XY data');


handleList = h_plots;
Xdata = [time; NaN];
Ydata = [ydata; NaN];
afterPlotColor = [0.5 0.5 0.5];
for timeIndex = 1:406
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, handleList, Xdata, Ydata, (afterPlotColor), (figNum))
    pause(0.02*usejava('desktop'));
end

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% Test case: animation stays in the handles' own figure
% Bug A13 (review of 2026-12-08): with no figNum the function used gcf, and
% it set the axis limits on the current axes, so with another figure
% current it drew axes into that other figure.

figNum = 20004;
titleString = sprintf('Test case: animation stays in the handles'' own figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
Npoints = 50;
time = linspace(0,15,Npoints)';
ydata = sin(time);

% Plot 3 handles into figure 20004
Ncolors = 3;
h_plots = zeros(Ncolors,1);
for ith_plot = 1:Ncolors
    h_plots(ith_plot) = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
end

% Now make a different, empty figure the current one
otherFigNum = 20005;
otherFigure = figure(otherFigNum); clf(otherFigure);

% Animate, with no figNum given
for timeIndex = 1:5
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, h_plots, time, ydata);
end

% The other figure must be untouched: no axes drawn into it
assert(isempty(findobj(otherFigure,'Type','axes')));
close all;

%% Test case: the FigNum= form and the older 6th-input form move the handles the same way

figNum = 20006;
titleString = sprintf('Test case: the FigNum= form and the 6th-input form move the handles the same way');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

time = linspace(0,15,50)';
ydata = sin(time);

% Two identical sets of 3 handles: one animated with the old form, one
% with the new
h_old = zeros(3,1);
h_new = zeros(3,1);
for ith_plot = 1:3
    h_old(ith_plot) = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
    h_new(ith_plot) = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
end

for timeIndex = 1:10
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, h_old, time, ydata, [], -1);
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, h_new, time, ydata, [], FigNum=-1);
    assert(isequaln(get(h_old,'XData'), get(h_new,'XData')));
    assert(isequaln(get(h_old,'YData'), get(h_new,'YData')));
end
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20007;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

time = linspace(0,15,50)';
ydata = sin(time);
h_plots = zeros(2,1);
for ith_plot = 1:2
    h_plots(ith_plot) = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
end

errorID = '';
try
    fcn_plotRoad_animateHandlesDataSlide(1, h_plots, time, ydata, [], -1, FigNum=-1);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:animateHandlesDataSlide:figNumTwice'));
close all;

%% Test case: each bad input gives its own error ID

figNum = 20008;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

time = linspace(0,15,50)';
ydata = sin(time);
h_plots = zeros(2,1);
for ith_plot = 1:2
    h_plots(ith_plot) = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
end

% Each row: the inputs, then the error ID expected
badCases = {
    {[1 2], h_plots, time, ydata},          'plotRoad:animateHandlesDataSlide:badTimeIndex';  % two numbers
    {NaN, h_plots, time, ydata},            'plotRoad:animateHandlesDataSlide:badTimeIndex';  % NaN
    {1, h_plots', time, ydata},             'plotRoad:animateHandlesDataSlide:badHandleList'; % a row, not a column
    {1, [h_plots; NaN], time, ydata},       'plotRoad:animateHandlesDataSlide:badHandleList'; % a NaN
    {1, {h_plots}, time, ydata},            'plotRoad:animateHandlesDataSlide:badHandleList'; % a cell array
    {1, h_plots, [time time], ydata},       'plotRoad:animateHandlesDataSlide:badXdata';      % two columns
    {1, h_plots, 'abc', ydata},             'plotRoad:animateHandlesDataSlide:badXdata';      % not numbers
    {1, h_plots, time, [ydata ydata]},      'plotRoad:animateHandlesDataSlide:badYdata';      % two columns
    {1, h_plots, time, ydata(1:end-1)},     'plotRoad:animateHandlesDataSlide:badYdata';      % shorter than Xdata
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_animateHandlesDataSlide(badCases{ith_case,1}{:});
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end
close all;

%% Test case: the after-points go into the handles' own axes
% Before function template v1.2, the points left behind (afterPlotColor)
% of XY handles were plotted into the current axes, which could be in
% another figure (MUST 11).

figNum = 20009;
titleString = sprintf('Test case: the after-points go into the handles'' own axes');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

time = linspace(0,15,50)';
ydata = sin(time);
h_plots = zeros(3,1);
for ith_plot = 1:3
    h_plots(ith_plot) = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
end
NlinesBefore = numel(findall(figHandle,'Type','line'));

% Make another figure, with its own axes, the current one
otherFigure = figure(figNum+1); clf(otherFigure);
axes('Parent',otherFigure);

% Animate long enough for points to pass through all 3 handles
for timeIndex = 1:8
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, h_plots, time, ydata, [0.5 0.5 0.5]);
end

% The after-points went into the handles' figure, none into the other one
assert(numel(findall(figHandle,'Type','line')) > NlinesBefore);
assert(isempty(findall(otherFigure,'Type','line')));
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
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');
% This function moves the data of handles that already exist. With no
% figure number (empty or -1) it must still move them, in their own
% figure, and open no other figure.

%% Basic example - empty figNum

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
Npoints = 50;
time = linspace(0,15,Npoints)';
ydata = sin(time);

% Plot 3 handles into figure 80001, one point each
Ncolors = 3;
h_plots = zeros(Ncolors,1);
for ith_plot = 1:Ncolors
    h_plots(ith_plot) = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
end
startXData = get(h_plots,'XData');
Nfigures = numel(findall(groot,'Type','figure'));

% Animate with an empty figNum
for timeIndex = 1:10
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, h_plots, time, ydata, ([0.5 0.5 0.5]), ([]));
end

% No figure opened, and the handles moved
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(all(ishandle(h_plots)));
assert(~isequal(get(h_plots,'XData'), startXData));
close(figNum);

%% Basic example - figNum = -1 moves the handles exactly as normal mode does

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
Npoints = 50;
time = linspace(0,15,Npoints)';
ydata = sin(time);

% Two identical sets of 3 handles in figure 80002: one animated in normal
% mode, one in fast mode
Ncolors = 3;
h_normal = zeros(Ncolors,1);
h_fast = zeros(Ncolors,1);
for ith_plot = 1:Ncolors
    h_normal(ith_plot) = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
    h_fast(ith_plot)   = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
end
Nfigures = numel(findall(groot,'Type','figure'));

for timeIndex = 1:10
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, h_normal, time, ydata, ([0.5 0.5 0.5]), ([]));
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, h_fast,   time, ydata, ([0.5 0.5 0.5]), (-1));
end

% No figure opened, and fast mode gave the same data and colours
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(isequal(get(h_fast,'XData'), get(h_normal,'XData')));
assert(isequal(get(h_fast,'YData'), get(h_normal,'YData')));
assert(isequal(get(h_fast,'Color'), get(h_normal,'Color')));
close(figNum);

%% Basic example - FigNum=-1 moves the handles exactly as normal mode does

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figHandle = figure(figNum); clf(figHandle);

time = linspace(0,15,50)';
ydata = sin(time);
h_normal = zeros(3,1);
h_fast = zeros(3,1);
for ith_plot = 1:3
    h_normal(ith_plot) = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
    h_fast(ith_plot)   = fcn_plotRoad_plotXY([time(ith_plot) ydata(ith_plot)], ([0 0 1]), (figNum));
end
Nfigures = numel(findall(groot,'Type','figure'));

for timeIndex = 1:10
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, h_normal, time, ydata, [0.5 0.5 0.5]);
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, h_fast,   time, ydata, [0.5 0.5 0.5], FigNum=-1);
end

% No figure opened, and fast mode gave the same data
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(isequal(get(h_fast,'XData'), get(h_normal,'XData')));
assert(isequal(get(h_fast,'YData'), get(h_normal,'YData')));
close(figNum);

%% testing speed of function
% Not applicable - only a plotting function

% %% Basic example - EMPTY FIGURE NUMBER 
% 
% figNum = 80001;
% fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
% figure(figNum); close(figNum);
% 
% % Fill in data
% Npoints = 200;
% time = linspace(0,15,Npoints)';
% ydata = sin(time);
% 
% clear plotFormat
% plotFormat.Color = [0 0.7 0];
% plotFormat.Marker = '.';
% plotFormat.MarkerSize = 10;
% plotFormat.LineStyle = '-';
% plotFormat.LineWidth = 3;
% 
% % Fill in some plot handles by plotting the first Ncolor points
% Ncolors = 5;
% colorMapMatrix = colormap('turbo');
% reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
% h_plots = zeros(Ncolors,1);
% range=4;
% 
% for ith_plot = 1:Ncolors
%     dataToPlot = [time(ith_plot:ith_plot+range,1) ydata(ith_plot:ith_plot+range,1)];
%     plotFormat.Color = reducedColorMap(ith_plot,:);
%     h_plots(ith_plot) = fcn_plotRoad_plotXY(dataToPlot, (plotFormat), (figNum));
% end
% title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesDataSlide',figNum), 'Interpreter','none');
% subtitle('Showing animation of XY data');
% 
% 
% handleList = h_plots;
% Xdata = time;
% Ydata = ydata;
% afterPlotColor = [0.5 0.5 0.5];
% for timeIndex = 1:406
%     fcn_plotRoad_animateHandlesDataSlide(timeIndex, handleList, Xdata, Ydata, (afterPlotColor), ([]))
%     pause(0.02*usejava('desktop'));
% end
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));
% 
% %% Basic example - "-1" as FIGURE NUMBER
% 
% figNum = 80002;
% fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% figure(figNum); close(figNum);
% 
% % Fill in data
% Npoints = 200;
% time = linspace(0,15,Npoints)';
% ydata = sin(time);
% 
% clear plotFormat
% plotFormat.Color = [0 0.7 0];
% plotFormat.Marker = '.';
% plotFormat.MarkerSize = 10;
% plotFormat.LineStyle = '-';
% plotFormat.LineWidth = 3;
% 
% % Fill in some plot handles by plotting the first Ncolor points
% Ncolors = 5;
% colorMapMatrix = colormap('turbo');
% reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
% h_plots = zeros(Ncolors,1);
% range=4;
% 
% for ith_plot = 1:Ncolors
%     dataToPlot = [time(ith_plot:ith_plot+range,1) ydata(ith_plot:ith_plot+range,1)];
%     plotFormat.Color = reducedColorMap(ith_plot,:);
%     h_plots(ith_plot) = fcn_plotRoad_plotXY(dataToPlot, (plotFormat), (figNum));
% end
% title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesDataSlide',figNum), 'Interpreter','none');
% subtitle('Showing animation of XY data');
% 
% 
% handleList = h_plots;
% Xdata = time;
% Ydata = ydata;
% afterPlotColor = [0.5 0.5 0.5];
% for timeIndex = 1:406
%     fcn_plotRoad_animateHandlesDataSlide(timeIndex, handleList, Xdata, Ydata, (afterPlotColor), (-1))
%     pause(0.02*usejava('desktop'));
% end
% 
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));
% 
% %% Compare speeds of pre-calculation versus post-calculation versus a fast variant
% 
% figNum = 80003;
% fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
% figure(figNum); close(figNum);
% 
% % Fill in data
% Npoints = 200;
% time = linspace(0,15,Npoints)';
% ydata = sin(time);
% 
% clear plotFormat
% plotFormat.Color = [0 0.7 0];
% plotFormat.Marker = '.';
% plotFormat.MarkerSize = 10;
% plotFormat.LineStyle = '-';
% plotFormat.LineWidth = 3;
% 
% % Fill in some plot handles by plotting the first Ncolor points
% Ncolors = 5;
% colorMapMatrix = colormap('turbo');
% reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
% h_plots = zeros(Ncolors,1);
% range=4;
% 
% for ith_plot = 1:Ncolors
%     dataToPlot = [time(ith_plot:ith_plot+range,1) ydata(ith_plot:ith_plot+range,1)];
%     plotFormat.Color = reducedColorMap(ith_plot,:);
%     h_plots(ith_plot) = fcn_plotRoad_plotXY(dataToPlot, (plotFormat), (figNum));
% end
% title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesDataSlide',figNum), 'Interpreter','none');
% subtitle('Showing animation of XY data');
% 
% 
% handleList = h_plots;
% Xdata = time;
% Ydata = ydata;
% afterPlotColor = [0.5 0.5 0.5];
% 
% Niterations = 100;
% 
% % Do calculation without pre-calculation
% tic;
% for ith_test = 1:Niterations
% 
%     fcn_plotRoad_animateHandlesDataSlide(Niterations, handleList, Xdata, Ydata, (afterPlotColor), ([]))
%     pause(0.02*usejava('desktop'));
% 
% end
% slow_method = toc;
% 
% % Do calculation with pre-calculation, FAST_MODE on
% tic;
% 
% for ith_test = 1:Niterations
% 
%     fcn_plotRoad_animateHandlesDataSlide(Niterations, handleList, Xdata, Ydata, (afterPlotColor), (-1))
%     pause(0.02*usejava('desktop'));
% 
% end
% fast_method = toc;
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));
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

    %% Should throw error because ydata is not a 1 column of numbers

    figNum = 90001;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

    % Fill in data
    Npoints = 200;
    time = linspace(0,15,Npoints)';
    ydata = sin(time);

    clear plotFormat
    plotFormat.Color = [0 0.7 0];
    plotFormat.Marker = '.';
    plotFormat.MarkerSize = 10;
    plotFormat.LineStyle = '-';
    plotFormat.LineWidth = 3;

    % Fill in some plot handles by plotting the first Ncolor points
    Ncolors = 5;
    colorMapMatrix = colormap('turbo');
    reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
    h_plots = zeros(Ncolors,1);
    range=4;

    for ith_plot = 1:Ncolors
        dataToPlot = [time(ith_plot:ith_plot+range,1) ydata(ith_plot:ith_plot+range,1)];
        plotFormat.Color = reducedColorMap(ith_plot,:);
        h_plots(ith_plot) = fcn_plotRoad_plotXY(dataToPlot, (plotFormat), (figNum));
    end
    title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesDataSlide',figNum), 'Interpreter','none');
    subtitle('Showing animation of XY data');


    handleList = h_plots;
    Xdata = time;
    Ydata = ydata;
    afterPlotColor = [0.5 0.5 0.5];
    for timeIndex = 1:406
        fcn_plotRoad_animateHandlesDataSlide(timeIndex, handleList, Xdata, [Ydata, Ydata], (afterPlotColor), ([]))
        pause(0.02*usejava('desktop'));
    end

end

