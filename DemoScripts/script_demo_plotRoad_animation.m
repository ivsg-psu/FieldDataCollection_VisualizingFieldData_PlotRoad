%% script_demo_plotRoad_animation
% Demo: animating road data. A vehicle's path, recorded at the PSU Test
% Track, is replayed four ways: a growing trail (fcn_plotRoad_animatePlot),
% a car outline that follows the path (fcn_plotRoad_calcRectangleXYZ), a
% comet with a fading tail (fcn_plotRoad_animateHandlesDataSlide), and
% rings spreading from a roadside radio (fcn_plotRoad_animateHandlesOnOff).
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_animation
%
% It shows its work in one figure, told in assertion-evidence style: each
% step's title is one claim, and the figure shows the evidence for it,
% here as a short animation. The subtitle, the data used, stays the same
% throughout. It prints nothing to the Command Window. The last step waits
% for a key press or a click in the figure, then closes the figure. Each
% step is explained, with a picture of its last frame, in
% Documents/Documentation_PlotRoad_DemoAnimation.md.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v1.0 (2026-12-06)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD6), from the animateHandlesOnOff,
%   % animateHandlesDataSlide, animatePlot and calcRectangleXYZ sections
%   % of script_demo_plotRoad

% TO-DO:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
% Seconds each step stays on screen (at least 2, so each can be read). Set
% secondsPerStep before running this script to change it for one run.
if ~exist('secondsPerStep','var')
    secondsPerStep = 2;
end
secondsPerFrame = 0.02;   % the pause between animation frames
pointsPerFrame = 5;       % the path advances this many points each frame
maxStepLength = 5;        % the data: a longer step between points counts as a gap, in meters
carLengthWidth = [4.8 1.9]; % step 3: the car outline, in meters
followHalfWidth = 25;     % step 3: half the width of the view that follows the car
cometLength = 8;          % step 4: points in the comet (its head and fading tail)
numberOfRings = 24;       % step 5: rings drawn around the roadside radio
ringSpacingOn = 8;        % step 5: every 8th ring is on at once
ringRadius = 150;         % step 5: radius of the outer ring, in meters

%% Check that this repo is set up
if ~exist('fcn_plotRoad_animatePlot','file') || ~exist('GPS','class')
    error('Run script_demo_plotRoad first, from the repo root: it puts this repo''s folders and libraries on the path.');
end

%% The data: a vehicle's path at the Test Track, in meters East and North
dataFile = fullfile(pwd,'Data','SampleCV2XData.mat');
if ~exist(dataFile,'file')
    error('Run this demo from the PlotRoad repo root: the file %s was not found.', dataFile);
end
loadedData = load(dataFile,'XYdata');
recordedXY = loadedData.XYdata(:,1:2);
% A point repeated exactly has no heading to the next one, so repeats are
% dropped first
recordedXY = recordedXY([true; any(diff(recordedXY,1,1) ~= 0, 2)], :);
% The recording has gaps (rows of NaN, and jumps where messages were
% missed), so the demo uses the longest unbroken stretch: no NaN, and no
% step longer than maxStepLength
stepLengths = sqrt(sum(diff(recordedXY,1,1).^2,2));
isGoodStep = [stepLengths < maxStepLength; false]; % NaN steps compare as false
runStarts = find(isGoodStep & ~[false; isGoodStep(1:end-1)]);
runEnds = find(isGoodStep & ~[isGoodStep(2:end); false]);
[~, longestRun] = max(runEnds - runStarts);
pathXY = recordedXY(runStarts(longestRun):runEnds(longestRun)+1, :);
numPoints = size(pathXY,1);
pathLength = sum(sqrt(sum(diff(pathXY,1,1).^2,2)));
% The heading at each point, for the car outline (radians from East)
pathHeadings = atan2(diff(pathXY(:,2)), diff(pathXY(:,1)));
pathHeadings = [pathHeadings; pathHeadings(end)];
frameIndices = 1:pointsPerFrame:numPoints;

% Step 5's roadside radio: placed at the Large Impact Pendulum, for
% illustration, converted to meters East and North with the GPS class
[baseLatitude, baseLongitude, baseAltitude] = fcn_INTERNAL_baseStation();
gpsObject = GPS(baseLatitude, baseLongitude, baseAltitude);
radioENU = gpsObject.WGSLLA2ENU(40.864488410607457, -77.830725795805066, baseAltitude);
radioXY = radioENU(1,1:2);

