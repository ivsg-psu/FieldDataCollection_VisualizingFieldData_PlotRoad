%% script_test_fcn_plotRoad_reduceColorMap
% This is a script to exercise the function:
% fcn_plotRoad_reduceColorMap
% This function was written on 2024_08_15 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
% 
% 2024_08_15 by Sean Brennan, sbrennan@psu.edu
% - First write of the code
% 
% 2025_11_02 - Aneesh Batchu
% - Updated the script to the latest format
% 
% 2025_11_06 - Aneesh Batchu
% - Added a test case with NaNs in the input data
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10002 (the FigNum=
%   % form), TEST cases 20003 (both forms give the same result and plot),
%   % 20004 (both forms at once is an error), 20005 (each bad input gives
%   % its own error ID), and FAST case 80003 (FigNum=-1); the speed
%   % comparison is now 80004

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

%% DEMO case: convert the "winter" colormap to 4 colors

figNum = 10001; 
titleString = sprintf('DEMO case: Convert the "winter" colormap to 4 colors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in large colormap data
colorMapMatrix = colormap('winter');

% Reduce the colormap
Ncolors = 4;
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, (figNum));

% Check results
% Was a figure created?
assert(all(ishandle(figNum)));

% Are the dimensions of Lat reducedColorMap correct?
assert(Ncolors==length(reducedColorMap(:,1)));
assert(3==length(reducedColorMap(1,:)));

%% DEMO case: Giving the figure number as FigNum=

figNum = 10002;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Test the function. turbo(256): the colormap to reduce, 256 colors; 8:
% the number of colors to keep; FigNum=figNum: the figure to show both
% colormaps in ([] for no plot, -1 for fast mode)
reducedColorMap = fcn_plotRoad_reduceColorMap(turbo(256), 8, FigNum=figNum);

% Check results: 8 colors, and the two colormaps shown in this figure
assert(isequal(size(reducedColorMap),[8 3]));
thisFigure = findall(groot,'Type','figure','Number',figNum);
assert(numel(findall(thisFigure,'Type','axes'))==2);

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
%% Test case: convert the "winter" colormap to 400 colors (stretching)

figNum = 20001; 
titleString = sprintf('Test case: convert the "winter" colormap to 400 colors (stretching)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;


% Fill in large colormap data
colorMapMatrix = colormap('winter');

% Reduce the colormap
Ncolors = 400;
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, (figNum));

% Check results
% Was a figure created?
assert(all(ishandle(figNum)));

% Are the dimensions of Lat reducedColorMap correct?
assert(Ncolors==length(reducedColorMap(:,1)));
assert(3==length(reducedColorMap(1,:)));


%% Test case: Plotting when input data (colorMapMatrix) contains NaNs

figNum = 20002; 
titleString = sprintf('Test case: Plotting when input data (colorMapMatrix) contains NaNs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;


% Fill in large colormap data
colorMapMatrix_noNaNs = colormap('winter');

colorMapMatrix = [colorMapMatrix_noNaNs; NaN NaN NaN]; 


% Reduce the colormap
Ncolors = 400;
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, (figNum));

% Check results
% Was a figure created?
assert(all(ishandle(figNum)));

% Are the dimensions of Lat reducedColorMap correct?
assert(Ncolors==length(reducedColorMap(:,1)));
assert(3==length(reducedColorMap(1,:)));

%% Test case: the FigNum= form and the older 3rd-input form give the same result

figNum = 20003;
titleString = sprintf('Test case: the FigNum= form and the 3rd-input form give the same result');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

colorMapMatrix = winter(256);

% Old form, then new form, each into its own figure
reducedOld = fcn_plotRoad_reduceColorMap(colorMapMatrix, 5, figNum);
reducedNew = fcn_plotRoad_reduceColorMap(colorMapMatrix, 5, FigNum=figNum+1);

% Check results: the same colors, and both figures drawn (two axes each).
% Figures are found by handle, not gcf (in hidden runs gcf can jump)
assert(isequal(reducedOld, reducedNew));
assert(numel(findall(findall(groot,'Type','figure','Number',figNum),'Type','axes'))==2);
assert(numel(findall(findall(groot,'Type','figure','Number',figNum+1),'Type','axes'))==2);
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20004;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

