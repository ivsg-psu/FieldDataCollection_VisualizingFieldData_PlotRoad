%% script_test_fcn_plotRoad_calcLaneBoundingBox
% This is a script to exercise the function:
% fcn_plotRoad_calcLaneBoundingBox.m
% This function was written on 2024_08_16 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
% 
% 2025_11_01 - Aneesh Batchu
% - Updated the script to the latest format
% - Added an advanced example
%
% 2026_12_09 - S. Brennan, drafted with Claude
% - Added TEST cases 20001 (two inputs only, bug A1) and 20002 (one input
%   gives the not-enough-inputs error, bug A2)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10002 (the FigNum=
%   % form), TEST cases 20003 (both forms give the same result), 20004
%   % (both forms at once is an error), 20005 (each bad input gives its own
%   % error ID), and FAST case 80003 (FigNum=-1); the speed comparison is
%   % now 80004
% - TEST case 20002 now expects MATLAB's MATLAB:minrhs ID: the arguments
%   % block, not narginchk, now catches a missing input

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


%% DEMO case: Basic edge calculation example

figNum = 10001; 
titleString = sprintf('DEMO case: Basic edge calculation example');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Create data
xData = linspace(-2,20,100)';
yData = 2*xData+4;
XYdata = [xData yData];
projectionDistance = []; % Use defaults

% Test the function
[leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), (-1));

% Test the function
boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, (figNum));
title(sprintf('Example of fcn_plotRoad_calcLaneBoundingBox'), 'Interpreter','none','FontSize',12);

% Was a figure was created?
assert(ishandle(figNum));

% Does the boundingBoxPolyshape.Verticies have 2 columns?
assert(length(boundingBoxPolyshape.Vertices(1,:))== 2);

% Does boundingBoxPolyshape.Verticies have same number of rows?
assert(length(boundingBoxPolyshape.Vertices(:,1))==2*length(XYdata(:,1)));

% Does boundingBoxPolyshape.NumRegions have 1 region and 0 holes?
assert(1 == boundingBoxPolyshape.NumRegions)
assert(0 == boundingBoxPolyshape.NumHoles)

%% DEMO case: Giving the figure number as FigNum=

figNum = 10002;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Create data: a curved centerline, and its lane boundaries
xData = linspace(0,20,50)';
yData = 0.05*xData.^2;
[leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries([xData yData], ([]), (-1));

% Test the function. leftLaneBoundary_XY, rightLaneBoundary_XY: the [X Y]
% points of each boundary; FigNum=figNum: the figure to plot into ([] for
% no plot, -1 for fast mode)
boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, FigNum=figNum);

% Check results: a polyshape, and the figure was made
assert(isa(boundingBoxPolyshape,'polyshape'));
assert(~isempty(findall(groot,'Type','figure','Number',figNum)));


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

%% TEST case: Only the two required inputs (no figNum)
% Bug A1 (review of 2026-12-08): the function read its first optional input
% as a leftover "projectionDistance" setting, so a call with only the two
% required inputs stopped with an error.

figNum = 20001;
titleString = sprintf('TEST case: Only the two required inputs (no figNum)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Create data
xData = linspace(-2,20,100)';
yData = 2*xData+4;
XYdata = [xData yData];
projectionDistance = []; % Use defaults
[leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), (-1));

% Test the function, with no figNum at all
boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY);

% Is the output a polyshape with one point per boundary point?
assert(isa(boundingBoxPolyshape,'polyshape'));
assert(length(boundingBoxPolyshape.Vertices(:,1))==2*length(XYdata(:,1)));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: One input only gives the "not enough inputs" error
% Bug A2 (review of 2026-12-08): the input-count check allowed a single
% input, so the error came later and was less clear.

figNum = 20002;
titleString = sprintf('TEST case: One input only gives the "not enough inputs" error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Create data
xData = linspace(-2,20,100)';
yData = 2*xData+4;
XYdata = [xData yData];
projectionDistance = []; % Use defaults
[leftLaneBoundary_XY, ~] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), (-1));

% Test the function with the right boundary left out
errorID = '';
try
    fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY);
catch thisError
    errorID = thisError.identifier;
end

% Did the input-count check catch it? (The arguments block's error since
% function template v1.2; narginchk's before)
assert(strcmp(errorID,'MATLAB:minrhs'), 'error ID ''%s''', errorID);

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: the FigNum= form and the older 3rd-input form give the same result

figNum = 20003;
titleString = sprintf('TEST case: the FigNum= form and the 3rd-input form give the same result');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);
figure(figNum+1); close(figNum+1);