%% The figure, named with the menu option
if exist('demoMenuChoice','var')
    demoLabel = sprintf('Demo %s', demoMenuChoice);
    clear demoMenuChoice
else
    demoLabel = 'Demo';
end
goalText = 'Animating road data: ';
setupText = sprintf('Data: the longest unbroken stretch of a vehicle''s path at the Test Track, %.0f points over %.0f m, in meters East and North', ...
    numPoints, pathLength);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_plotRoad_animation', sprintf('%s: animating road data', demoLabel));
figNum = demoFigure.Number;
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
allXY = [pathXY; radioXY + ringRadius*[-1 -1; 1 1]];
dataRange = [min(allXY,[],1); max(allXY,[],1)];
dataMargin = 0.1*diff(dataRange,1,1);
fullLimits = [dataRange(:,1)' + [-1 1]*dataMargin(1), dataRange(:,2)' + [-1 1]*dataMargin(2)];

%% Step 1: the goal, with the whole path in light grey
plot(demoAxes, pathXY(:,1), pathXY(:,2), '-', 'Color', [0.85 0.85 0.85], 'LineWidth', 3);
fcn_INTERNAL_setView(demoAxes, fullLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText 'plotRoad replays recorded data in time order, so a ' ...
    'drive can be watched, not only seen as a line'], setupText, secondsPerStep);

%% Step 2: animatePlot draws the first k points, for k = 1, 2, 3, ...
% timeIndex 0 sets up the plot and returns its handle; each later call
% shows the points up to timeIndex. The data need three columns (the
% third, an intensity, is used only by 'plotXYI'), so a column of zeros
% is added.
clear trailFormat
trailFormat.Color = [0 0 0];
trailFormat.LineWidth = 2;
trailData = [pathXY zeros(numPoints,1)];
h_trail = fcn_plotRoad_animatePlot('plotXY', 0, [], trailData, trailFormat, [], figNum);
fcn_INTERNAL_setView(demoAxes, fullLimits);
stepTitle = [goalText sprintf(['fcn_plotRoad_animatePlot(''plotXY'', k, h, data, ...) shows the first ' ...
    'k points: called for k = 1 to %.0f, the trail grows as the vehicle drove'], numPoints)];
fcn_INTERNAL_setTitle(demoAxes, stepTitle, setupText);
for timeIndex = [frameIndices numPoints]
    fcn_plotRoad_animatePlot('plotXY', timeIndex, h_trail, trailData, trailFormat, [], figNum);
    drawnow;
    pause(secondsPerFrame);
end
fcn_INTERNAL_narrate(demoAxes, stepTitle, setupText, secondsPerStep);

%% Step 3: calcRectangleXYZ gives a car's outline at any point and heading
% figNum = -1: corners only, no plot. A view of 2*followHalfWidth meters
% follows the car.
set(h_trail, 'Visible', 'off');
carCorners = fcn_plotRoad_calcRectangleXYZ(pathXY(1,:), carLengthWidth, pathHeadings(1), [], -1);
h_car = fill(demoAxes, carCorners(:,1), carCorners(:,2), [0.85 0.1 0.1], 'EdgeColor', 'k', 'LineWidth', 1.5);
stepTitle = [goalText sprintf(['fcn_plotRoad_calcRectangleXYZ(center, [%.1f %.1f], heading, [], -1) gives ' ...
    'a car''s corners at each point; the view follows the car'], carLengthWidth)];
fcn_INTERNAL_setTitle(demoAxes, stepTitle, setupText);
for timeIndex = frameIndices
    carCorners = fcn_plotRoad_calcRectangleXYZ(pathXY(timeIndex,:), carLengthWidth, pathHeadings(timeIndex), [], -1);
    set(h_car, 'XData', carCorners(:,1), 'YData', carCorners(:,2));
    carCenter = pathXY(timeIndex,:);
    fcn_INTERNAL_setView(demoAxes, [carCenter(1) + [-1 1]*followHalfWidth, carCenter(2) + [-1 1]*followHalfWidth]);
    drawnow;
    pause(secondsPerFrame);
end
fcn_INTERNAL_narrate(demoAxes, stepTitle, setupText, secondsPerStep);