errorID = '';
try
    fcn_plotRoad_reduceColorMap(winter(256), 5, figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:reduceColorMap:figNumTwice'));

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20005;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {[1 0; 0 1], 2},            'plotRoad:reduceColorMap:badColorMapMatrix';  % two columns
    {[1 0 0 1; 0 1 0 1], 2},    'plotRoad:reduceColorMap:badColorMapMatrix';  % four columns
    {zeros(0,3), 2},            'plotRoad:reduceColorMap:badColorMapMatrix';  % no rows
    {'abc', 2},                 'plotRoad:reduceColorMap:badColorMapMatrix';  % not numbers
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_reduceColorMap(badCases{ith_case,1}{:}, 'FigNum', figNum);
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

% Fill in large colormap data
colorMapMatrix = colormap('winter');

% Reduce the colormap
Ncolors = 4;
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, ([]));

% Are the dimensions of Lat reducedColorMap correct?
assert(Ncolors==length(reducedColorMap(:,1)));
assert(3==length(reducedColorMap(1,:)));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));
close(figure(1))

%% Basic example - NO FIGURE

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Fill in large colormap data
colorMapMatrix = colormap('winter');

% Reduce the colormap
Ncolors = 4;
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, (-1));

% Are the dimensions of Lat reducedColorMap correct?
assert(Ncolors==length(reducedColorMap(:,1)));
assert(3==length(reducedColorMap(1,:)));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));
close(figure(1))

%% Basic example - NO FIGURE, FigNum=-1

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);
close all;

% Test the function
reducedColorMap = fcn_plotRoad_reduceColorMap(winter(256), 4, FigNum=-1);

% The same colors as normal mode, and no figure opened
assert(isequal(reducedColorMap, fcn_plotRoad_reduceColorMap(winter(256), 4)));
assert(isempty(findall(groot,'Type','figure')));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant

figNum = 80004;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum); close(figNum);

% Fill in large colormap data
colorMapMatrix = colormap('winter');

% Reduce the colormap
Ncolors = 4;

Niterations = 100;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations

    % Test the function
    reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, ([]));


end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;

for ith_test = 1:Niterations

    % Test the function
    reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, (-1));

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

    % Fill in large colormap data
    colorMapMatrix = colormap('winter');

    % Reduce the colormap
    Ncolors = 4;
    reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix(:,1:2), Ncolors, (figNum));

    % Are the dimensions of Lat reducedColorMap correct?
    assert(Ncolors==length(reducedColorMap(:,1)));
    assert(3==length(reducedColorMap(1,:)));

    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));

end




% %% testing speed of function
% % Fill in large colormap data
% colorMapMatrix = colormap('winter');
% 
% % Reduce the colormap
% Ncolors = 4;
% 
% % Speed Test Calculation
% figNum=[];
% REPS=5; 
% minTimeSlow=Inf;
% maxTimeSlow=-Inf;
% tic;
% 
% % Slow mode calculation
% for i=1:REPS
%     tstart=tic;
%     reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, figNum);
%     telapsed=toc(tstart);
%     minTimeSlow=min(telapsed,minTimeSlow);
%     maxTimeSlow=max(telapsed,maxTimeSlow);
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
%     reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, figNum);
% 
%     telapsed = toc(tstart);
%     minTimeFast = min(telapsed,minTimeFast);
% end
% averageTimeFast = toc/REPS;
% % Fast mode END
% 
% % Display Console Comparison
% if 1==1
%     fprintf(1,'\n\nComparison of fcn_plotRoad_reduceColorMap without speed setting (slow) and with speed setting (fast):\n');
%     fprintf(1,'N repetitions: %.0d\n',REPS);
%     fprintf(1,'Slow mode average speed per call (seconds): %.5f\n',averageTimeSlow);
%     fprintf(1,'Slow mode fastest speed over all calls (seconds): %.5f\n',minTimeSlow);
%     fprintf(1,'Fast mode average speed per call (seconds): %.5f\n',averageTimeFast);
%     fprintf(1,'Fast mode fastest speed over all calls (seconds): %.5f\n',minTimeFast);
%     fprintf(1,'Average ratio of fast mode to slow mode (unitless): %.3f\n',averageTimeSlow/averageTimeFast);
%     fprintf(1,'Fastest ratio of fast mode to slow mode (unitless): %.3f\n',maxTimeSlow/minTimeFast);
% end
% 
% % Assertion on averageTime NOTE: Due to the variance, there is a chance
% % that the assertion will fail. 
% assert(averageTimeFast<2*averageTimeSlow);
