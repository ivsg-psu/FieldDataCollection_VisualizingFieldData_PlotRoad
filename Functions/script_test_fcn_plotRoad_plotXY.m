%% script_test_fcn_plotRoad_plotXY
% This is a script to exercise the function: fcn_plotRoad_plotXY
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
% - Added TEST case 20004: plotFormat given, figNum left out (bug A14)
% - Added TEST case 20005: bad XYdata gives the check's own message (A18)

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
XYdata = [time sin(time)];

% Test the function
plotFormat = [];
h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (figNum));
title(sprintf('Example %.0d: showing basic plotting',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% DEMO case: Plotting with basic plot string

figNum = 10002; 
titleString = sprintf('DEMO case: Plotting with basic plot string)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function
plotFormat = 'r.-';
h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (figNum));
title(sprintf('Example %.0d: showing basic plot string',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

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

%% Test case: Plotting with color numbers
% Load the first marker cluster - call it by name

figNum = 20001;
titleString = sprintf('Test case: Plotting with color numbers');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function
plotFormat = [1 0.4 1];
h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (figNum));
title(sprintf('Example %.0d: showing  color numbers',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% Test case: Plotting with structure input

figNum = 20002;
titleString = sprintf('Test case: Plotting with structure input');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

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
title(sprintf('Example %.0d: showing  color numbers',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));


%% Test case: Plotting when input data (XYdata) contains NaNs

figNum = 20003;
titleString = sprintf('Test case: Plotting when input data (XYdata) contains NaNs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

NaN_matrix = nan(5,2); 

time = linspace(0,10,100)';
XYdata_noNaNs = [time sin(time)];

% XY data with NaNs
XYdata = [XYdata_noNaNs; NaN_matrix]; 


% Test the function
clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), (figNum));
title(sprintf('Example %.0d: showing  color numbers',figNum), 'Interpreter','none');

% Check results
assert(ishandle(h_plot));

%% Test case: plotFormat given, figNum left out
% Bug A14 (found 2026-12-09): the function took the last input as the figure
% number whenever there were 2 inputs, so a plotFormat given without a
% figNum was used as a figure number and the call stopped with an error.

figNum = 20004;
titleString = sprintf('Test case: plotFormat given, figNum left out');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);
close all;

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function, with no figNum
plotFormat = 'b-';
h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat));

% Check results: nothing plotted, so the handle stays at its starting value
assert(isequal(h_plot,0));

% Make sure no figure opened
assert(isempty(findall(groot,'Type','figure')));

%% Test case: bad XYdata gives the input check's own message
% Bug A18 (found 2026-12-09): the input check was wrapped in try/catch with
% disp('stop here'); error; so the check's message was replaced by MATLAB's
% "Not enough input arguments."

figNum = 20005;
titleString = sprintf('Test case: bad XYdata gives the input check''s own message');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% One column only: not valid XY data
XYdata = (1:5)';

errorMessage = '';
try
    fcn_plotRoad_plotXY(XYdata, ('b-'), (figNum));
catch thisError
    errorMessage = thisError.message;
end

% An error came, and it is not MATLAB's "Not enough input arguments"
assert(~isempty(errorMessage));
assert(~contains(errorMessage, 'Not enough input arguments'));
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
XYdata = [time sin(time)];

% Test the function
clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;

fcn_plotRoad_plotXY(XYdata, (plotFormat), ([]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic example - NO FIGURE

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function
clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;

fcn_plotRoad_plotXY(XYdata, (plotFormat), (-1));


% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,100)';
XYdata = [time sin(time)];

% Test the function
clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;

Niterations = 100;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations

    fcn_plotRoad_plotXY(XYdata, (plotFormat), ([]));

end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;

for ith_test = 1:Niterations

    fcn_plotRoad_plotXY(XYdata, (plotFormat), (-1));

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
    XYdata = [time sin(time)];

    % Test the function
    clear plotFormat
    plotFormat.Color = [0 0.7 0];
    plotFormat.Marker = '.';
    plotFormat.MarkerSize = 10;
    plotFormat.LineStyle = '-';
    plotFormat.LineWidth = 3;

    fcn_plotRoad_plotXY(XYdata(:,1), (plotFormat), (figNum));

    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));

end

% %% testing speed of function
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
% % assert(averageTimeFast<2*averageTimeSlow);