%% Step 4: animateHandlesDataSlide slides the data through styled handles
% cometLength handles, from small and pale (the tail) to large and dark
% (the head); the data slide through them, and each point passed leaves a
% light blue dot behind
delete(h_car);
cometColors = [linspace(0.8,0,cometLength)' linspace(0.8,0,cometLength)' ones(cometLength,1)];
h_comet = gobjects(cometLength,1);
for ith_handle = 1:cometLength
    h_comet(ith_handle) = plot(demoAxes, nan, nan, '.', 'Color', cometColors(ith_handle,:), ...
        'MarkerSize', 10 + 30*ith_handle/cometLength);
end
fcn_INTERNAL_setView(demoAxes, fullLimits);
stepTitle = [goalText sprintf(['fcn_plotRoad_animateHandlesDataSlide(k, handles, X, Y, color) slides ' ...
    'the data through %.0f styled handles: a comet with a fading tail, leaving dots behind'], cometLength)];
fcn_INTERNAL_setTitle(demoAxes, stepTitle, setupText);
cometData = pathXY(frameIndices,:);
for timeIndex = 1:numel(frameIndices)
    % The function takes the handles as numbers, so double() converts them
    fcn_plotRoad_animateHandlesDataSlide(timeIndex, double(h_comet), cometData(:,1), cometData(:,2), [0.6 0.8 1], figNum);
    fcn_INTERNAL_setView(demoAxes, fullLimits); % the function rescales the axes to the data
    drawnow;
    pause(secondsPerFrame);
end
fcn_INTERNAL_narrate(demoAxes, stepTitle, setupText, secondsPerStep);

%% Step 5: animateHandlesOnOff turns rings on and off, so they seem to move
% All the rings are drawn first, then hidden; the function turns on every
% ringSpacingOn-th ring, one step further out each call
ringAngles = linspace(0, 2*pi, 91);
ringRadii = linspace(ringRadius/numberOfRings, ringRadius, numberOfRings)';
ringX = radioXY(1) + ringRadii*cos(ringAngles);
ringY = radioXY(2) + ringRadii*sin(ringAngles);
ringColors = flipud(autumn(numberOfRings));
h_rings = gobjects(numberOfRings,1);
for ith_ring = 1:numberOfRings
    h_rings(ith_ring) = plot(demoAxes, nan, nan, '-', 'Color', ringColors(ith_ring,:), 'LineWidth', 2);
end
plot(demoAxes, radioXY(1), radioXY(2), 'p', 'MarkerSize', 16, 'MarkerFaceColor', [1 0.8 0], 'MarkerEdgeColor', 'k');
fcn_INTERNAL_setView(demoAxes, fullLimits);
stepTitle = [goalText sprintf(['fcn_plotRoad_animateHandlesOnOff(k, rings, X, Y, %.0f) shows every ' ...
    '%.0fth of %.0f rings, one step out each call: a signal seems to spread from a roadside radio'], ...
    ringSpacingOn, ringSpacingOn, numberOfRings)];
fcn_INTERNAL_setTitle(demoAxes, stepTitle, setupText);
for timeIndex = 1:3*ringSpacingOn
    fcn_plotRoad_animateHandlesOnOff(timeIndex, double(h_rings), ringX, ringY, ringSpacingOn, figNum);
    drawnow;
    pause(4*secondsPerFrame);
end
fcn_INTERNAL_narrate(demoAxes, stepTitle, setupText, secondsPerStep);

%% Step 6: the summary, then wait for the user
fcn_INTERNAL_narrate(demoAxes, [goalText 'animatePlot grows a trail; calcRectangleXYZ gives a car''s ' ...
    'outline; animateHandlesDataSlide and animateHandlesOnOff move styled handles'], ...
    'Press any key or click in this figure to end the demo and close the figure.', 0);
fcn_INTERNAL_waitForUser(demoFigure);


