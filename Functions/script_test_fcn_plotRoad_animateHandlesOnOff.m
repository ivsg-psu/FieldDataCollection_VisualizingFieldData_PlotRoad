%% script_test_fcn_plotRoad_animateHandlesOnOff
% This is a script to exercise the function:
% fcn_plotRoad_animateHandlesOnOff.m
% This function was written on 2024_08_15 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
% 
% 2024_08_15 by Sean Brennan, sbrennan@psu.edu
% - Wrote the code originally
% 
% 2025_10_31 - Aneesh Batchu
% - Updated the script to the latest format
%
% 2026_12_09 by S. Brennan, drafted with Claude
% - Added TEST case 20004: [MxN] line segments with input checks on (A10)
%
% 2026_12_10 by S. Brennan, drafted with Claude
% - The animated GIF (when switched on) is saved into Images/, not into
%   % the current folder
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added FAST cases 80001 (empty figNum) and 80002 (-1 switches the
%   handles exactly as normal mode does); neither opens a figure (W009, X1)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Each case keeps its figure's handle, and "Make sure plot opened up"
%   % looks for axes (or map axes) in that figure, as the test script v1.2
%   % of the IVSG template does, in place of checking gcf, which in hidden
%   % runs can jump to an earlier figure (template v1.6 move, W012)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The animation pauses wait only when MATLAB's desktop is open, so
%   % someone can watch: pause(0.05*usejava('desktop')). Hidden runs
%   % (matlab -batch, the release check run hidden) skip them (W029)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10003 (the FigNum=
%   % form), TEST cases 20005 (both forms switch the same handles), 20006
%   % (both forms at once is an error), 20007 (each bad input gives its
%   % own error ID), and FAST case 80003 (FigNum=-1)

% TO-DO:
%
% 
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu
% NOTES: There are no plots in the debug section of the function. 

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


%% DEMO case: Showing animation of XYI plot (using simple points)

figNum = 10001; 
titleString = sprintf('DEMO case: Showing animation of XYI plot (using simple points)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
time = linspace(0,15,100)';
ydata = sin(time);
intensity_raw = cos(time);
intensity = (intensity_raw - min(intensity_raw))/(max(intensity_raw) - min(intensity_raw)); 

% Test the function
colormapMatrix = colormap('winter');

clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 30;
colorMapStringOrMatrix = colormapMatrix;

% Fill in the plot handles
h_plots = zeros(length(time),1);
for ith_plot = 1:length(time)
    dataToPlot = [time(ith_plot,1) ydata(ith_plot,1) intensity(ith_plot,1)];
    temp = fcn_plotRoad_plotXYI(dataToPlot, (plotFormat), (colorMapStringOrMatrix), (figNum));
    h_plots(ith_plot) = temp(~isnan(temp));
end

% Resize the axis to full extent
axis auto;

% Freeze it in place
temp = axis;
axis(temp);

title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesOnOff',figNum), 'Interpreter','none');
subtitle('Showing animation of XYI plot');

%%%% Do the animation 
skipInterval = [];
for timeIndex = 1:400
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_plots, time, ydata, skipInterval,-1);
    pause(0.05*usejava('desktop'));
end

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% DEMO case: Do an animation of expanding rings

figNum = 10002; 
titleString = sprintf('DEMO case: Do an animation of expanding rings');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

colormapMatrix = colormap('winter');
colormapMatrix = flipud(colormapMatrix);

clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = 'none';
plotFormat.MarkerSize = 10;
colorMapStringOrMatrix = colormapMatrix;
maxColorsAngles = [128 45];
[h_geoplot, AllLatData, AllLonData, ~, ~, ~] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));

title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
subtitle('Showing animation of expanding circles');

%%%% Do the animation 
Nrings = length(AllLatData(:,1));
skipInterval = Nrings/4;

for timeIndex = 1:200
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_geoplot(1:end-1), AllLatData, AllLonData, skipInterval,-1);
    pause(0.02*usejava('desktop'));
