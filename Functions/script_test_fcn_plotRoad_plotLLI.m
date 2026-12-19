%% script_test_fcn_plotRoad_plotLLI
% This is a script to exercise the function: fcn_plotRoad_plotLLI
% This function was written on 2023_08_12 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
% 
% 2023_08_12 by Sean Brennan, sbrennan@psu.edu
% - First write of the code
% 
% 2025_11_01 - Aneesh Batchu
% - Updated the script to the latest format
% 
% 2025_11_06 - Aneesh Batchu
% - Added a test case with NaNs in the input data
%
% 2026_12_09 - S. Brennan, drafted with Claude
% - Added TEST case 20005 (defaults into a figure with a plot, A21) and
%   20006 (no figure opens when nothing is plotted, A19, A20)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10004 (the FigNum=
%   % form), TEST cases 20007 (both forms give the same plot, in figures
%   % 20007 and 20008), 20009 (both forms at once is an error), 20010
%   % (each bad input gives its own error ID), and FAST case 80004
%   % (FigNum=-1)
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The new Axes= option (W021, Q062 B): TEST case 20011 (plots into the
%   % map axes given and no other; FigNum with Axes; the error IDs badAxes
%   % and axesNotInFigure)
% - The new IntensityRange= and IntensityLabel= options (W021, piece
%   % P4): DEMO case 10005 (speeds on a fixed scale with a colorbar) and
%   % TEST case 20012 (colors in the data's units, end colors outside the
%   % range, the colorbar's scale, the error IDs)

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

%% DEMO case: Plotting with all defaults

figNum = 10001; 
titleString = sprintf('DEMO case: Plotting with all defaults');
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
time = linspace(0,10,length(data3(:,1)))';
LLIdata = [data3(:,2), data3(:,1), time];


% Test the function
plotFormat = [];
colorMap = [];
[h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), (figNum));
title(sprintf('Example %.0d: showing basic plotting',figNum), 'Interpreter','none');

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_plot(:))));

% Check that the number of indicies matches the amount of data in the plot
for ith_handle = 1:length(h_plot)
    dataPlotted = get(h_plot(ith_handle),'LatitudeData');    
    NumInPlot = length(dataPlotted);
    assert(isequal(NumInPlot,length(indiciesInEachPlot{ith_handle})));
end

%% DEMO case: Specifying the color as a string

figNum = 10002; 
titleString = sprintf('DEMO case: Specifying the color as a string');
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
time = linspace(0,10,length(data3(:,1)))';
LLIdata = [data3(:,2), data3(:,1), time];

% Test the function
plotFormat = 'r';
colorMap = [];
[h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), (figNum));
title(sprintf('Example %.0d: showing user-defined color to produce colormap',figNum), 'Interpreter','none');

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_plot(:))));

% Check that the number of indicies matches the amount of data in the plot
for ith_handle = 1:length(h_plot)
    dataPlotted = get(h_plot(ith_handle),'LatitudeData');    
    NumInPlot = length(dataPlotted);
    assert(isequal(NumInPlot,length(indiciesInEachPlot{ith_handle})));
end


%% DEMO case: specifying the colorMap

figNum = 10003; 
titleString = sprintf('DEMO case: specifying the colorMap');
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
time = linspace(0,10,length(data3(:,1)))';
LLIdata = [data3(:,2), data3(:,1), time];

% Test the function
plotFormat = [];
colorMap = 'hot';
[h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), (figNum));
title(sprintf('Example %.0d: showing user-defined color map',figNum), 'Interpreter','none');

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
good_indicies = ~isnan(h_plot);
assert(all(ishandle(h_plot(good_indicies,1))));

% Check that the number of indicies matches the amount of data in the plot
for ith_handle = 1:length(h_plot)
    if ~isnan(h_plot(ith_handle))
        dataPlotted = get(h_plot(ith_handle),'LatitudeData');
        NumInPlot = length(dataPlotted);
        assert(isequal(NumInPlot,length(indiciesInEachPlot{ith_handle})));
    end
end

%% DEMO case: Giving the figure number as FigNum=

figNum = 10004;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% [Latitude Longitude Intensity] points
LLIdata = [40.8643 -77.8311 0; 40.8644 -77.8309 0.5; 40.8645 -77.8307 1];

