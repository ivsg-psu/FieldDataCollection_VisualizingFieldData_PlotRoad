%% script_test_fcn_plotRoad_calcRectangleXYZ.m
% This is a script to exercise the function:
% fcn_plotRoad_calcRectangleXYZ.m


% REVISION HISTORY:
% 
% 2023_08_13 by S. Brennan, sbrennan@psu.edu
% - Start writing function by heavily modifying version from PlotTestTrack
% 
% 
% 2025_11_01 - Aneesh Batchu
% - Updated the script to the latest format
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10004 (the FigNum=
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

%% DEMO case: Basic rectangle, 2D

figNum = 10001; 
titleString = sprintf('DEMO case: Basic rectangle, 2D');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

centerPointXYZ = [0 0];
LWH = [4 2];
yawAngle = [];
centerOffsetLWH = [];

cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), (figNum));
title(sprintf('Example %.0d: Basic rectangle, 2D',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(figNum)));
assert(length(cornersXYZ(:,1))==5);
assert(length(cornersXYZ(1,:))==2);
assert(isequal(round(cornersXYZ,4),[...
    -2    -1
    2    -1
    2     1
    -2     1
    -2    -1]));


%% DEMO case: Basic 2D rectangle, moved location

figNum = 10002; 
titleString = sprintf('DEMO case: Basic 2D rectangle, moved location');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;


centerPointXYZ = [2 1];
LWH = [4 2];
yawAngle = [];
centerOffsetLWH = [];

cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), (figNum));
title(sprintf('Example %.0d: basic rectangle',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(figNum)));
assert(length(cornersXYZ(:,1))==5);
assert(length(cornersXYZ(1,:))==2);
assert(isequal(round(cornersXYZ,4),[...
    0     0
    4     0
    4     2
    0     2
    0     0]));

%% DEMO case: Basic 2D rectangle, moved and rotated

figNum = 10003; 
titleString = sprintf('DEMO case: Basic 2D rectangle, moved and rotated');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;


centerPointXYZ = [2 1];
LWH = [4 2];
yawAngle = 45*pi/180;
centerOffsetLWH = [];

cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), (figNum));
title(sprintf('Example %.0d: Basic 2D rectangle, moved and rotated',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(figNum)));
assert(length(cornersXYZ(:,1))==5);
assert(length(cornersXYZ(1,:))==2);
assert(isequal(round(cornersXYZ,4),[...
    1.2929   -1.1213
    4.1213    1.7071
    2.7071    3.1213
    -0.1213    0.2929
    1.2929   -1.1213]));

%% DEMO case: Giving the figure number as FigNum=

figNum = 10004;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Test the function. [2 1]: the [X Y] center; [4 2]: the [Length Width];
% 45*pi/180: the yaw angle in radians; []: no offset of the center;
% FigNum=figNum: the figure to plot into ([] for no plot, -1 for fast
% mode)
cornersXYZ = fcn_plotRoad_calcRectangleXYZ([2 1], [4 2], 45*pi/180, [], FigNum=figNum);

% Check results: the same corners as DEMO case 10003, plotted in this figure
assert(isequal(round(cornersXYZ,4),[...
    1.2929   -1.1213
    4.1213    1.7071
    2.7071    3.1213
    -0.1213    0.2929
    1.2929   -1.1213]));
thisFigure = findall(groot,'Type','figure','Number',figNum);
assert(numel(findall(thisFigure,'Type','line'))==1);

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

%% Test case: Basic 2D rectangle, moved and rotated and measured from back corner

figNum = 20001;
titleString = sprintf('Test case: Basic 2D rectangle, moved and rotated and measured from back corner');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

centerPointXYZ = [0 0];
LWH = [4 2];
yawAngle = 45*pi/180;
centerOffsetLWH = [2 1];

cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), (figNum));
title(sprintf('Example %.0d: Basic 2D rectangle, moved and rotated and measured from back corner',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(figNum)));
assert(length(cornersXYZ(:,1))==5);
assert(length(cornersXYZ(1,:))==2);
assert(isequal(round(cornersXYZ,4),[...
    0         0
    2.8284    2.8284
    1.4142    4.2426
    -1.4142    1.4142
    0         0]));


%% Test case: Basic 3D rectangle, moved and rotated and measured from back corner

figNum = 20002;
titleString = sprintf('Test case: Basic 3D rectangle, moved and rotated and measured from back corner');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

centerPointXYZ = [0 0 0];
LWH = [4 2 1];
yawAngle = 45*pi/180;
centerOffsetLWH = [2 1 0.5];

cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), (figNum));
title(sprintf('Example %.0d: Basic 3D rectangle, moved and rotated and measured from back corner',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(figNum)));
assert(length(cornersXYZ(:,1))==5*6);
assert(length(cornersXYZ(1,:))==3);
assert(isequal(round(cornersXYZ,4),[...
         0         0         0
   -1.4142    1.4142         0
    1.4142    4.2426         0
    2.8284    2.8284         0
         0         0         0
         0         0         0
         0         0    1.0000
   -1.4142    1.4142    1.0000
   -1.4142    1.4142         0
         0         0         0
         0         0         0
    2.8284    2.8284         0
    2.8284    2.8284    1.0000
         0         0    1.0000
         0         0         0
         0         0    1.0000
    2.8284    2.8284    1.0000
    1.4142    4.2426    1.0000
   -1.4142    1.4142    1.0000
         0         0    1.0000
    2.8284    2.8284    1.0000
    2.8284    2.8284         0
    1.4142    4.2426         0
    1.4142    4.2426    1.0000
    2.8284    2.8284    1.0000
    1.4142    4.2426    1.0000
   -1.4142    1.4142    1.0000
   -1.4142    1.4142         0
    1.4142    4.2426         0
    1.4142    4.2426    1.0000]));