xData = linspace(-2,20,100)';
XYdata = [xData 2*xData+4];
[leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, ([]), (-1));

% Old form, then new form, each into its own figure
boxOld = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, figNum);
boxNew = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, FigNum=figNum+1);

% Same polyshape; each figure made, found by handle (not gcf)
assert(isequal(boxOld.Vertices, boxNew.Vertices));
figOld = findall(groot,'Type','figure','Number',figNum);
figNew = findall(groot,'Type','figure','Number',figNum+1);
assert(~isempty(figOld) && ~isempty(figNew));
assert(numel(findall(figOld,'Type','line')) == numel(findall(figNew,'Type','line')));
assert(numel(findall(figOld,'Type','polygon')) == 1 && numel(findall(figNew,'Type','polygon')) == 1);
close all;

%% TEST case: giving the figure number in both forms at once is an error

figNum = 20004;
titleString = sprintf('TEST case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

leftLaneBoundary_XY = [0 1; 1 1; 2 1];
rightLaneBoundary_XY = [0 -1; 1 -1; 2 -1];
errorID = '';
try
    fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:calcLaneBoundingBox:figNumTwice'));

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% TEST case: each bad input gives its own error ID

figNum = 20005;
titleString = sprintf('TEST case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

goodBoundary = [0 1; 1 1; 2 1];
% Each row: the inputs, then the error ID expected
badCases = {
    {goodBoundary(:,1), goodBoundary},        'plotRoad:calcLaneBoundingBox:badLeftLaneBoundary';  % one column
    {[goodBoundary goodBoundary(:,1)], goodBoundary}, 'plotRoad:calcLaneBoundingBox:badLeftLaneBoundary'; % three columns
    {[goodBoundary; NaN NaN], goodBoundary},  'plotRoad:calcLaneBoundingBox:badLeftLaneBoundary';  % a NaN
    {'abc', goodBoundary},                    'plotRoad:calcLaneBoundingBox:badLeftLaneBoundary';  % not numbers
    {zeros(0,2), goodBoundary},               'plotRoad:calcLaneBoundingBox:badLeftLaneBoundary';  % no rows
    {goodBoundary, goodBoundary(:,1)},        'plotRoad:calcLaneBoundingBox:badRightLaneBoundary'; % one column
    {goodBoundary, [goodBoundary; NaN 0]},    'plotRoad:calcLaneBoundingBox:badRightLaneBoundary'; % a NaN
    {goodBoundary, {goodBoundary}},           'plotRoad:calcLaneBoundingBox:badRightLaneBoundary'; % a cell array
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_calcLaneBoundingBox(badCases{ith_case,1}{:}, 'FigNum', figNum);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end
assert(isempty(findall(groot,'Type','figure','Number',figNum)));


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

%% Basic example - NO FIGURE

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

% Create data
xData = linspace(-2,20,100)';
yData = 2*xData+4;
XYdata = [xData yData];
projectionDistance = []; % Use defaults

[leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), (-1));

% Test the function
boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, ([]));

% Does the boundingBoxPolyshape.Verticies have 2 columns?
assert(length(boundingBoxPolyshape.Vertices(1,:))== 2);

% Does boundingBoxPolyshape.Verticies have same number of rows?
assert(length(boundingBoxPolyshape.Vertices(:,1))==2*length(XYdata(:,1)));

% Does boundingBoxPolyshape.NumRegions have 1 region and 0 holes?
assert(1 == boundingBoxPolyshape.NumRegions)
assert(0 == boundingBoxPolyshape.NumHoles)

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic example - NO FIGURE

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

% Create data
xData = linspace(-2,20,100)';
yData = 2*xData+4;
XYdata = [xData yData];
projectionDistance = []; % Use defaults


[leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), (-1));

% Test the function
boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, (-1));

% Does the boundingBoxPolyshape.Verticies have 2 columns?
assert(length(boundingBoxPolyshape.Vertices(1,:))== 2);

% Does boundingBoxPolyshape.Verticies have same number of rows?
assert(length(boundingBoxPolyshape.Vertices(:,1))==2*length(XYdata(:,1)));

% Does boundingBoxPolyshape.NumRegions have 1 region and 0 holes?
assert(1 == boundingBoxPolyshape.NumRegions)
assert(0 == boundingBoxPolyshape.NumHoles)

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic example - NO FIGURE, FigNum=-1

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

xData = linspace(-2,20,100)';
XYdata = [xData 2*xData+4];
[leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, ([]), (-1));