% Test the function. LLIdata: the points with an intensity in the 3rd
% column; []: the default plot style; 'turbo': the colormap; FigNum=figNum:
% the figure to plot into ([] for no plot, -1 for fast mode)
[h_plot, indiciesInEachPlot] = fcn_plotRoad_plotLLI(LLIdata, [], 'turbo', FigNum=figNum);

% Check results: lines, in this figure
good_indicies = ~isnan(h_plot);
assert(all(ishandle(h_plot(good_indicies))));
assert(isequal(ancestor(h_plot(find(good_indicies,1)),'figure'), findall(groot,'Type','figure','Number',figNum)));

%% DEMO case: speeds colored red (slow) to green (fast) on a fixed 0 to 40 mph scale, with a colorbar

figNum = 10005;
titleString = sprintf('DEMO case: speeds colored on a fixed 0 to 40 mph scale, with a colorbar');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% A short drive: [Latitude Longitude Speed in mph], speeding up from 5 to 30
LLIdata = [40.8643+(0:19)'*2E-5, -77.8311+(0:19)'*2E-5, linspace(5,30,20)'];

% LLIdata: the points with the speed in the 3rd column; '.': dots;
% fcn_plotRoad_colorRamp("redYellowGreen", NColors=16): 16 colors, red to
% green; FigNum=figNum: the figure; IntensityRange=[0 40]: the speeds of
% the first and last color, so other plots can share this scale;
% IntensityLabel: adds a colorbar with this label
fcn_plotRoad_plotLLI(LLIdata, '.', fcn_plotRoad_colorRamp("redYellowGreen", NColors=16), FigNum=figNum, ...
    IntensityRange=[0 40], IntensityLabel='Speed (mph)');

% Check results: a colorbar from 0 to 40 mph, with its label
colorBar = findall(findall(groot,'Type','figure','Number',figNum),'Type','colorbar');
assert(isscalar(colorBar));
assert(isequal(colorBar.Limits, [0 40]));
assert(strcmp(colorBar.Label.String, 'Speed (mph)'));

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

%% Test case: Specifying the linestyle

% Plot data onto an empty figure. This will force the code to check to see
% if the figure has data inside it, and if not, it will prepare the figure
% the same way as a new figure.

figNum = 20001;
titleString = sprintf('Test case: Specifying the linestyle');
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
time = linspace(0,10,length(data3(:,1)))';
LLIdata = [data3(:,2), data3(:,1), time];

% Test the function
plotFormat = '-';
colorMap = 'hot';
[h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), (figNum));
title(sprintf('Example %.0d: showing use of a linestyle',figNum), 'Interpreter','none');

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
good_indicies = find(~isnan(h_plot));
assert(all(ishandle(h_plot(good_indicies,1)))); %#ok<FNDSB>

% Check that the number of indicies matches the amount of data in the plot
for ith_handle = 1:length(h_plot)
    if ~isnan(h_plot(ith_handle))
        dataPlotted = get(h_plot(ith_handle),'LatitudeData');
        NumInPlot = length(dataPlotted);
        assert(isequal(NumInPlot,length(indiciesInEachPlot{ith_handle})));
    end
end

%% Test case: changing marker size, same color

figNum = 20002;
titleString = sprintf('Test case: changing marker size, same color');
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
time = linspace(0,10,length(data3(:,1)))';
LLIdata = [data3(:,2), data3(:,1), time];

% Test the function
clear plotFormat
plotFormat.LineStyle = 'none';
plotFormat.LineWidth = 3;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 5;
% colorMapString = 'turbo';

% Reduce the colormap
Ncolors = 40;
% colorMapMatrix = colormap(colorMapString);
% reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
reducedColorMap = repmat([0 0 0.5],Ncolors,1);


% Specify the sizes (must be same size as reducedColorMap)
markerSizeMatrix = 2*(1:Ncolors)';
plotFormat.MarkerSize = markerSizeMatrix;

