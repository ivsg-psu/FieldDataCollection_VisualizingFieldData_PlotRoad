%% script_test_fcn_plotRoad_plotXYZ
% This is a script to exercise the function: fcn_plotRoad_plotXYZ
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
% - Added TEST case 20004: plotFormat given, figNum left out (bug A16)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10003 (the FigNum=
%   % form), TEST cases 20005 (both forms give the same plot), 20006
%   % (both forms at once is an error), 20007 (each bad input gives its own
%   % error ID), 20008 (an old call with plotFormat 'p' still plots
%   % pentagrams), and FAST case 80003 (FigNum=-1); the speed comparison
%   % is now 80004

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
XYZdata = [time sin(time) cos(time)];

% Test the function
plotFormat = [];
h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), (figNum));
title(sprintf('Example %.0d: showing basic plotting',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% DEMO case: Plotting with basic plot string

figNum = 10002; 
titleString = sprintf('DEMO case: Plotting with basic plot string');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;


time = linspace(0,10,100)';
XYZdata = [time sin(time) cos(time)];

% Test the function
plotFormat = 'r.-';
h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), (figNum));
title(sprintf('Example %.0d: showing basic plot string',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% DEMO case: Giving the figure number as FigNum=

figNum = 10003;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZdata = [time cos(time) sin(time)];

% Test the function. XYZdata: the [X Y Z] points; 'g.-': green dots
% joined by lines; FigNum=figNum: the figure to plot into ([] for no plot,
% -1 for fast mode)
h_plot = fcn_plotRoad_plotXYZ(XYZdata, 'g.-', FigNum=figNum);

% Check results: a line, in this figure
assert(ishandle(h_plot));
assert(isequal(ancestor(h_plot,'figure'), findall(groot,'Type','figure','Number',figNum)));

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
%% Test case: color numbers

figNum = 20001; 
titleString = sprintf('Test case: color numbers');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZdata = [time sin(time) cos(time)];

% Test the function
plotFormat = [1 0.4 1];
h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), (figNum));
title(sprintf('Example %.0d: showing  color numbers',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% Test case: structure input

figNum = 20002; 
titleString = sprintf('Test case: structure input');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYZdata = [time sin(time) cos(time)];

% Test the function
clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), (figNum));
title(sprintf('Example %.0d: showing  color numbers',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% Test case: Plotting when input data (XYZdata) contains NaNs

figNum = 20003; 
titleString = sprintf('Test case: Plotting when input data (XYZdata) contains NaNs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% NaN matrix
NaN_matrix = nan(5,3); 

time = linspace(0,10,100)';
XYZdata_noNaNs = [time sin(time) cos(time)];

XYZdata = [XYZdata_noNaNs; NaN_matrix];

% Test the function
clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), (figNum));
title(sprintf('Example %.0d: showing  color numbers',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% Test case: plotFormat given, figNum left out
% Bug A16 (found 2026-12-09): the function took the last input as the figure
% number whenever there were 2 inputs, so a plotFormat given without a
% figNum was used as a figure number and the call stopped with an error.

figNum = 20004;
titleString = sprintf('Test case: plotFormat given, figNum left out');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);
close all;

time = linspace(0,10,100)';
XYZdata = [time sin(time) cos(time)];

% Test the function, with no figNum
plotFormat = 'b-';
h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat));

% Check results: nothing plotted, so the handle stays at its starting value
assert(isequal(h_plot,0));

% Make sure no figure opened
assert(isempty(findall(groot,'Type','figure')));

%% Test case: the FigNum= form and the older 3rd-input form give the same plot