% Test the function
boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, FigNum=-1);

% Same result as the normal mode, and no figure opened
assert(isequal(boundingBoxPolyshape.Vertices, ...
    fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY).Vertices));
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant

figNum = 80004;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum); close(figNum);

% Create data
xData = linspace(-2,20,100)';
yData = 2*xData+4;
XYdata = [xData yData];
projectionDistance = []; % Use defaults

% Test the function
[leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), (-1));

Niterations = 100;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations


    % Test the function
    boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, ([]));


end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;

for ith_test = 1:Niterations


    % Test the function
    boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, (-1));


end
fast_method = toc;

% Does the boundingBoxPolyshape.Verticies have 2 columns?
assert(length(boundingBoxPolyshape.Vertices(1,:))== 2);

% Does boundingBoxPolyshape.Verticies have same number of rows?
assert(length(boundingBoxPolyshape.Vertices(:,1))==2*length(XYdata(:,1)));

% Does boundingBoxPolyshape.NumRegions have 1 region and 0 holes?
assert(1 == boundingBoxPolyshape.NumRegions)
assert(0 == boundingBoxPolyshape.NumHoles)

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

    %% Should throw error because leftLaneBoundary_XY does not have 2 column of numbers

    figNum = 90001;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

    % Create data
    xData = linspace(-2,20,100)';
    yData = 2*xData+4;
    XYdata = [xData yData];
    projectionDistance = []; % Use defaults

    % Test the function
    [leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), (-1));

    % Test the function
    boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY(:,1), rightLaneBoundary_XY, (figNum));

    % Does the boundingBoxPolyshape.Verticies have 2 columns?
    assert(length(boundingBoxPolyshape.Vertices(1,:))== 2);

    % Does boundingBoxPolyshape.Verticies have same number of rows?
    assert(length(boundingBoxPolyshape.Vertices(:,1))==2*length(XYdata(:,1)));

    % Does boundingBoxPolyshape.NumRegions have 1 region and 0 holes?
    assert(1 == boundingBoxPolyshape.NumRegions)
    assert(0 == boundingBoxPolyshape.NumHoles)

    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));

end

% %% Speed test
% 
% % Create data
% xData = linspace(-2,20,100)';
% yData = 2*xData+4;
% XYdata = [xData yData];
% projectionDistance = []; % use default of 12 ft wide lane
% 
% [leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), (-1));
% 
% 
% 
% figNum=[];
% REPS=5;
% minTimeSlow=Inf;
% maxTimeSlow=-Inf;
% tic;
% 
% % Slow mode calculation - code copied from plotVehicleXYZ
% for i=1:REPS
%     tstart=tic;
%     boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, (figNum));
%     telapsed=toc(tstart);
%     minTimeSlow=min(telapsed,minTimeSlow);
%     maxTimeSlow=max(telapsed,maxTimeSlow);
% end
% averageTimeSlow=toc/REPS;
% % Slow mode END
% 
% % Fast Mode Calculation
% figNum = -1;
% minTimeFast = Inf;
% tic;
% for i=1:REPS
%     tstart = tic;
%     boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, (figNum));
%     telapsed = toc(tstart);
%     minTimeFast = min(telapsed,minTimeFast);
% end
% averageTimeFast = toc/REPS;
% % Fast mode END
% 
% % Display Console Comparison
% if 1==1
%     fprintf(1,'\n\nComparison of fcn_plotRoad_calcLaneBoundingBox without speed setting (slow) and with speed setting (fast):\n');
%     fprintf(1,'N repetitions: %.0d\n',REPS);
%     fprintf(1,'Slow mode average speed per call (seconds): %.5f\n',averageTimeSlow);
%     fprintf(1,'Slow mode fastest speed over all calls (seconds): %.5f\n',minTimeSlow);
%     fprintf(1,'Fast mode average speed per call (seconds): %.5f\n',averageTimeFast);
%     fprintf(1,'Fast mode fastest speed over all calls (seconds): %.5f\n',minTimeFast);
%     fprintf(1,'Average ratio of fast mode to slow mode (unitless): %.3f\n',averageTimeSlow/averageTimeFast);
%     fprintf(1,'Fastest ratio of fast mode to slow mode (unitless): %.3f\n',maxTimeSlow/minTimeFast);
% end
% %Assertion on averageTime NOTE: Due to the variance, there is a chance that
% %the assertion will fail.
% assert(averageTimeFast<2*averageTimeSlow);

