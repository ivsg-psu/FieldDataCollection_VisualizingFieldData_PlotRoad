%% script_demo_plotRoad_lanes
% Demo: lanes from a path. A vehicle's path, recorded at the PSU Test
% Track, is taken as the center of its lane; fcn_plotRoad_calcLaneBoundaries
% finds the lane's left and right edges, and fcn_plotRoad_calcLaneBoundingBox
% joins them into one polygon (a polyshape) covering the lane.
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_lanes
%
% It shows its work in one figure, told in assertion-evidence style: each
% step's title is one claim, and the figure shows the evidence for it. The
% subtitle, the data used, stays the same throughout. It prints nothing to
% the Command Window. The last step waits for a key press or a click in
% the figure, then closes the figure. Each step is explained, with its
% picture, in Documents/Documentation_PlotRoad_DemoLanes.md.
%
% Both functions are called with figNum = -1 (no plot of their own, no
% input checks): each clears the figure it is given, so the demo draws
% their results itself, in its one figure.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v1.0 (2026-12-06)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD5), from the calcLaneBoundaries and
%   % calcLaneBoundingBox sections of script_demo_plotRoad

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
zoomHalfWidth = 20;          % steps 3 to 5: half the width of the zoomed view, in meters
wideLeftDistance = 3*12/2/3.281; % step 4: 18 ft to the left, in meters (this lane and the next)
maxStepLength = 5;           % the data: a longer step between points counts as a gap, in meters

%% Check that this repo is set up
if ~exist('fcn_plotRoad_calcLaneBoundaries','file')
    error('Run script_demo_plotRoad first, from the repo root: it puts this repo''s folders on the path.');
end

%% The data: a vehicle's path at the Test Track, in meters East and North
dataFile = fullfile(pwd,'Data','SampleCV2XData.mat');
if ~exist(dataFile,'file')
    error('Run this demo from the PlotRoad repo root: the file %s was not found.', dataFile);
end
loadedData = load(dataFile,'XYdata');
recordedXY = loadedData.XYdata(:,1:2);
% A point repeated exactly has no direction to the next one, so repeats
% are dropped first
recordedXY = recordedXY([true; any(diff(recordedXY,1,1) ~= 0, 2)], :);
% The recording has gaps (rows of NaN, and jumps where messages were
% missed), and a lane polygon across a gap would cut across the track. So
% the demo uses the longest unbroken stretch: no NaN, and no step longer
% than maxStepLength.
stepLengths = sqrt(sum(diff(recordedXY,1,1).^2,2));
isGoodStep = [stepLengths < maxStepLength; false]; % NaN steps compare as false
runStarts = find(isGoodStep & ~[false; isGoodStep(1:end-1)]);
runEnds = find(isGoodStep & ~[isGoodStep(2:end); false]);
[~, longestRun] = max(runEnds - runStarts);
pathXY = recordedXY(runStarts(longestRun):runEnds(longestRun)+1, :);
numPoints = size(pathXY,1);
pathLength = sum(sqrt(sum(diff(pathXY,1,1).^2,2)));

%% The lane, computed before the figure opens (the functions do not plot)
% Default projection: 6 ft (1.83 m) to each side, a standard 12-ft lane
[leftEdgeXY, rightEdgeXY] = fcn_plotRoad_calcLaneBoundaries(pathXY, [], -1);
defaultHalfWidth = mean(sqrt(sum((leftEdgeXY - pathXY).^2,2)));
% A [left right] pair: right distances are negative (left is positive)
[wideLeftXY, ~] = fcn_plotRoad_calcLaneBoundaries(pathXY, [wideLeftDistance -defaultHalfWidth], -1);
% The lane as one polygon
lanePolygon = fcn_plotRoad_calcLaneBoundingBox(leftEdgeXY, rightEdgeXY, -1);

%% The figure, named with the menu option
if exist('demoMenuChoice','var')
    demoLabel = sprintf('Demo %s', demoMenuChoice);
    clear demoMenuChoice
else
    demoLabel = 'Demo';
end
goalText = 'Lanes from a path: ';
setupText = sprintf('Data: the longest unbroken stretch of a vehicle''s path at the Test Track, %.0f points over %.0f m, in meters East and North', ...
    numPoints, pathLength);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_plotRoad_lanes', sprintf('%s: lanes from a path', demoLabel));