%% Test case: the FigNum= form and the older 5th-input form give the same result

figNum = 20003;
titleString = sprintf('Test case: the FigNum= form and the 5th-input form give the same result');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Old form, then new form, each into its own figure
cornersOld = fcn_plotRoad_calcRectangleXYZ([0 0 0], [4 2 1], 30*pi/180, [2 1 0.5], figNum);
cornersNew = fcn_plotRoad_calcRectangleXYZ([0 0 0], [4 2 1], 30*pi/180, [2 1 0.5], FigNum=figNum+1);

% Check results: the same corners, and one line in each figure asked for.
% Figures are found by handle, not gcf (in hidden runs gcf can jump)
assert(isequal(cornersOld, cornersNew));
assert(numel(findall(findall(groot,'Type','figure','Number',figNum),'Type','line'))==1);
assert(numel(findall(findall(groot,'Type','figure','Number',figNum+1),'Type','line'))==1);
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20004;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

errorID = '';
try
    fcn_plotRoad_calcRectangleXYZ([0 0], [4 2], [], [], figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:calcRectangleXYZ:figNumTwice'));

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20005;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {0, [4 2]},                 'plotRoad:calcRectangleXYZ:badCenterPointXYZ';  % one number
    {[0 0 0 0], [4 2]},         'plotRoad:calcRectangleXYZ:badCenterPointXYZ';  % four numbers
    {[0 0; 1 1], [4 2]},        'plotRoad:calcRectangleXYZ:badCenterPointXYZ';  % two rows
    {[0 NaN], [4 2]},           'plotRoad:calcRectangleXYZ:badCenterPointXYZ';  % a NaN
    {'ab', [4 2]},              'plotRoad:calcRectangleXYZ:badCenterPointXYZ';  % not numbers
    {[0 0], 4},                 'plotRoad:calcRectangleXYZ:badLWH';             % one number
    {[0 0], [4; 2]},            'plotRoad:calcRectangleXYZ:badLWH';             % a column
    {[0 0], [4 NaN]},           'plotRoad:calcRectangleXYZ:badLWH';             % a NaN
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_calcRectangleXYZ(badCases{ith_case,1}{:}, [], [], 'FigNum', figNum);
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

%% Basic example - NO FIGURE

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

centerPointXYZ = [0 0];
LWH = [4 2];
yawAngle = [];
centerOffsetLWH = [];

cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), ([]));

% Check results
assert(length(cornersXYZ(:,1))==5);
assert(length(cornersXYZ(1,:))==2);
assert(isequal(round(cornersXYZ,4),[...
    -2    -1
    2    -1
    2     1
    -2     1
    -2    -1]));


% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic example - NO FIGURE

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

centerPointXYZ = [0 0];
LWH = [4 2];
yawAngle = [];
centerOffsetLWH = [];

cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), (-1));

% Check results
assert(length(cornersXYZ(:,1))==5);
assert(length(cornersXYZ(1,:))==2);
assert(isequal(round(cornersXYZ,4),[...
    -2    -1
    2    -1
    2     1
    -2     1
    -2    -1]));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Basic example - NO FIGURE, FigNum=-1

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);
close all;

cornersXYZ = fcn_plotRoad_calcRectangleXYZ([0 0], [4 2], [], [], FigNum=-1);

% Check results: the same corners, and no figure opened
assert(isequal(round(cornersXYZ,4),[...
    -2    -1
    2    -1
    2     1
    -2     1
    -2    -1]));
assert(isempty(findall(groot,'Type','figure')));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant

figNum = 80004;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum); close(figNum);

centerPointXYZ = [0 0];
LWH = [4 2];
yawAngle = [];
centerOffsetLWH = [];

Niterations = 100;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations

    cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), ([]));

end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;

for ith_test = 1:Niterations


    cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), (-1));

end
fast_method = toc;

% Check results
assert(length(cornersXYZ(:,1))==5);
assert(length(cornersXYZ(1,:))==2);
assert(isequal(round(cornersXYZ,4),[...
    -2    -1
    2    -1
    2     1
    -2     1
    -2    -1]));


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

    %% Should throw error because centerPointXYZ must have at least 2 columns

    figNum = 90001;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

    centerPointXYZ = [0 0];
    LWH = [4 2];
    yawAngle = [];
    centerOffsetLWH = [];

    cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ(:,1), LWH, (yawAngle), (centerOffsetLWH), (figNum));
    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));
end
% %% Testing speed mode
% 
% centerPointXYZ = [0 0];
% LWH = [4 2];
% yawAngle = 45*pi/180;
% centerOffsetLWH = [2 1];
% 
% 
% % Speed Test Calculation
% figNum=[];
% REPS=5; minTimeSlow=Inf;
% tic;
% 
% % Slow mode calculation - code copied from plotVehicleXYZ
% for i=1:REPS
%     tstart=tic;
%     cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), (figNum));
%     telapsed=toc(tstart);
%     minTimeSlow=min(telapsed,minTimeSlow);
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
%     cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), (figNum));
%     telapsed = toc(tstart);
%     minTimeFast = min(telapsed,minTimeFast);
% end
% averageTimeFast = toc/REPS;
% 
% % Display Console Comparison
% if 1==1
%     fprintf(1,'\n\nComparison of fcn_plotRoad_calcRectangleXYZ without speed setting (slow) and with speed setting (fast):\n');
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
% diff = averageTimeFast*10000 - averageTimeSlow*10000;
