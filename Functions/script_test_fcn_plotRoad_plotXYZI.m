%% script_test_fcn_plotRoad_plotXYZI
% This is a script to exercise the function: fcn_plotRoad_plotXYZI
% This function was written on 2023_08_12 by S. Brennan, sbrennan@psu.edu


% REVISION HISTORY:
% 
% 2023_08_12
% - First write of the code
% 
% 2025_11_02 - Aneesh Batchu
% - Updated the script to the latest format
% 
% 2025_11_06 - Aneesh Batchu
% - Added a test case with NaNs in the input data
%
% 2026_12_09 - S. Brennan, drafted with Claude
% - Added TEST case 20009: optional inputs left out (bug A17)
% - Added TEST case 20010: no figure opens when nothing is plotted (A19, A20)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10002 (the FigNum=
%   % form), TEST cases 20011 (both forms give the same plot), 20012
%   % (both forms at once is an error), 20013 (each bad input gives its own
%   % error ID), and FAST case 80003 (FigNum=-1); the speed comparison is
%   % now 80004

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
titleString = sprintf('DEMO case: Showing plot of entire cell array)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
plotFormat = [];
colorMapString = [];
h_plot = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), (figNum));
title(sprintf('Example %.0d: showing basic plotting',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(h_plot(:))));

%% DEMO case: Giving the figure number as FigNum=

figNum = 10002;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function. XYZIdata: the [X Y Z Intensity] rows; []: the default
% plot style; 'turbo': the colormap for the intensity; FigNum=figNum: the
% figure to plot into ([] for no plot, -1 for fast mode)
[h_plot, indiciesInEachPlot] = fcn_plotRoad_plotXYZI(XYZIdata, [], 'turbo', FigNum=figNum);

% Check results: every handle plotted is in this figure
plottedHandles = h_plot(~isnan(h_plot));
assert(~isempty(plottedHandles));
thisFigure = findall(groot,'Type','figure','Number',figNum);
for ith_handle = 1:length(plottedHandles)
    assert(isequal(ancestor(plottedHandles(ith_handle),'figure'), thisFigure));
end
assert(iscell(indiciesInEachPlot));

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
%% Test case: Plotting by specifying the color

figNum = 20001; 
titleString = sprintf('Test case: Plotting by specifying the color');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
plotFormat = 'r';
colorMapString = [];
h_plot = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), (figNum));
title(sprintf('Example %.0d: showing user-defined color to produce colormap',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(h_plot(:))));


%% Test case: Plotting by specifying the colorMap

figNum = 20002; 
titleString = sprintf('Test case: Plotting by specifying the colorMap');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
plotFormat = [];
colorMapString = 'hot';
h_plot = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), (figNum));
title(sprintf('Example %.0d: showing user-defined color map',figNum), 'Interpreter','none');

% Check results
good_indicies = ~isnan(h_plot);
assert(all(ishandle(h_plot(good_indicies,1))));


%% Test case: Plotting by specifying the linestyle

figNum = 20003; 
titleString = sprintf('Test case: Plotting by specifying the linestyle');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
plotFormat = '-';
colorMapString = 'hot';
h_plot = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), (figNum));
title(sprintf('Example %.0d: showing use of a linestyle',figNum), 'Interpreter','none');

% Check results
good_indicies = ~isnan(h_plot);
assert(all(ishandle(h_plot(good_indicies,1))));

%% Test case: Plotting by specifying the full plotFormat

figNum = 20004; 
titleString = sprintf('Test case: Plotting by specifying the full plotFormat');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
clear plotFormat
plotFormat.LineStyle = ':';
plotFormat.LineWidth = 5;
plotFormat.Marker = '+';
plotFormat.MarkerSize = 10;
colorMapString = 'hot';
h_plot = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), (figNum));
title(sprintf('Example %.0d: showing use of a complex plotFormat',figNum), 'Interpreter','none');

% Check results
good_indicies = ~isnan(h_plot);
assert(all(ishandle(h_plot(good_indicies,1))));

%% Test case: Plotting by specifying a reduced colormap (for speed)

figNum = 20005; 
titleString = sprintf('Test case: Plotting by specifying a reduced colormap (for speed)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
clear plotFormat
plotFormat.LineStyle = ':';
plotFormat.LineWidth = 5;
plotFormat.Marker = '+';
plotFormat.MarkerSize = 10;
colorMapString = 'hot';
colormapValues = colormap(colorMapString);
indicies_to_keep = (1:8:256)';
colormapValues = colormapValues(indicies_to_keep,:);

h_plot = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colormapValues), (figNum));
title(sprintf('Example %.0d: showing use of a complex plotFormat',figNum), 'Interpreter','none');

% Check results
good_indicies = find(~isnan(h_plot));
assert(all(ishandle(h_plot(good_indicies,1)))); %#ok<FNDSB>

%% Test case: Plotting by changing marker size, same colorfigNum 

figNum = 20006; 
titleString = sprintf('Test case: Plotting by changing marker size, same colorfigNum');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
clear plotFormat
plotFormat.LineStyle = 'none';
plotFormat.LineWidth = 5;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
% colorMapString = 'turbo';