figNum = demoFigure.Number;
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
dataRange = [min(pathXY,[],1); max(pathXY,[],1)];
dataMargin = 0.1*diff(dataRange,1,1);
fullLimits = [dataRange(:,1)' + [-1 1]*dataMargin(1), dataRange(:,2)' + [-1 1]*dataMargin(2)];
% The zoomed view: centered on the middle point of the stretch
zoomCenter = pathXY(round(numPoints/2),:);
zoomLimits = [zoomCenter(1) + [-1 1]*zoomHalfWidth, zoomCenter(2) + [-1 1]*zoomHalfWidth];

%% Step 1: the goal
fcn_INTERNAL_setView(demoAxes, fullLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText 'taking a recorded path as the center of a lane, ' ...
    'plotRoad finds the lane''s edges and the area it covers'], setupText, secondsPerStep);

%% Step 2: the path is taken as the lane's center
h_path = fcn_plotRoad_plotXY(pathXY, 'k.', figNum);
set(h_path, 'DisplayName', 'the vehicle''s path (lane center)');
legend(demoAxes, h_path, 'Location', 'northwest');
fcn_INTERNAL_setView(demoAxes, fullLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['the vehicle''s path, %.0f points, is taken as the center ' ...
    'of its lane; at this scale a 12-ft lane is thinner than the line'], numPoints)], setupText, secondsPerStep);

%% Step 3: zoomed in, the default edges are 1.83 m (6 ft) to each side
h_left = fcn_plotRoad_plotXY(leftEdgeXY, 'b-', figNum);
h_right = fcn_plotRoad_plotXY(rightEdgeXY, 'r-', figNum);
set(h_left, 'DisplayName', 'left edge', 'LineWidth', 2);
set(h_right, 'DisplayName', 'right edge', 'LineWidth', 2);
legend(demoAxes, [h_path h_left h_right], 'Location', 'northwest');
fcn_INTERNAL_setView(demoAxes, zoomLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['zoomed in to %.0f m across: by default, ' ...
    'fcn_plotRoad_calcLaneBoundaries(path) puts the edges %.2f m (6 ft) to each side, a 12-ft lane'], ...
    2*zoomHalfWidth, defaultHalfWidth)], setupText, secondsPerStep);

%% Step 4: a [left right] pair of distances can differ
h_wideLeft = fcn_plotRoad_plotXY(wideLeftXY, 'c--', figNum);
set(h_wideLeft, 'DisplayName', sprintf('left edge at [%.2f %.2f] m', wideLeftDistance, -defaultHalfWidth), 'LineWidth', 2);
legend(demoAxes, [h_path h_left h_right h_wideLeft], 'Location', 'northwest');
fcn_INTERNAL_setView(demoAxes, zoomLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['a [left right] pair can differ (right is negative): ' ...
    '[%.2f %.2f] m reaches across the next lane on the left as well (cyan dashes)'], wideLeftDistance, -defaultHalfWidth)], ...
    setupText, secondsPerStep);

%% Step 5: calcLaneBoundingBox joins the two edges into one polygon
set(h_wideLeft, 'Visible', 'off');
h_lane = plot(demoAxes, lanePolygon, 'FaceColor', [0.3 0.8 0.3], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
set(h_lane, 'DisplayName', 'the lane polygon (polyshape)');
legend(demoAxes, [h_path h_left h_right h_lane], 'Location', 'northwest');
fcn_INTERNAL_setView(demoAxes, zoomLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['fcn_plotRoad_calcLaneBoundingBox(left, right) joins the ' ...
    'edges into one polygon: its area, %.0f square meters, is close to the path length times the lane width, %.0f'], ...
    area(lanePolygon), pathLength*2*defaultHalfWidth)], setupText, secondsPerStep);

%% Step 6: the summary, then wait for the user
fcn_INTERNAL_setView(demoAxes, fullLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText 'calcLaneBoundaries puts edges at set distances from a path; ' ...
    'calcLaneBoundingBox turns them into a polygon, e.g. to test whether a point is in the lane'], ...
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

%% fcn_INTERNAL_narrate
function fcn_INTERNAL_narrate(demoAxes, assertionText, subtitleText, secondsToShow)
% The step's claim (the assertion) is the title; the subtitle stays the
% same. The plotRoad functions set their own title and axis labels each
% time they plot, so this puts them back after every step. Then a pause,
% so the step can be read before the next one changes the figure.
title(demoAxes, fcn_INTERNAL_wrap(assertionText, 90), 'Interpreter', 'none');
subtitle(demoAxes, subtitleText, 'Interpreter', 'none');
xlabel(demoAxes, 'East of the base station [m]');
ylabel(demoAxes, 'North of the base station [m]');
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