end

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% DEMO case: Giving fast mode as FigNum=-1

figNum = 10003;
titleString = sprintf('DEMO case: Giving fast mode as FigNum=-1');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);
axesHandle = axes('Parent',figHandle);
hold(axesHandle,'on');
axis(axesHandle,[0 7 -0.5 1.5]);

% Five short line segments, one per handle, 4 points each
allDataX = (1:5)' + (0:3)/2;
allDataY = repmat([0 1 0 1],5,1);
h_plots = zeros(5,1);
for ith_plot = 1:5
    h_plots(ith_plot) = plot(axesHandle, allDataX(ith_plot,:), allDataY(ith_plot,:), 'b-', 'LineWidth', 3);
end

% Animate. timeIndex: the step of the animation; h_plots: the handles to
% switch on and off; allDataX, allDataY: each handle's data when it is
% "on"; []: one handle on at a time; FigNum=-1: fast mode (no input
% checks), the usual choice inside an animation loop
for timeIndex = 1:10
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_plots, allDataX, allDataY, [], FigNum=-1);
    pause(0.05*usejava('desktop'));
end

% Exactly one handle is "on"
isOn = arrayfun(@(h) ~all(isnan(get(h,'XData'))), h_plots);
assert(sum(isOn)==1);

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

%% Test case: Showing animation of XYI plot using line segments

figNum = 20001;
titleString = sprintf('Test case: Showing animation of XYI plot using line segments');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
time = linspace(0,10,100)';
ydata = sin(time);
intensity_raw = cos(time);
intensity = (intensity_raw - min(intensity_raw))/(max(intensity_raw) - min(intensity_raw)); 

% Test the function
colormapMatrix = colormap('winter');

clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
colorMapStringOrMatrix = colormapMatrix;

% Fill in the plot handles
interval = 10;
h_plots = zeros(length(time)-interval,1);
allDataX = zeros(length(time)-interval,interval+1);
allDataY = zeros(length(time)-interval,interval+1);
for ith_plot = 1:length(time)-interval
    range = (ith_plot:ith_plot+interval);
    dataToPlot = [time(range,1) ydata(range,1) intensity(ith_plot,1)*ones(interval+1,1)];    
    temp = fcn_plotRoad_plotXYI(dataToPlot, (plotFormat), (colorMapStringOrMatrix), (figNum));
    h_plots(ith_plot) = temp(~isnan(temp));

    allDataX(ith_plot,:) = time(range,1)';
    allDataY(ith_plot,:) = ydata(range,1)';
end

% Resize the axis to full extent
axis auto;

% Freeze it in place
temp = axis;
axis(temp);

title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesOnOff',figNum), 'Interpreter','none');
subtitle('Showing animation of XYI plot');

%%%% Do the animation 
skipInterval = [];
for timeIndex = 1:500
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_plots, allDataX, allDataY, skipInterval,-1);
    pause(0.02*usejava('desktop'));
end

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));


%% Test case: Do an animation of expanding rings with different skip interval

figNum = 20002;
titleString = sprintf('Test case: Do an animation of expanding rings with different skip interval');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

colormapMatrix = colormap('winter');
colormapMatrix = flipud(colormapMatrix);

clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = 'none';
plotFormat.MarkerSize = 10;
colorMapStringOrMatrix = colormapMatrix;
maxColorsAngles = [128 45];
[h_geoplot, AllLatData, AllLonData, ~, ~, ~] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));
title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
subtitle('Showing animation of expanding circles');