[h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (reducedColorMap), (figNum));
set(gca,'MapCenter', [40.864567288895223 -77.830697913696483], 'ZoomLevel',19.5);
title(sprintf('Example %.0d: showing use of a complex plotFormat',figNum), 'Interpreter','none');

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
good_indicies = find(~isnan(h_plot));
assert(all(ishandle(h_plot(good_indicies,1)))); %#ok<FNDSB>

% Check that the number of indicies matches the amount of data in the plot
for ith_handle = 1:length(h_plot)
    if ~isnan(h_plot(ith_handle))
        dataPlotted = get(h_plot(ith_handle),'LatitudeData');
        NumInPlot = length(dataPlotted);
        assert(isequal(NumInPlot,length(indiciesInEachPlot{ith_handle})));
    end
end

%% Test case: specifying the full plotFormat, including reduced color map and changing marker size 

figNum = 20003;
titleString = sprintf('Test case: specifying the full plotFormat, including reduced color map and changing marker size ');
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
time = linspace(0,10,length(data3(:,1)))';
LLIdata = [data3(:,2), data3(:,1), time];

% Test the function
clear plotFormat
plotFormat.LineStyle = 'none';
plotFormat.LineWidth = 3;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 5;
colorMapString = 'turbo';

% Reduce the colormap
Ncolors = 40;
colorMapMatrix = colormap(colorMapString);
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);

% Specify the sizes (must be same size as reducedColorMap)
markerSizeMatrix = 2*(1:Ncolors)';
plotFormat.MarkerSize = markerSizeMatrix;

[h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (reducedColorMap), (figNum));
set(gca,'MapCenter', [40.864567288895223 -77.830697913696483], 'ZoomLevel',19.5);
title(sprintf('Example %.0d: showing use of a complex plotFormat',figNum), 'Interpreter','none');

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
good_indicies = find(~isnan(h_plot));
assert(all(ishandle(h_plot(good_indicies,1))));

% Check that the number of indicies matches the amount of data in the plot
for ith_handle = 1:length(h_plot)
    if ~isnan(h_plot(ith_handle))
        dataPlotted = get(h_plot(ith_handle),'LatitudeData');
        NumInPlot = length(dataPlotted);
        assert(isequal(NumInPlot,length(indiciesInEachPlot{ith_handle})));
    end
end

%% Test case: Plotting when input data (LLIdata) contains NaNs

figNum = 20004; 
titleString = sprintf('DEMO case:Plotting when input data (LLIdata) contains NaNs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% NaN matrix
NaN_matrix = nan(5,3); 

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
time = linspace(0,10,length(data3(:,1)))';
LLIdata_noNaNs = [data3(:,2), data3(:,1), time];

LLIdata = [LLIdata_noNaNs; NaN_matrix]; 


% Test the function
plotFormat = [];
colorMap = [];
[h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), (figNum));
title(sprintf('Example %.0d: showing basic plotting',figNum), 'Interpreter','none');

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_plot(:))));

% Check that the number of indicies matches the amount of data in the plot
for ith_handle = 1:length(h_plot)
    dataPlotted = get(h_plot(ith_handle),'LatitudeData');    
    NumInPlot = length(dataPlotted);
    assert(isequal(NumInPlot,length(indiciesInEachPlot{ith_handle})));
end

%% Test case: defaults into a figure that already has a plot
% Bug A21 (found 2026-12-09): with no plotFormat, plotting into a figure
% that already held a plot stopped with "Unrecognized function or variable
% 'flag_make_new_plot'".