%% Functions follow
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   ______                _   _
%  |  ____|              | | (_)
%  | |__ _   _ _ __   ___| |_ _  ___  _ __  ___
%  |  __| | | | '_ \ / __| __| |/ _ \| '_ \/ __|
%  | |  | |_| | | | | (__| |_| | (_) | | | \__ \
%  |_|   \__,_|_| |_|\___|\__|_|\___/|_| |_|___/
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Functions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_baseStation
function [baseLatitude, baseLongitude, baseAltitude] = fcn_INTERNAL_baseStation()
% The Test Track base station (the ENU origin): the values the demo sets in
% its MATLABFLAG_PLOTROAD_REFERENCE_... flags, or the library's defaults
baseLatitude = str2double(getenv('MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE'));
baseLongitude = str2double(getenv('MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE'));
baseAltitude = str2double(getenv('MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE'));
if any(isnan([baseLatitude baseLongitude baseAltitude]))
    baseLatitude = 40.86368573;
    baseLongitude = -77.83592832;
    baseAltitude = 344.189;
end
end % Ends fcn_INTERNAL_baseStation

%% fcn_INTERNAL_setView
function fcn_INTERNAL_setView(demoAxes, axisLimits)
% The plotRoad functions set "axis equal" and may rescale, so the view is
% put back after each step: equal scale, these limits, a grid
set(demoAxes, 'DataAspectRatio', [1 1 1]);
set(demoAxes, 'XLim', axisLimits(1:2), 'YLim', axisLimits(3:4));
grid(demoAxes, 'on');
end % Ends fcn_INTERNAL_setView

%% fcn_INTERNAL_openDemoFigure
function demoFigure = fcn_INTERNAL_openDemoFigure(figureTag, figureName)
% One figure per demo: reuse this demo's figure if it is still open
% (copied as is from the Templates repo's demo scripts)
demoFigure = findobj(groot, 'Type', 'figure', 'Tag', figureTag);
if isempty(demoFigure)
    demoFigure = figure('Tag', figureTag);
else
    demoFigure = demoFigure(1);
    clf(demoFigure);
    if strcmp(demoFigure.Visible, 'on')
        figure(demoFigure); % bring it to the front
    end
end
set(demoFigure, 'Name', figureName, 'NumberTitle', 'off');
end % Ends fcn_INTERNAL_openDemoFigure

%% fcn_INTERNAL_setTitle
function fcn_INTERNAL_setTitle(demoAxes, assertionText, subtitleText)
% The step's claim (the assertion) is the title; the subtitle stays the
% same. The plotRoad functions set their own title and axis labels each
% time they plot, so this puts them back. Used before an animation runs.
title(demoAxes, fcn_INTERNAL_wrap(assertionText, 90), 'Interpreter', 'none');
subtitle(demoAxes, subtitleText, 'Interpreter', 'none');
xlabel(demoAxes, 'East of the base station [m]');
ylabel(demoAxes, 'North of the base station [m]');
end % Ends fcn_INTERNAL_setTitle

%% fcn_INTERNAL_narrate
function fcn_INTERNAL_narrate(demoAxes, assertionText, subtitleText, secondsToShow)
% Sets the step's title (above), then pauses, so the step can be read
% before the next one changes the figure
fcn_INTERNAL_setTitle(demoAxes, assertionText, subtitleText);
drawnow;
pause(secondsToShow);
end % Ends fcn_INTERNAL_narrate

%% fcn_INTERNAL_wrap
function wrappedLines = fcn_INTERNAL_wrap(longText, maxCharacters)
% Splits text into lines of at most maxCharacters, at spaces
words = strsplit(longText, ' ');
wrappedLines = words(1);
for ith_word = 2:numel(words)
    candidate = [wrappedLines{end} ' ' words{ith_word}];
    if length(candidate) <= maxCharacters
        wrappedLines{end} = candidate;
    else
        wrappedLines{end+1} = words{ith_word}; %#ok<AGROW>
    end
end
end % Ends fcn_INTERNAL_wrap

%% fcn_INTERNAL_waitForUser
function fcn_INTERNAL_waitForUser(demoFigure)
% Keeps the result on screen until a key press in the figure or a click,
% then closes the figure (B002, Q016 A). Closing the figure also ends the
% wait. With no one to press a key (matlab -batch, or a hidden figure),
% waits 5 s instead and leaves the figure open, so a test can check it.
if batchStartupOptionUsed || strcmp(demoFigure.Visible, 'off')
    pause(5);
    return
end
set(groot, 'CurrentFigure', demoFigure); % waitforbuttonpress watches this figure
try
    waitforbuttonpress;
catch
    % The figure was closed: that also ends the demo
end
if ishghandle(demoFigure)
    close(demoFigure);
end
end % Ends fcn_INTERNAL_waitForUser
