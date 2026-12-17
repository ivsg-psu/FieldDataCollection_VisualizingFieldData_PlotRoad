%% script_test_fcn_plotRoad_zoomToRegion
% This is a script to exercise the function: fcn_plotRoad_zoomToRegion
% This function was written on 2025_10_31 by Aneesh Batchu, abb6486@psu.edu


% REVISION HISTORY:
% 
% 2025_10_31 - Aneesh Batchu
% - Wrote the code originally
% 
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu
% - Changed variable naming for consistency
%    % * figNum to figNum
%    % * zoom_level to zoomLevel
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Each case keeps its figure's handle, and "Make sure plot opened up"
%   % looks for axes (or map axes) in that figure, as the test script v1.2
%   % of the IVSG template does, in place of checking gcf, which in hidden
%   % runs can jump to an earlier figure (template v1.6 move, W012)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10009 (the FigNum=
%   % form), TEST cases 20004 (both forms give the same zoom, in figures
%   % 20004 and 20005), 20006 (both forms at once is an error), 20007
%   % (each bad input gives its own error ID), and FAST case 80004
%   % (FigNum=-1)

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

%% DEMO case: Zoom into BRIDGE region by using default settings

figNum = 10001; 
titleString = sprintf('DEMO case: Zoom into BRIDGE region by using default settings');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Creates the plot with the focus on the test track, satellite view
fcn_plotRoad_plotLL(([]), ([]), (figNum));

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'Bridge';   % Test Region
zoomLevel = [];  % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');


% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% DEMO case: Zoom into PENDULUM region by using default settings

figNum = 10002; 
titleString = sprintf('DEMO case: Zoom into PENDULUM region by using default settings');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Creates the plot with the focus on the test track, satellite view
fcn_plotRoad_plotLL(([]), ([]), (figNum));

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'Pendulum';   % Test Region
zoomLevel = []; % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');


% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));


%% DEMO case: Zoom into VEHICLE DURABILITY COURSE region 

figNum = 10003; 
titleString = sprintf('DEMO case: Zoom into VEHICLE DURABILITY COURSE region');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Creates the plot with the focus on the test track, satellite view
fcn_plotRoad_plotLL(([]), ([]), (figNum));

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'VehicleDurabilityCourse';  % Test Region
zoomLevel = [];  % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');


% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));


%% DEMO case: Zoom into NOMINAL SITE region 

figNum = 10004; 
titleString = sprintf('DEMO case: Zoom into NOMINAL SITE region');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Creates the plot with the focus on the test track, satellite view
fcn_plotRoad_plotLL(([]), ([]), (figNum));

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'NominalSite';  % Test Region
zoomLevel = [];  % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');


% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% DEMO case: Zoom into VEGETATION SITE ONE region 

figNum = 10005; 
titleString = sprintf('DEMO case: Zoom into VEGETATION SITE ONE region ');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Creates the plot with the focus on the test track, satellite view
fcn_plotRoad_plotLL(([]), ([]), (figNum));

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'VegetationSiteOne';  % Test Region
zoomLevel = [];  % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');


% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% DEMO case: Zoom into VEGETATION SITE TWO region

figNum = 10006; 
titleString = sprintf('DEMO case: Zoom into VEGETATION SITE TWO region');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Creates the plot with the focus on the test track, satellite view
fcn_plotRoad_plotLL(([]), ([]), (figNum));

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'VegetationSiteTwo';  % Test Region
zoomLevel = [];  % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');


% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% DEMO case: Zoom into CRASH TEST COURSE region 

figNum = 10007; 
titleString = sprintf('DEMO case: Zoom into CRASH TEST COURSE region');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Creates the plot with the focus on the test track, satellite view
fcn_plotRoad_plotLL(([]), ([]), (figNum));

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'CrashTestCourse';  % Test Region
zoomLevel = [];  % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');


% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% DEMO case: Zoom into VEHICLE HANDLING AREA region 

figNum = 10008; 
titleString = sprintf('DEMO case: Zoom into VEHICLE HANDLING AREA region');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


% Creates the plot with the focus on the test track, satellite view
fcn_plotRoad_plotLL(([]), ([]), (figNum));

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'VehicleHandlingArea';  % Test Region
zoomLevel = [];  % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');


% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% DEMO case: Giving the figure number as FigNum=

figNum = 10009;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% Creates the plot with the focus on the test track, satellite view
fcn_plotRoad_plotLL([], [], FigNum=figNum);

% Zoom into region. 'TestTrack': the scenario; 'Bridge': the region in it;
% 18: the map zoom level; FigNum=figNum: the figure whose map is zoomed
% ([] for nothing, -1 for fast mode)
fcn_plotRoad_zoomToRegion('TestTrack', 'Bridge', 18, FigNum=figNum);

% Check results: the map in this figure is zoomed to level 18
mapAxes = findobj(figHandle,'Type','geoaxes');
assert(isequal(get(mapAxes(1),'ZoomLevel'), 18));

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

%% Test case: Zoom into PENDULUM region by adjusting the zoom level (19) (Default = 21)

figNum = 20001;
titleString = sprintf('Test case: Zoom into PENDULUM region by adjusting the zoom level (19) (Default = 21)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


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
plotFormat.MarkerSize = 20;
colorMapString = 'turbo';

% Reduce the colormap
Ncolors = 40;
colorMapMatrix = colormap(colorMapString);
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);

[~, ~]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (reducedColorMap), (figNum));


zoomScenario = 'Test Track';   % Test Scenario
zoomRegion = 'Pendulum';  % Test Region
zoomLevel = 19;  % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% Test case: zoomScenario and zoomRegion are not case senstive