%%%% Do the animation 
Nrings = length(AllLatData(:,1));
skipInterval = 40;
% GIFs go into the repo's Images folder (the tests run from the repo root)
filename = fullfile(cd,'Images','fcn_plotRoad_animateHandlesOnOff.gif');
flagFirstTime = 1;
for timeIndex = 1:200

    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_geoplot(1:end-1), AllLatData, AllLonData, skipInterval,-1);

    % Create an animated gif?
    if 1==0
        frame = getframe(gcf);
        current_image = frame2im(frame);
        [A,map] = rgb2ind(current_image,256);
        if flagFirstTime == 1
            imwrite(A,map,filename,"gif","LoopCount",Inf,"DelayTime",0.02);
            flagFirstTime = 0;
        else
            imwrite(A,map,filename,"gif","WriteMode","append","DelayTime",0.02);
        end
    end

    pause(0.02*usejava('desktop'));
end

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));


%% Test case: Animate a "radar" view with one "beam"

figNum = 20003;
titleString = sprintf('Test case: Animate a "radar" view with one "beam"');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

colormapMatrix = colormap('winter');
colormapMatrix = flipud(colormapMatrix);

clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = 'none';
plotFormat.MarkerSize = 10;
colorMapStringOrMatrix = colormapMatrix;
maxColorsAngles = [1 45];  % Ncolors Nangles
[~, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (-1));

%%%%%% Plot by angles
% NOTE: when plotting by angles, we only need the first and last point, as
% radial projections are just lines
Nangles = length(AllLatData(1,:));
Ncolors = length(ringColors(:,1));

AllLatDataReduced = [LLcenter(1,1)*ones(1,Nangles); AllLatData(end,:)]';
AllLonDataReduced = [LLcenter(1,2)*ones(1,Nangles); AllLonData(end,:)]';

figure(figNum);
clf;

% Initialize the plot
fcn_plotRoad_plotLL((LLcenter(1,1:2)), (plotFormat), (figNum));
set(gca,'MapCenter',LLcenter(1,1:2));

% Create a list of handles filled with empty data
h_radar = zeros(Nangles,1);
for ith_angle = 1:Nangles

    tempPlotFormat = plotFormat;
    tempPlotFormat.Marker = '.';

    % Do the plotting
    h_radar(ith_angle,1)  = fcn_plotRoad_plotLL([nan nan], (tempPlotFormat), (figNum));
end

%%%%% Peform the animation

%%%% Do the animation 
skipInterval = [];
allNan = nan*AllLatData(1,:);

for timeIndex = 1:100
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_radar, AllLatDataReduced, AllLonDataReduced, skipInterval,-1);
    pause(0.02*usejava('desktop'));
end

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% Test case: line segments [MxN] with input checks on
% Bug A10 (review of 2026-12-08): the header says Xdata and Ydata are
% [MxN] (one row per handle), but the input check demanded one column, so
% line-segment data failed whenever the checks were on (every other test
% here passes -1, which skips the checks).

figNum = 20004;
titleString = sprintf('Test case: line segments [MxN] with input checks on');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Three short line segments, one per handle, 4 points each
allDataX = [1 2 3 4; 2 3 4 5; 3 4 5 6];
allDataY = [0 1 0 1; 1 0 1 0; 0 1 0 1];
h_plots = zeros(3,1);
for ith_plot = 1:3
    h_plots(ith_plot) = fcn_plotRoad_plotXY([allDataX(ith_plot,:)' allDataY(ith_plot,:)'], ('b-'), (figNum));
end

% Animate with the checks on (no -1)
skipInterval = [];
for timeIndex = 1:6
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_plots, allDataX, allDataY, skipInterval);
end

% Exactly one handle is "on", and it shows its whole segment
isOn = arrayfun(@(h) ~all(isnan(get(h,'XData'))), h_plots);
assert(sum(isOn)==1);
onHandle = find(isOn);
assert(isequal(get(h_plots(onHandle),'XData'), allDataX(onHandle,:)));
close all;

%% Test case: the FigNum= form and the older 6th-input form switch the same handles

figNum = 20005;
titleString = sprintf('Test case: the FigNum= form and the 6th-input form switch the same handles');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);
axesHandle = axes('Parent',figHandle);
hold(axesHandle,'on');