% Reduce the colormap
Ncolors = 40;
% colorMapMatrix = colormap(colorMapString);
% reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);
reducedColorMap = repmat([0 0 0.5],Ncolors,1);

% Specify the sizes (must be same size as reducedColorMap)
markerSizeMatrix = 2*(1:Ncolors)';
plotFormat.MarkerSize = markerSizeMatrix;

[h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (reducedColorMap), (figNum));
title(sprintf('Example %.0d: showing use of a complex plotFormat',figNum), 'Interpreter','none');

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
good_indicies = find(~isnan(h_plot));
assert(all(ishandle(h_plot(good_indicies,1)))); %#ok<FNDSB>

% Check that the number of indicies matches the amount of data in the plot
for ith_handle = 1:length(h_plot)
    if ~isnan(h_plot(ith_handle))
        dataPlotted = get(h_plot(ith_handle),'XData');
        NumInPlot = length(dataPlotted);
        assert(isequal(NumInPlot,length(indiciesInEachPlot{ith_handle})));
    end
end

%% BASIC example 99 - specifying the full plotFormat, including reduced color map and changing marker size 

figNum = 20007; 
titleString = sprintf('Test case: Plotting by specifying the full plotFormat, including reduced color map and changing marker size ');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
clear plotFormat
plotFormat.LineStyle = 'none';
plotFormat.LineWidth = 5;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
colorMapString = 'turbo';

% Reduce the colormap
Ncolors = 40;
colorMapMatrix = colormap(colorMapString);
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);

% Specify the sizes (must be same size as reducedColorMap)
markerSizeMatrix = 2*(1:Ncolors)';
plotFormat.MarkerSize = markerSizeMatrix;

[h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (reducedColorMap), (figNum));
title(sprintf('Example %.0d: showing use of a complex plotFormat',figNum), 'Interpreter','none');

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
good_indicies = find(~isnan(h_plot));
assert(all(ishandle(h_plot(good_indicies,1))));

% Check that the number of indicies matches the amount of data in the plot
for ith_handle = 1:length(h_plot)
    if ~isnan(h_plot(ith_handle))
        dataPlotted = get(h_plot(ith_handle),'XData');
        NumInPlot = length(dataPlotted);
        assert(isequal(NumInPlot,length(indiciesInEachPlot{ith_handle})));
    end
end

%% Test case: Plotting when input data (XYZIdata) contains NaNs

figNum = 20008; 
titleString = sprintf('Test case: Plotting when input data (XYZIdata) contains NaNs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% NaN matrix
NaN_matrix = nan(5,4); 

time = linspace(0,10,100)';
XYZIdata_noNaNs = [time sin(time) 1/25*(time-5).^2  cos(time)];

XYZIdata = [XYZIdata_noNaNs; NaN_matrix];

% Test the function
plotFormat = 'r';
colorMapString = [];
h_plot = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), (figNum));
title(sprintf('Example %.0d: showing user-defined color to produce colormap',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(h_plot(:))));

%% Test case: Optional inputs left out
% Bug A17 (found 2026-12-09): the function read the colorMap input (the 3rd)
% whenever there was 1 input or more, and the figure number whenever there
% were 2 or more. So a call with only XYZIdata, or without figNum, stopped
% with an error.

figNum = 20009;
titleString = sprintf('Test case: Optional inputs left out');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Only the data: no error (the default color comes from the current axes)
[h_plot, indiciesInEachPlot] = fcn_plotRoad_plotXYZI(XYZIdata);
assert(iscell(indiciesInEachPlot));
close all;

% Data and plotFormat, no colorMap and no figNum: nothing plotted
plotFormat = 'r';
[h_plot, indiciesInEachPlot] = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat));
assert(all(isnan(h_plot)));
assert(isempty(findall(groot,'Type','figure')));

% Data, plotFormat and a colorMap matrix, no figNum: nothing plotted
colorMapMatrix = hot(10);
[h_plot, indiciesInEachPlot] = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat), (colorMapMatrix));
assert(all(isnan(h_plot)));
assert(isempty(findall(groot,'Type','figure')));

%% Test case: no figure opens when nothing is plotted
% Bugs A19, A20 (found 2026-12-09): a colorMap given by name was looked up
% with colormap(name), and the default color with gca; both open a figure
% even when no figNum is given. A plotFormat without a Color and no
% colorMap stopped with "Unrecognized ... colors".

figNum = 20010;
titleString = sprintf('Test case: no figure opens when nothing is plotted');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);
close all;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Only the data
fcn_plotRoad_plotXYZI(XYZIdata);
assert(isempty(findall(groot,'Type','figure')));

% A colorMap given by name
fcn_plotRoad_plotXYZI(XYZIdata, ('r'), ('hot'));
assert(isempty(findall(groot,'Type','figure')));

% A plotFormat with no Color, and no colorMap
clear plotFormat
plotFormat.MarkerSize = 5;
fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat));
assert(isempty(findall(groot,'Type','figure')));

