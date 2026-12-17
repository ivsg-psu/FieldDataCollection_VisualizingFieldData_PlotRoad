%% script_test_fcn_plotRoad_plotHeadTailXY
% This is a script to exercise the function: fcn_plotRoad_plotHeadTailXY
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
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - TEST 20004: figNum last (new order) draws the same 4 marks as figNum
%   % second (old order); TEST 20006: no figNum plots nothing (W014)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10003 (the FigNum=
%   % form), TEST cases 20007 (FigNum= draws the same marks as both
%   % older orders), 20008 (both forms at once is an error), 20009 (each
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

%% DEMO case: Plotting with all defaults


figNum = 10001; 
titleString = sprintf('DEMO case: Plotting with all defaults');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function
plotFormat = [];
h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (figNum));
fcn_plotRoad_plotHeadTailXY(XYdata, figNum);

title(sprintf('Example %.0d: showing basic plotting',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));


%% DEMO case: Basic plot string

figNum = 10002; 
titleString = sprintf('DEMO case: Basic plot string');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function
plotFormat = 'r.-';
h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (figNum));
fcn_plotRoad_plotHeadTailXY(XYdata, figNum, plotFormat);

title(sprintf('Example %.0d: showing basic plot string',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% DEMO case: Giving the figure number as FigNum=

figNum = 10003;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYdata = [time cos(time)];
fcn_plotRoad_plotXY(XYdata, 'k.-', FigNum=figNum);

% Mark the head and tail. XYdata: the [X Y] points; 'k.-': the plot style
% (the marks are drawn green and red in its line width); FigNum=figNum:
% the figure to plot into ([] for no plot, -1 for fast mode)
fcn_plotRoad_plotHeadTailXY(XYdata, 'k.-', FigNum=figNum);

% Check results: the line and 4 marks (head point, tail point, head line,
% tail line), all in this figure
assert(numel(findall(findall(groot,'Type','figure','Number',figNum),'Type','line'))==5);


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

%% Test case: Plot data with color numbers

figNum = 20001;
titleString = sprintf('Test case: Plot data with color numbers');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function
plotFormat = [1 0.4 1];
h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (figNum));
fcn_plotRoad_plotHeadTailXY(XYdata, figNum, plotFormat);

title(sprintf('Example %.0d: showing  color numbers',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% Test case: Plot data with structure input

figNum = 20002;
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


%% Test case: Plotting when input data (XYdata) contains NaNs

figNum = 20003;
titleString = sprintf('Test case: Plotting when input data (XYdata) contains NaNs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% NaN matrix
NaN_matrix = nan(5,2); 

time = linspace(0,10,100)';
XYdata_noNaNs = [time sin(time)];

XYdata = [XYdata_noNaNs; NaN_matrix];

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


%% Test case: figNum last (new order) draws the same marks as figNum second (old order)

figNum = 20004;
titleString = sprintf('Test case: figNum last (new order) draws the same marks as figNum second (old order)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

time = linspace(0,10,100)';
XYdata = [time sin(time)];
plotFormat = 'b.-';

% The call in the new order, as every other PlotRoad function takes it:
fcn_plotRoad_plotHeadTailXY(XYdata, plotFormat, figNum);
title(sprintf('Example %.0d: figNum last',figNum), 'Interpreter','none');

% For automatic testing only: the old order, figNum second, into a second
% figure, must draw the same number of marks
numberNewOrder = numel(findobj(figHandle,'Type','line'));
oldOrderFigNum = 20005;
oldOrderFigHandle = figure(oldOrderFigNum); clf(oldOrderFigHandle);
fcn_plotRoad_plotHeadTailXY(XYdata, oldOrderFigNum, plotFormat);
numberOldOrder = numel(findobj(oldOrderFigHandle,'Type','line'));
close(oldOrderFigHandle);

% Check results: 4 marks (head point, tail point, head line, tail line)
assert(isequal(numberNewOrder, 4), 'new order drew %.0f marks, expected 4', numberNewOrder);
assert(isequal(numberOldOrder, numberNewOrder), 'old order drew %.0f marks, new order %.0f', numberOldOrder, numberNewOrder);

% Make sure plot opened up: this case's figure has axes in it
assert(~isempty(findobj(figHandle,'Type','axes')));

%% Test case: Only XYdata, or only plotFormat, plots nothing

figNum = 20006;
titleString = sprintf('Test case: Only XYdata, or only plotFormat, plots nothing');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% For automatic testing only: no figure number means no plot, so no new
% figure may open
figuresBefore = numel(findall(groot,'Type','figure'));
fcn_plotRoad_plotHeadTailXY(XYdata);
fcn_plotRoad_plotHeadTailXY(XYdata, 'r.-');
figuresAfter = numel(findall(groot,'Type','figure'));

% Check results
assert(isequal(figuresAfter, figuresBefore), 'a figure opened with no figNum');

%% Test case: FigNum= draws the same marks as both older orders

figNum = 20007;
titleString = sprintf('Test case: FigNum= draws the same marks as both older orders');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYdata = [time sin(time)];
plotFormat = 'r.-';

% FigNum= form, figNum-last form and figNum-second form, each into its own
% figure. Figures are found by handle, not gcf (in hidden runs gcf can jump)
fcn_plotRoad_plotHeadTailXY(XYdata, plotFormat, FigNum=figNum);
fcn_plotRoad_plotHeadTailXY(XYdata, plotFormat, figNum+100);
fcn_plotRoad_plotHeadTailXY(XYdata, figNum+200, plotFormat);
linesNew   = findall(findall(groot,'Type','figure','Number',figNum),'Type','line');
linesLast  = findall(findall(groot,'Type','figure','Number',figNum+100),'Type','line');
linesSecond= findall(findall(groot,'Type','figure','Number',figNum+200),'Type','line');

% Check results: 4 marks each, with the same data and colours
assert(numel(linesNew)==4 && numel(linesLast)==4 && numel(linesSecond)==4);
for ith_line = 1:4
    assert(isequal(linesNew(ith_line).XData, linesLast(ith_line).XData, linesSecond(ith_line).XData));
    assert(isequal(linesNew(ith_line).YData, linesLast(ith_line).YData, linesSecond(ith_line).YData));
    assert(isequal(linesNew(ith_line).Color, linesLast(ith_line).Color, linesSecond(ith_line).Color));
end
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20008;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

XYdata = [0 0; 1 1; 2 0];

% Both older orders, each with FigNum= as well
callsToTry = {
    {XYdata, 'b-', figNum}    % figNum last
    {XYdata, figNum, 'b-'}    % figNum second
    {XYdata, figNum}          % figNum alone
    };
for ith_call = 1:numel(callsToTry)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value
        fcn_plotRoad_plotHeadTailXY(callsToTry{ith_call}{:}, 'FigNum', figNum);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, 'plotRoad:plotHeadTailXY:figNumTwice'), 'call %.0f: error ID ''%s''', ith_call, errorID);
end

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20009;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {(1:5)'},                       'plotRoad:plotHeadTailXY:badXYdata';     % one column
    {[1 2 3 4; 5 6 7 8]},           'plotRoad:plotHeadTailXY:badXYdata';     % four columns
    {'abc'},                        'plotRoad:plotHeadTailXY:badXYdata';     % not numbers
    {[0 0; 1 1], {'b-'}},           'plotRoad:plotHeadTailXY:badPlotFormat'; % a cell array
    {[0 0; 1 1], 'blue-line'},      'plotRoad:plotHeadTailXY:badPlotFormat'; % text longer than 4 characters
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_plotHeadTailXY(badCases{ith_case,1}{:}, 'FigNum', figNum);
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
% so it worked out the head and tail even with no figure. With a single
% point (nothing to draw a head or tail from) that stopped with an error.

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function: no figure number given (empty)
fcn_plotRoad_plotHeadTailXY(XYdata, []);

% A single point: nothing to plot, so no error either
fcn_plotRoad_plotHeadTailXY(XYdata(1,:), []);

% Make sure no figure opened
assert(isempty(findall(groot,'Type','figure')));

%% FAST case: figNum = -1, fastest mode, nothing is plotted
% Bug A3 (review of 2026-12-08): fast mode was tested on the last input
% (plotFormat), not on figNum, so figNum = -1 never turned it on.

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function in fast mode
fcn_plotRoad_plotHeadTailXY(XYdata, -1);
fcn_plotRoad_plotHeadTailXY(XYdata(1,:), -1);

% Make sure no figure opened
assert(isempty(findall(groot,'Type','figure')));

%% FAST case: FigNum=-1, fastest mode, nothing is plotted

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function in fast mode, with and without a plotFormat
fcn_plotRoad_plotHeadTailXY(XYdata, FigNum=-1);
fcn_plotRoad_plotHeadTailXY(XYdata, 'b-', FigNum=-1);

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

    %% Should throw error because XYdata must have 2 columns

    figNum = 90001;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

    time = linspace(0,10,100)';
    XYdata = [time sin(time)];

    % Test the function
    plotFormat = [1 0.4 1];
    h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (-1));
    fcn_plotRoad_plotHeadTailXY(XYdata(:,1), figNum, plotFormat);

    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));
end

%% testing speed of function
% Speed testing is not possible for this function because it requires a
% figNum input, so this is not optional.

% 
% 
% time = linspace(0,10,100)';
% XYdata = [time sin(time)];
% 
% % Test the function
% clear plotFormat
% plotFormat.Color = [0 0.7 0];
% plotFormat.Marker = '.';
% plotFormat.MarkerSize = 10;
% plotFormat.LineStyle = '-';
% plotFormat.LineWidth = 3;
% 
% 
% % Speed Test Calculation
% figNum=[];
% REPS=5; minTimeSlow=Inf;
% tic;
% 
% % Slow mode calculation
% for i=1:REPS
%     tstart=tic;
%     h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (figNum));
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
%     h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (figNum));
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