% Two identical sets of 3 line segments: one animated with the old form,
% one with the new
allDataX = [1 2 3 4; 2 3 4 5; 3 4 5 6];
allDataY = [0 1 0 1; 1 0 1 0; 0 1 0 1];
h_old = zeros(3,1);
h_new = zeros(3,1);
for ith_plot = 1:3
    h_old(ith_plot) = plot(axesHandle, allDataX(ith_plot,:), allDataY(ith_plot,:));
    h_new(ith_plot) = plot(axesHandle, allDataX(ith_plot,:), allDataY(ith_plot,:));
end

for timeIndex = 1:5
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_old, allDataX, allDataY, 2, -1);
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_new, allDataX, allDataY, 2, FigNum=-1);
    assert(isequaln(get(h_old,'XData'), get(h_new,'XData')));
    assert(isequaln(get(h_old,'YData'), get(h_new,'YData')));
end
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20006;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);
axesHandle = axes('Parent',figHandle);
hold(axesHandle,'on');

allDataX = [1 2; 2 3];
allDataY = [0 1; 1 0];
h_plots = zeros(2,1);
for ith_plot = 1:2
    h_plots(ith_plot) = plot(axesHandle, allDataX(ith_plot,:), allDataY(ith_plot,:));
end

errorID = '';
try
    fcn_plotRoad_animateHandlesOnOff(1, h_plots, allDataX, allDataY, [], -1, FigNum=-1);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:animateHandlesOnOff:figNumTwice'));
close all;

%% Test case: each bad input gives its own error ID

figNum = 20007;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);
axesHandle = axes('Parent',figHandle);
hold(axesHandle,'on');

allDataX = [1 2; 2 3];
allDataY = [0 1; 1 0];
h_plots = zeros(2,1);
for ith_plot = 1:2
    h_plots(ith_plot) = plot(axesHandle, allDataX(ith_plot,:), allDataY(ith_plot,:));
end

% Each row: the inputs, then the error ID expected
badCases = {
    {[1 2], h_plots, allDataX, allDataY},           'plotRoad:animateHandlesOnOff:badTimeIndex';  % two numbers
    {NaN, h_plots, allDataX, allDataY},             'plotRoad:animateHandlesOnOff:badTimeIndex';  % NaN
    {'a', h_plots, allDataX, allDataY},             'plotRoad:animateHandlesOnOff:badTimeIndex';  % not a number
    {1, h_plots', allDataX, allDataY},              'plotRoad:animateHandlesOnOff:badHandleList'; % a row, not a column
    {1, [NaN; NaN], allDataX, allDataY},            'plotRoad:animateHandlesOnOff:badHandleList'; % no handle at all
    {1, {h_plots}, allDataX, allDataY},             'plotRoad:animateHandlesOnOff:badHandleList'; % a cell array
    {1, h_plots, allDataX, allDataY(:,1)},          'plotRoad:animateHandlesOnOff:badXYdata';     % sizes differ
    {1, h_plots, allDataX(1,:), allDataY(1,:)},     'plotRoad:animateHandlesOnOff:badXYdata';     % one row for two handles
    {1, h_plots, 'ab', allDataY},                   'plotRoad:animateHandlesOnOff:badXYdata';     % not numbers
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_animateHandlesOnOff(badCases{ith_case,1}{:});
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
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');
% This function switches handles that already exist on and off. With an
% empty figure number or -1 it must still switch them, and open no figure.

%% Basic example - empty figNum

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figHandle = figure(figNum); clf(figHandle);

% Three short line segments, one per handle, 4 points each
allDataX = [1 2 3 4; 2 3 4 5; 3 4 5 6];
allDataY = [0 1 0 1; 1 0 1 0; 0 1 0 1];
h_plots = zeros(3,1);
for ith_plot = 1:3
    h_plots(ith_plot) = fcn_plotRoad_plotXY([allDataX(ith_plot,:)' allDataY(ith_plot,:)'], ('b-'), (figNum));
end
Nfigures = numel(findall(groot,'Type','figure'));

for timeIndex = 1:6
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_plots, allDataX, allDataY, ([]), ([]));
end

% No figure opened, and exactly one handle is "on"
assert(numel(findall(groot,'Type','figure'))==Nfigures);
isOn = arrayfun(@(h) ~all(isnan(get(h,'XData'))), h_plots);
assert(sum(isOn)==1);
close(figNum);

%% Basic example - figNum = -1 switches the handles exactly as normal mode does

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figHandle = figure(figNum); clf(figHandle);

% Two identical sets of 3 line segments: one animated in normal mode, one
% in fast mode
allDataX = [1 2 3 4; 2 3 4 5; 3 4 5 6];
allDataY = [0 1 0 1; 1 0 1 0; 0 1 0 1];
h_normal = zeros(3,1);
h_fast = zeros(3,1);
for ith_plot = 1:3
    h_normal(ith_plot) = fcn_plotRoad_plotXY([allDataX(ith_plot,:)' allDataY(ith_plot,:)'], ('b-'), (figNum));
    h_fast(ith_plot)   = fcn_plotRoad_plotXY([allDataX(ith_plot,:)' allDataY(ith_plot,:)'], ('b-'), (figNum));
end
Nfigures = numel(findall(groot,'Type','figure'));

for timeIndex = 1:5
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_normal, allDataX, allDataY, ([]), ([]));
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_fast,   allDataX, allDataY, ([]), (-1));
end