%% Test case: the FigNum= form and the older 4th-input form give the same plot

figNum = 20011;
titleString = sprintf('Test case: the FigNum= form and the 4th-input form give the same plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Old form, then new form, each into its own figure
[h_plotOld, indiciesOld] = fcn_plotRoad_plotXYZI(XYZIdata, 'r', 'hot', figNum);
[h_plotNew, indiciesNew] = fcn_plotRoad_plotXYZI(XYZIdata, 'r', 'hot', FigNum=figNum+1);

% Check results: the same handles plotted (by color), the same data and
% colors, each in the figure asked for. Figures are found by handle, not
% gcf (in hidden runs gcf can jump)
assert(isequal(isnan(h_plotOld), isnan(h_plotNew)));
assert(isequal(indiciesOld, indiciesNew));
figOld = findall(groot,'Type','figure','Number',figNum);
figNew = findall(groot,'Type','figure','Number',figNum+1);
for ith_handle = find(~isnan(h_plotOld))'
    assert(isequal(ancestor(h_plotOld(ith_handle),'figure'), figOld));
    assert(isequal(ancestor(h_plotNew(ith_handle),'figure'), figNew));
    assert(isequal(get(h_plotOld(ith_handle),'ZData'), get(h_plotNew(ith_handle),'ZData')));
    assert(isequal(get(h_plotOld(ith_handle),'Color'), get(h_plotNew(ith_handle),'Color')));
end
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20012;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

XYZIdata = [0 0 0 0; 1 1 1 1];
errorID = '';
try
    fcn_plotRoad_plotXYZI(XYZIdata, 'b', [], figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:plotXYZI:figNumTwice'));

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20013;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {[1 2 3; 4 5 6]},                   'plotRoad:plotXYZI:badXYZIdata';     % three columns
    {[1 2 3 4 5; 6 7 8 9 10]},          'plotRoad:plotXYZI:badXYZIdata';     % five columns
    {zeros(0,4)},                       'plotRoad:plotXYZI:badXYZIdata';     % no rows
    {'abcd'},                           'plotRoad:plotXYZI:badXYZIdata';     % not numbers
    {[0 0 0 0; 1 1 1 1], {'b-'}},       'plotRoad:plotXYZI:badPlotFormat';  % a cell array
    {[0 0 0 0; 1 1 1 1], 'blue-line'},  'plotRoad:plotXYZI:badPlotFormat';  % text longer than 4 characters
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_plotXYZI(badCases{ith_case,1}{:}, 'FigNum', figNum);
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

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
plotFormat = [];
colorMapString = [];
fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), ([]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));
close(figure(1))

%% Basic example - NO FIGURE

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
plotFormat = [];
colorMapString = [];
fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), (-1));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));
close(figure(1))

%% Basic example - NO FIGURE, FigNum=-1

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);
close all;

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
[h_plot, ~] = fcn_plotRoad_plotXYZI(XYZIdata, 'r', 'hot', FigNum=-1);

% Nothing plotted, and no figure opened
assert(all(isnan(h_plot)));
assert(isempty(findall(groot,'Type','figure')));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant

figNum = 80004;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

% Test the function
plotFormat = [];
colorMapString = [];

Niterations = 100;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations

    % Test the function
    fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), ([]));


end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;

for ith_test = 1:Niterations

    % Test the function
    fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), (-1));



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

    %% Should throw error because XYdata has only one column

    figNum = 90001;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

    time = linspace(0,10,100)';
    XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];

    % Test the function
    plotFormat = [];
    colorMapString = [];
    fcn_plotRoad_plotXYZI(XYZIdata(:,1:3), (plotFormat),  (colorMapString), (figNum));


    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));

end



% %% testing speed of function
% 
% 
% 
% time = linspace(0,10,100)';
% XYZIdata = [time sin(time) 1/25*(time-5).^2  cos(time)];
% 
% 
% % Test the function
% clear plotFormat
% plotFormat.LineStyle = ':';
% plotFormat.LineWidth = 5;
% plotFormat.Marker = '+';
% plotFormat.MarkerSize = 10;
% colorMapString = 'hot';
% 
% % Speed Test Calculation
% figNum=[];
% REPS=5; minTimeSlow=Inf;
% tic;
% 
% % Slow mode calculation
% for i=1:REPS
%     tstart=tic;
%     h_plot = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), (figNum));
%     telapsed=toc(tstart);
%     minTimeSlow=min(telapsed,minTimeSlow);
% end
% averageTimeSlow=toc/REPS;
% %slow mode END
% 
% % Fast Mode Calculation
% figNum = -1;
% minTimeFast = Inf;
% tic;
% for i=1:REPS
%     tstart = tic;
%     h_plot = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat),  (colorMapString), (figNum));
%     telapsed = toc(tstart);
%     minTimeFast = min(telapsed,minTimeFast);
% end
% averageTimeFast = toc/REPS;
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
% %Assertion on averageTime NOTE: Due to the variance, there is a chance that
% %the assertion will fail.
% assert(averageTimeFast<averageTimeSlow);