figNum = 20005;
titleString = sprintf('Test case: defaults into a figure that already has a plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

LLIdata = [40.8643 -77.8311 0; 40.8644 -77.8309 0.5; 40.8645 -77.8307 1];

% Plot once into the empty figure, then again into the same figure
fcn_plotRoad_plotLLI(LLIdata, ([]), ([]), (figNum));
h_plot = fcn_plotRoad_plotLLI(LLIdata, ([]), ([]), (figNum));

% The second plot was made, in the same map axes as the first
assert(all(ishandle(h_plot(~isnan(h_plot)))));
assert(1==length(findobj(figNum,'Type','geoaxes')));
close all;

%% Test case: no figure opens when nothing is plotted
% Bugs A19, A20 in this function (found 2026-12-09): the default color was
% read with gcf/gca, and a colorMap name was looked up with colormap(name);
% both open a figure even when no figNum is given.

figNum = 20006;
titleString = sprintf('Test case: no figure opens when nothing is plotted');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
close all;

LLIdata = [40.8643 -77.8311 0; 40.8644 -77.8309 0.5; 40.8645 -77.8307 1];

% Only the data
fcn_plotRoad_plotLLI(LLIdata);
assert(isempty(findall(groot,'Type','figure')));

% A colorMap given by name
fcn_plotRoad_plotLLI(LLIdata, ('r'), ('hot'));
assert(isempty(findall(groot,'Type','figure')));

%% Test case: the FigNum= form and the older 4th-input form give the same plot

figNum = 20007;
titleString = sprintf('Test case: the FigNum= form and the 4th-input form give the same plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);
figure(figNum+1); close(figNum+1);

LLIdata = [40.8643 -77.8311 0; 40.8644 -77.8309 0.5; 40.8645 -77.8307 1];

% Old form, then new form, each into its own figure
[h_plotOld, indiciesOld] = fcn_plotRoad_plotLLI(LLIdata, 'b', 'hot', figNum);
[h_plotNew, indiciesNew] = fcn_plotRoad_plotLLI(LLIdata, 'b', 'hot', FigNum=figNum+1);

% Check results: the same points in each color, each in the figure asked
% for. Figures are found by handle, not gcf (in hidden runs gcf can jump)
assert(isequal(isnan(h_plotOld), isnan(h_plotNew)));
assert(isequal(indiciesOld, indiciesNew));
good_indicies = find(~isnan(h_plotOld));
for ith_handle = good_indicies'
    assert(isequal(ancestor(h_plotOld(ith_handle),'figure'), findall(groot,'Type','figure','Number',figNum)));
    assert(isequal(ancestor(h_plotNew(ith_handle),'figure'), findall(groot,'Type','figure','Number',figNum+1)));
    assert(isequal(get(h_plotOld(ith_handle),'LatitudeData'), get(h_plotNew(ith_handle),'LatitudeData')));
    assert(isequal(get(h_plotOld(ith_handle),'Color'), get(h_plotNew(ith_handle),'Color')));
end
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20009;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

LLIdata = [40.8643 -77.8311 0; 40.8644 -77.8309 0.5];
errorID = '';
try
    fcn_plotRoad_plotLLI(LLIdata, [], [], figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:plotLLI:figNumTwice'));

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20010;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {[40.8643 -77.8311; 40.8644 -77.8309]},       'plotRoad:plotLLI:badLLIdata';     % two columns
    {[40.8643 -77.8311 0 1]},                     'plotRoad:plotLLI:badLLIdata';     % four columns
    {zeros(0,3)},                                 'plotRoad:plotLLI:badLLIdata';     % no rows
    {'abc'},                                      'plotRoad:plotLLI:badLLIdata';     % not numbers
    {[40.8643 -77.8311 0], {'b-'}},               'plotRoad:plotLLI:badPlotFormat';  % a cell array
    {[40.8643 -77.8311 0], 'blue-line'},          'plotRoad:plotLLI:badPlotFormat';  % text longer than 4 characters
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_plotLLI(badCases{ith_case,1}{:}, 'FigNum', figNum);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end
close all;

%% Test case: Axes= plots into the map axes given, beside a second map; bad Axes give their own error IDs

figNum = 20011;
titleString = sprintf('Test case: Axes= plots into the map axes given; bad Axes give their own error IDs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum); figure(figNum+1); close(figNum+1);
close all;

% Points along a short line, intensity rising from 0 to 1
LLIdata = [40.8643+(0:9)'*1E-5 -77.8311+(0:9)'*1E-5 linspace(0,1,10)'];

% Two map axes in one figure; the intensity plot goes in the right one only
figHandle = figure(figNum);
leftMap = geoaxes('Parent', figHandle, 'Position', [0.05 0.1 0.42 0.8]);
rightMap = geoaxes('Parent', figHandle, 'Position', [0.55 0.1 0.42 0.8]);
figuresBefore = numel(findall(groot,'Type','figure'));
h_geoplot = fcn_plotRoad_plotLLI(LLIdata, 'b.', [], Axes=rightMap);
plotted = h_geoplot(~isnan(double(h_geoplot)));
assert(~isempty(plotted));
assert(numel(findall(rightMap,'Type','line'))==numel(plotted));
assert(isempty(findall(leftMap,'Type','line')));
assert(numel(findall(groot,'Type','figure'))==figuresBefore);   % no figure opened

% With the matching figure number too: same; FigNum=-1: nothing plotted
fcn_plotRoad_plotLLI(LLIdata, 'r.', [], FigNum=figNum, Axes=leftMap);
assert(~isempty(findall(leftMap,'Type','line')));
linesBefore = numel(findall(leftMap,'Type','line'));
fcn_plotRoad_plotLLI(LLIdata, 'r.', [], FigNum=-1, Axes=leftMap);
assert(numel(findall(leftMap,'Type','line'))==linesBefore);

% Bad Axes: each with its own error ID
otherFigure = figure(figNum+1);
plainAxes = axes('Parent', otherFigure);
badCases = {
    {LLIdata, 'b.', [], 'Axes', plainAxes},                    'plotRoad:plotLLI:badAxes';          % not map axes
    {LLIdata, 'b.', [], 'Axes', [leftMap rightMap]},           'plotRoad:plotLLI:badAxes';          % two axes
    {LLIdata, 'b.', [], 'FigNum', figNum+1, 'Axes', leftMap},  'plotRoad:plotLLI:axesNotInFigure';  % another figure
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_plotLLI(badCases{ith_case,1}{:});
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end
close all;

%% Test case: IntensityRange sets the colors in the data's units; values outside take the end colors

figNum = 20012;
titleString = sprintf('Test case: IntensityRange sets the colors; values outside it take the end colors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

fourColors = [1 0 0; 1 1 0; 0 1 0; 0 0 1];   % red, yellow, green, blue
% Intensities -5, 10, 20 and 99 on the scale [10 20]: -5 and 10 are the
% first color, 20 and 99 the last
LLIdata = [40.8643 -77.8311 -5; 40.8644 -77.8310 10; 40.8645 -77.8309 20; 40.8646 -77.8308 99];
[h_plot, indiciesInEachPlot] = fcn_plotRoad_plotLLI(LLIdata, '.', fourColors, FigNum=figNum, IntensityRange=[10 20]);
assert(isequal(sort(indiciesInEachPlot{1}), [1;2]));
assert(isequal(sort(indiciesInEachPlot{4}), [3;4]));
assert(isequal(get(h_plot(1),'Color'), [1 0 0]) && isequal(get(h_plot(4),'Color'), [0 0 1]));

% No label: no colorbar
assert(isempty(findall(findall(groot,'Type','figure','Number',figNum),'Type','colorbar')));

% A label with no range: the colorbar shows the data's own range
fcn_plotRoad_plotLLI(LLIdata, '.', fourColors, FigNum=figNum, IntensityLabel="Value");
colorBar = findall(findall(groot,'Type','figure','Number',figNum),'Type','colorbar');
assert(isequal(colorBar.Limits, [-5 99]));

% Bad options: each with its own error ID
badCases = {
    {LLIdata, '.', [], 'FigNum', figNum, 'IntensityRange', [20 10]},     'plotRoad:plotLLI:badIntensityRange';  % high below low
    {LLIdata, '.', [], 'FigNum', figNum, 'IntensityRange', 5},           'plotRoad:plotLLI:badIntensityRange';  % one number
    {LLIdata, '.', [], 'FigNum', figNum, 'IntensityRange', [0 Inf]},     'plotRoad:plotLLI:badIntensityRange';  % not finite
    {LLIdata, '.', [], 'FigNum', figNum, 'IntensityLabel', 7},           'plotRoad:plotLLI:badIntensityLabel';  % not text
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_plotLLI(badCases{ith_case,1}{:});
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
% fprintf(1, 'Plot function - No fast mode tests')

%% Basic example - NO FIGURE

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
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
time = linspace(0,10,length(data3(:,1)))';
LLIdata = [data3(:,2), data3(:,1), time];

% Test the function
plotFormat = [];
colorMap = [];
[~, ~]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), ([]));


% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic example - NO FIGURE

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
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
time = linspace(0,10,length(data3(:,1)))';
LLIdata = [data3(:,2), data3(:,1), time];

% Test the function
plotFormat = [];
colorMap = [];
[~, ~]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), (-1));


% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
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
time = linspace(0,10,length(data3(:,1)))';
LLIdata = [data3(:,2), data3(:,1), time];

% Test the function
plotFormat = [];
colorMap = [];


Niterations = 100;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations

    [~, ~]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), ([]));

end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;

for ith_test = 1:Niterations

    [~, ~]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), (-1));