% No figure opened, and fast mode left the same handles on
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(isequaln(get(h_fast,'XData'), get(h_normal,'XData')));
assert(isequaln(get(h_fast,'YData'), get(h_normal,'YData')));
close(figNum);

%% Basic example - FigNum=-1 switches the handles exactly as normal mode does

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figHandle = figure(figNum); clf(figHandle);
axesHandle = axes('Parent',figHandle);
hold(axesHandle,'on');

allDataX = [1 2 3 4; 2 3 4 5; 3 4 5 6];
allDataY = [0 1 0 1; 1 0 1 0; 0 1 0 1];
h_normal = zeros(3,1);
h_fast = zeros(3,1);
for ith_plot = 1:3
    h_normal(ith_plot) = plot(axesHandle, allDataX(ith_plot,:), allDataY(ith_plot,:));
    h_fast(ith_plot)   = plot(axesHandle, allDataX(ith_plot,:), allDataY(ith_plot,:));
end
Nfigures = numel(findall(groot,'Type','figure'));

for timeIndex = 1:5
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_normal, allDataX, allDataY);
    fcn_plotRoad_animateHandlesOnOff(timeIndex, h_fast,   allDataX, allDataY, [], FigNum=-1);
end

% No figure opened, and fast mode left the same handles on
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(isequaln(get(h_fast,'XData'), get(h_normal,'XData')));
assert(isequaln(get(h_fast,'YData'), get(h_normal,'YData')));
close(figNum);