figNum = 20002;
titleString = sprintf('Test case: zoomScenario and zoomRegion are not case senstive');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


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
plotFormat.MarkerSize = 20;
colorMapString = 'turbo';

% Reduce the colormap
Ncolors = 40;
colorMapMatrix = colormap(colorMapString);
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);

[~, ~]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (reducedColorMap), (figNum));


zoomScenario = 'TeStTrAck';   % Test Scenario
zoomRegion = 'PenDulUm';  % Test Region
zoomLevel = 19;  % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));


%% Test case: zoomScenario and zoomRegion can have any number of spaces

figNum = 20003;
titleString = sprintf('Test case: zoomScenario and zoomRegion can have any number of spaces');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);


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
plotFormat.MarkerSize = 20;
colorMapString = 'turbo';

% Reduce the colormap
Ncolors = 40;
colorMapMatrix = colormap(colorMapString);
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);

[~, ~]  = fcn_plotRoad_plotLLI(LLIdata, (plotFormat),  (reducedColorMap), (figNum));


zoomScenario = 'T est Trac k';   % Test Scenario
zoomRegion = 'Pe nd ulum';  % Test Region
zoomLevel = 19;  % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

title(sprintf('%s', titleString), 'Interpreter','none');

% Make sure plot opened up
assert(~isempty(findobj(figHandle,'Type','axes','-or','Type','geoaxes')));

%% Test case: the FigNum= form and the older 4th-input form give the same zoom

figNum = 20004;
titleString = sprintf('Test case: the FigNum= form and the 4th-input form give the same zoom');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandleOld = figure(figNum); clf(figHandleOld);
figHandleNew = figure(figNum+1); clf(figHandleNew);

% A map in each figure
fcn_plotRoad_plotLL([], [], figNum);
fcn_plotRoad_plotLL([], [], figNum+1);

% Old form, then new form
fcn_plotRoad_zoomToRegion('TestTrack', 'CrashTestCourse', 17, figNum);
fcn_plotRoad_zoomToRegion('TestTrack', 'CrashTestCourse', 17, FigNum=figNum+1);

% Check results: the same center and zoom level, each in its own figure.
% Figures are found by handle, not gcf (in hidden runs gcf can jump)
mapAxesOld = findobj(figHandleOld,'Type','geoaxes');
mapAxesNew = findobj(figHandleNew,'Type','geoaxes');
assert(isequal(get(mapAxesOld(1),'ZoomLevel'), 17) && isequal(get(mapAxesNew(1),'ZoomLevel'), 17));
assert(isequal(get(mapAxesOld(1),'MapCenter'), get(mapAxesNew(1),'MapCenter')));
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20006;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

errorID = '';
try
    fcn_plotRoad_zoomToRegion('TestTrack', 'Bridge', [], figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:zoomToRegion:figNumTwice'));

% Nothing was done
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20007;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {5, 'Pendulum'},                    'plotRoad:zoomToRegion:badZoomScenario';  % not text
    {"TestTrack", 'Pendulum'},          'plotRoad:zoomToRegion:badZoomScenario';  % a string, not a character array
    {'TestTrack', 66},                  'plotRoad:zoomToRegion:badZoomRegion';    % not text
    {'TestTrackPitt', 'Pendulum'},      'plotRoad:zoomToRegion:badZoomScenario';  % unknown scenario
    {'TestTrack', 'Moon'},              'plotRoad:zoomToRegion:badZoomRegion';    % unknown region
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_zoomToRegion(badCases{ith_case,1}{:}, [], 'FigNum', figNum);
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

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'Pendulum';   % Test Region
zoomLevel = []; % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), ([]))

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic example - NO FIGURE

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'Pendulum';   % Test Region
zoomLevel = []; % Zoom level

% Zoom into region
fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (-1))

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% Compare speeds of pre-calculation versus post-calculation versus a fast variant

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum); close(figNum);

zoomScenario = 'TestTrack';   % Test Scenario
zoomRegion = 'Pendulum';   % Test Region
zoomLevel = []; % Zoom level


Niterations = 100;

% Do calculation without pre-calculation
tic;
for ith_test = 1:Niterations

    % Zoom into region
    fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), ([]))

end
slow_method = toc;

% Do calculation with pre-calculation, FAST_MODE on
tic;

for ith_test = 1:Niterations

    % Zoom into region
    fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (-1))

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

%% Basic example - NO FIGURE, FigNum=-1

figNum = 80004;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

% Zoom into region, in fast mode
fcn_plotRoad_zoomToRegion('TestTrack', 'Pendulum', [], FigNum=-1);

% Make sure no figure opened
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

    %% Should throw error because zoomScenario is not a string

    figNum = 90001;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

    zoomScenario = 5;   % Test Scenario
    zoomRegion = 'Pendulum';   % Test Region
    zoomLevel = []; % Zoom level

    % Zoom into region
    fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));

   %% Should throw error because zoomRegion is not a string

    figNum = 90002;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

    zoomScenario = 'TestTrack';   % Test Scenario
    zoomRegion = 66;   % Test Region
    zoomLevel = []; % Zoom level

    % Zoom into region
    fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));

    %% Should throw error because TestTrackPitt does not exist in scenarios

    figNum = 90003;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

    zoomScenario = 'TestTrackPitt';   % Test Scenario
    zoomRegion = 'Pendulum';   % Test Region
    zoomLevel = []; % Zoom level

    % Zoom into region
    fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))

    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));


end