end
fast_method = toc;


% Plot results as bar chart
figure(373737);
clf;
hold on;

X = categorical({'Normal mode','Fast mode'});
X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
Y = [slow_method fast_method ]*1000/Niterations;
bar(X,Y)
ylabel('Execution time (Milliseconds)')

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));
close(figure(1))

%% Basic example - NO FIGURE, FigNum=-1

figNum = 80004;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

LLIdata = [40.8643 -77.8311 0; 40.8644 -77.8309 0.5; 40.8645 -77.8307 1];

% Test the function
[h_plot, ~] = fcn_plotRoad_plotLLI(LLIdata, [], [], FigNum=-1);

% Nothing plotted, and no figure opened
assert(all(isnan(h_plot)));
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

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

    %% Should throw error because LLIdata must have 3 columns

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
    time = linspace(0,10,length(data3(:,1)))';
    LLIdata = [data3(:,2), data3(:,1), time];

    % Test the function
    plotFormat = [];
    colorMap = [];
    [~, ~]  = fcn_plotRoad_plotLLI(LLIdata(:,1:2), (plotFormat),  (colorMap), (figNum));

    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));

end


% %% testing speed of function
% 
% 
% % Fill in data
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
% time = linspace(0,10,length(data3(:,1)))';
% LLIdata = [data3(:,2), data3(:,1), time];
% 
% 
% % Test the function
% clear plotFormat
% plotFormat.LineStyle = ':';
% plotFormat.LineWidth = 5;
% plotFormat.Marker = '+';
% plotFormat.MarkerSize = 10;
% colorMap = 'hot';
% 
% % Speed Test Calculation
% figNum=[];
% REPS=5; minTimeSlow=Inf;
% tic;
% 
% % Slow mode calculation
% for i=1:REPS
%     tstart=tic;
%     [h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), (figNum));
%     telapsed=toc(tstart);
%     minTimeSlow=min(telapsed,minTimeSlow);
% end
% averageTimeSlow=toc/REPS;
% % Slow mode END
% 
% 
% % Fast Mode Calculation
% figNum = -1;
% minTimeFast = Inf;
% tic;
% for i=1:REPS
%     tstart = tic;
%     [h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (colorMap), (figNum));
%     telapsed = toc(tstart);
%     minTimeFast = min(telapsed,minTimeFast);
% end
% averageTimeFast = toc/REPS;
% % Fast mode END
% 
% % Display Console Comparison
% if 1==1
%     fprintf(1,'\n\nComparison of fcn_PlotTestTrack_plotTraceENU without speed setting (slow) and with speed setting (fast):\n');
%     fprintf(1,'N repetitions: %.0d\n',REPS);
%     fprintf(1,'Slow mode average speed per call (seconds): %.5f\n',averageTimeSlow);
%     fprintf(1,'Slow mode fastest speed over all calls (seconds): %.5f\n',minTimeSlow);
%     fprintf(1,'Fast mode average speed per call (seconds): %.5f\n',averageTimeFast);
%     fprintf(1,'Fast mode fastest speed over all calls (seconds): %.5f\n',minTimeFast);
%     fprintf(1,'Average ratio of fast mode to slow mode (unitless): %.3f\n',averageTimeSlow/averageTimeFast);
%     fprintf(1,'Fastest ratio of fast mode to slow mode (unitless): %.3f\n',minTimeSlow/minTimeFast);
% end
% 
% % Assertion on averageTime NOTE: Due to the variance, there is a chance
% % that the assertion will fail. assert(averageTimeFast<2*averageTimeSlow);