% %% Basic example - EMPTY FIGURE NUMBER 
% 
% figNum = 80001;
% fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
% figure(figNum); close(figNum);
% 
% 
% % Fill in data
% time = linspace(0,15,100)';
% ydata = sin(time);
% intensity_raw = cos(time);
% intensity = (intensity_raw - min(intensity_raw))/(max(intensity_raw) - min(intensity_raw)); 
% 
% % Test the function
% colormapMatrix = colormap('winter');
% 
% clear plotFormat
% plotFormat.LineStyle = '-';
% plotFormat.LineWidth = 3;
% plotFormat.Marker = '.';
% plotFormat.MarkerSize = 30;
% colorMapStringOrMatrix = colormapMatrix;
% 
% % Fill in the plot handles
% h_plots = zeros(length(time),1);
% for ith_plot = 1:length(time)
%     dataToPlot = [time(ith_plot,1) ydata(ith_plot,1) intensity(ith_plot,1)];
%     temp = fcn_plotRoad_plotXYI(dataToPlot, (plotFormat), (colorMapStringOrMatrix), (figNum));
%     h_plots(ith_plot) = temp(~isnan(temp));
% end
% 
% % Resize the axis to full extent
% axis auto;
% 
% % Freeze it in place
% temp = axis;
% axis(temp);
% 
% title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesOnOff',figNum), 'Interpreter','none');
% subtitle('Showing animation of XYI plot');
% 
% %%%% Do the animation
% skipInterval = [];
% for timeIndex = 1:200
%     fcn_plotRoad_animateHandlesOnOff(timeIndex, h_plots, time, ydata, skipInterval,([]));
%     pause(0.05*usejava('desktop'));
% end
% 
% 
% % Make sure plot opened up
% assert(isequal(get(gcf,'Number'),figNum));
% 
% 
% %% Basic example - "-1" as FIGURE NUMBER
% 
% figNum = 80002;
% fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% figure(figNum); close(figNum);
% 
% % Fill in data
% time = linspace(0,15,100)';
% ydata = sin(time);
% intensity_raw = cos(time);
% intensity = (intensity_raw - min(intensity_raw))/(max(intensity_raw) - min(intensity_raw)); 
% 
% % Test the function
% colormapMatrix = colormap('winter');
% 
% clear plotFormat
% plotFormat.LineStyle = '-';
% plotFormat.LineWidth = 3;
% plotFormat.Marker = '.';
% plotFormat.MarkerSize = 30;
% colorMapStringOrMatrix = colormapMatrix;
% 
% % Fill in the plot handles
% h_plots = zeros(length(time),1);
% for ith_plot = 1:length(time)
%     dataToPlot = [time(ith_plot,1) ydata(ith_plot,1) intensity(ith_plot,1)];
%     temp = fcn_plotRoad_plotXYI(dataToPlot, (plotFormat), (colorMapStringOrMatrix), (figNum));
%     h_plots(ith_plot) = temp(~isnan(temp));
% end
% 
% % Resize the axis to full extent
% axis auto;
% 
% % Freeze it in place
% temp = axis;
% axis(temp);
% 
% title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesOnOff',figNum), 'Interpreter','none');
% subtitle('Showing animation of XYI plot');
% 
% %%%% Do the animation 
% skipInterval = [];
% for timeIndex = 1:200
%  fcn_plotRoad_animateHandlesOnOff(timeIndex, h_plots, time, ydata, skipInterval,(-1));
%     pause(0.05*usejava('desktop'));
% end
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
% time = linspace(0,15,100)';
% ydata = sin(time);
% intensity_raw = cos(time);
% intensity = (intensity_raw - min(intensity_raw))/(max(intensity_raw) - min(intensity_raw)); 
% 
% % Test the function
% colormapMatrix = colormap('winter');
% 
% clear plotFormat
% plotFormat.LineStyle = '-';
% plotFormat.LineWidth = 3;
% plotFormat.Marker = '.';
% plotFormat.MarkerSize = 30;
% colorMapStringOrMatrix = colormapMatrix;
% 
% % Fill in the plot handles
% h_plots = zeros(length(time),1);
% for ith_plot = 1:length(time)
%     dataToPlot = [time(ith_plot,1) ydata(ith_plot,1) intensity(ith_plot,1)];
%     temp = fcn_plotRoad_plotXYI(dataToPlot, (plotFormat), (colorMapStringOrMatrix), (figNum));
%     h_plots(ith_plot) = temp(~isnan(temp));
% end
% 
% % Resize the axis to full extent
% axis auto;
% 
% % Freeze it in place
% temp = axis;
% axis(temp);
% 
% title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesOnOff',figNum), 'Interpreter','none');
% subtitle('Showing animation of XYI plot');
% 
% %%%% Do the animation 
% skipInterval = [];
% 
% Niterations = 100;
% 
% % Do calculation without pre-calculation
% tic;
% for ith_test = 1:Niterations
% 
%     fcn_plotRoad_animateHandlesOnOff(Niterations, h_plots, time, ydata, skipInterval,([]));
%     pause(0.05*usejava('desktop'));
% end
% slow_method = toc;
% 
% % Do calculation with pre-calculation, FAST_MODE on
% tic;
% 
% for ith_test = 1:Niterations
% 
%     fcn_plotRoad_animateHandlesOnOff(Niterations, h_plots, time, ydata, skipInterval,(-1));
%     pause(0.05*usejava('desktop'));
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
% 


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
    time = linspace(0,15,100)';
    ydata = sin(time);
    intensity_raw = cos(time);
    intensity = (intensity_raw - min(intensity_raw))/(max(intensity_raw) - min(intensity_raw));

    % Test the function
    colormapMatrix = colormap('winter');

    clear plotFormat
    plotFormat.LineStyle = '-';
    plotFormat.LineWidth = 3;
    plotFormat.Marker = '.';
    plotFormat.MarkerSize = 30;
    colorMapStringOrMatrix = colormapMatrix;

    % Fill in the plot handles
    h_plots = zeros(length(time),1);
    for ith_plot = 1:length(time)
        dataToPlot = [time(ith_plot,1) ydata(ith_plot,1) intensity(ith_plot,1)];
        temp = fcn_plotRoad_plotXYI(dataToPlot, (plotFormat), (colorMapStringOrMatrix), (figNum));
        h_plots(ith_plot) = temp(~isnan(temp));
    end

    % Resize the axis to full extent
    axis auto;

    % Freeze it in place
    temp = axis;
    axis(temp);

    title(sprintf('Example %.0d: fcn_plotRoad_animateHandlesOnOff',figNum), 'Interpreter','none');
    subtitle('Showing animation of XYI plot');

    %%%% Do the animation
    skipInterval = [];
    for timeIndex = 1:200
        fcn_plotRoad_animateHandlesOnOff(timeIndex, h_plots, time, [ydata,ydata], skipInterval,([]));
        pause(0.05*usejava('desktop'));
    end