figNum = 20005;
titleString = sprintf('Test case: the FigNum= form and the 3rd-input form give the same plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYZdata = [time sin(time) cos(time)];

% Old form, then new form, each into its own figure
h_plotOld = fcn_plotRoad_plotXYZ(XYZdata, 'r.-', figNum);
h_plotNew = fcn_plotRoad_plotXYZ(XYZdata, 'r.-', FigNum=figNum+1);

% Check results: the same data and style, each in the figure asked for.
% Figures are found by handle, not gcf (in hidden runs gcf can jump)
assert(isequal(ancestor(h_plotOld,'figure'), findall(groot,'Type','figure','Number',figNum)));
assert(isequal(ancestor(h_plotNew,'figure'), findall(groot,'Type','figure','Number',figNum+1)));
assert(isequal(h_plotOld.XData, h_plotNew.XData) && isequal(h_plotOld.YData, h_plotNew.YData) ...
    && isequal(h_plotOld.ZData, h_plotNew.ZData));
assert(isequal(h_plotOld.Color, h_plotNew.Color) && strcmp(h_plotOld.Marker, h_plotNew.Marker) ...
    && strcmp(h_plotOld.LineStyle, h_plotNew.LineStyle));
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20006;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

XYZdata = [0 0 0; 1 1 1];
errorID = '';
try
    fcn_plotRoad_plotXYZ(XYZdata, 'b-', figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:plotXYZ:figNumTwice'));

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20007;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {[1 2; 3 4]},                   'plotRoad:plotXYZ:badXYZdata';     % two columns
    {[1 2 3 4; 5 6 7 8]},           'plotRoad:plotXYZ:badXYZdata';     % four columns
    {zeros(0,3)},                   'plotRoad:plotXYZ:badXYZdata';     % no rows
    {'abc'},                        'plotRoad:plotXYZ:badXYZdata';     % not numbers
    {[0 0 0; 1 1 1], {'b-'}},       'plotRoad:plotXYZ:badPlotFormat';  % a cell array
    {[0 0 0; 1 1 1], 'blue-line'},  'plotRoad:plotXYZ:badPlotFormat';  % text longer than 4 characters
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_plotXYZ(badCases{ith_case,1}{:}, 'FigNum', figNum);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end
close all;

%% Test case: an older call with plotFormat 'p' still plots pentagrams
% MATLAB accepts a shortened Name=Value option name, so if the function
% had a PlotFormat= option, fcn_plotRoad_plotXYZ(XYZ, 'p', 5) would be
% read as PlotFormat=5 and nothing would be plotted. This guards that only
% FigNum= is an option (W025 probe, 2026-12-17).

figNum = 20008;
titleString = sprintf('Test case: an older call with plotFormat ''p'' still plots pentagrams');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

XYZdata = [0 0 0; 1 1 1; 2 0 1];
h_plot = fcn_plotRoad_plotXYZ(XYZdata, 'p', figNum);

assert(ishandle(h_plot));
assert(strcmp(h_plot.Marker, 'pentagram'));
assert(isequal(ancestor(h_plot,'figure'), findall(groot,'Type','figure','Number',figNum)));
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
XYZdata = [time sin(time) cos(time)];

% Test the function
plotFormat = [];
fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), ([]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Basic example - NO FIGURE

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYZdata = [time sin(time) cos(time)];

% Test the function
plotFormat = [];
fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), (-1));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Basic example - NO FIGURE, FigNum=-1

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYZdata = [time sin(time) cos(time)];

% Test the function
h_plot = fcn_plotRoad_plotXYZ(XYZdata, 'b-', FigNum=-1);

% Nothing plotted, and no figure opened
assert(isequal(h_plot,0));
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant

figNum = 80004;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYZdata = [time sin(time) cos(time)];

plotFormat = [];


Niterations = 100;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations

    % Test the function
   fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), ([]));

end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;

for ith_test = 1:Niterations

    % Test the function
    fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), (-1));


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
    XYZdata = [time sin(time) cos(time)];

    % Test the function
    plotFormat = [];
    h_plot = fcn_plotRoad_plotXYZ(XYZdata(:,1:2), (plotFormat), (figNum));


    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));

end



% %% testing speed of function
% 
% 
% time = linspace(0,10,100)';
% XYZdata = [time sin(time) cos(time)];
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
%     h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), (figNum));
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
%     h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), (figNum));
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