end





%% Example 9 - Animate a "radar" view with default output

% figNum = 9;
% figure(figNum);
% clf;
% 
% % Fill in data
% LLcenter = [40.43073, -79.87261, 0];
% radius = 1000; 
% 
% % Test the function
% colormapMatrix = colormap('winter');
% colormapMatrix = flipud(colormapMatrix);
% 
% clear plotFormat
% plotFormat.LineStyle = '-';
% plotFormat.LineWidth = 3;
% plotFormat.Marker = 'none';
% plotFormat.MarkerSize = 10;
% colorMapStringOrMatrix = colormapMatrix;
% maxColorsAngles = 128;
% [h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));
% title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
% subtitle('Showing radar animation');
% 
% %%%%% Do animation
% % Method: clear the handles' data, then turn only some of them one in a
% % sequence that is given by timeIndex
% Nfade = 2; 
% 
% for timeIndex = 1:100
%     tempLatData = nan(Nrings,Nangles);
%     tempLonData = nan(Nrings,Nangles);
% 
%     % Fill in fade rings    
%     for ith_fade = 1:Nfade
%         change_index = mod(timeIndex+ith_fade,Nangles-1)+1; % This forces this_index to go from 1 to Nangles-1, repeatedly (note: last angle is a repeat of first)
%         tempLatData(:,change_index) = AllLatData(:,change_index);
%         tempLonData(:,change_index) = AllLonData(:,change_index);
%     end
% 
%     % Update all the plot handles
%     for ith_handle = 1:Nrings-1
%         set(h_geoplot(ith_handle),'LatitudeData',tempLatData(ith_handle,:),'LongitudeData', tempLonData(ith_handle,:));
%     end
% 
% 
% 
%     pause(0.02*usejava('desktop'));
% end

