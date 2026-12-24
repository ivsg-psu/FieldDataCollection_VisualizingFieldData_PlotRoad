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
% To open it at a chosen panel (as its explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 3; script_demo_plotRoad_lanes
%
% It shows its work as panels in one figure, played by
% fcn_plotRoad_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. It prints nothing to the Command Window. It ends when the reader
% presses Close (or q, or Escape) or closes the figure. Each panel is
% explained in Documents/Documentation_PlotRoad_DemoExplanation_lanes.md.
%
% Both lane functions are called with figNum = -1 (no plot of their own,
% no input checks): each clears the figure it is given, so the demo
% computes their results first and draws them itself, in its one figure.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.0 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD5), from the calcLaneBoundaries and
%   % calcLaneBoundingBox sections of script_demo_plotRoad
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0 (template v1.6; PlotRoad W023, D018): the demo is a
%   % list of panels played by fcn_plotRoad_demoPanels. Results are
%   % computed first; each panel redraws the scene from scratch up to its
%   % stage, so the reader can pause, step back and forward;
%   % demoStartPanel opens it at a chosen panel. The helper functions
%   % setView, openDemoFigure, narrate, wrap and waitForUser are gone.
%   % The setup panel marks, with a dashed box, where the next panels zoom
%   % in; the zoomed view has the same shape as the whole-lap view, so the
%   % plot box keeps its size.
% - Each panel's narration starts with its panel number as the
%   % navigator counts it ("Panel 1 (goal):", "Panel 4:", "Panel 7
%   % (summary):"), in place of Goal / Setup / Step k / Summary, which
%   % did not match "Panel n of N" (Sean, T005; bug B004, D022)
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Each panel clears the plot's title itself, since the newer navigator
%   % no longer erases it (W038)

% TO-DO:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 3;              % how long each panel shows while playing
zoomWidth = 40;                  % panels 3 to 5: the width of the zoomed view, in meters
wideLeftDistance = 3*12/2/3.281; % panel 4: 18 ft to the left, in meters (this lane and the next)

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_plotRoad_calcLaneBoundaries','file') || ~exist('fcn_plotRoad_demoPanels','file')
    error('Run script_demo_plotRoad first, from the repo root: it puts this repo''s folders on the path.');
end

%% The goal, and the panel to start at
% The menu sets demoMenuChoice just before it runs this script, so the
% figure carries the option's number. A reader (or an explanation file)
% may set demoStartPanel to open the demo at that panel.
if exist('demoMenuChoice','var')
    demoLabel = sprintf('Demo %s', demoMenuChoice);
    clear demoMenuChoice
else
    demoLabel = 'Demo';
end
goalText = sprintf('%s: a lane from a recorded path, its edges and the area it covers', demoLabel);
if exist('demoStartPanel','var')
    startPanel = demoStartPanel;
    clear demoStartPanel
else
    startPanel = 1;
end

%% The work: every result the panels show, computed first
% The data: a vehicle's path at the Test Track, in ENU coordinates: meters
% East (X) and North (Y) of the Test Track base station
dataFile = fullfile(pwd,'Data','SampleCV2XData.mat');
if ~exist(dataFile,'file')
    error('Run this demo from the PlotRoad repo root: the file %s was not found.', dataFile);
end
loadedData = load(dataFile,'XYdata');
recordedXY = loadedData.XYdata(:,1:2);
% Two clean-ups (Q021 A): rows of NaN (gaps in the recording) are dropped,
% so the path joins straight across each gap; then points repeated
% exactly are dropped, since a repeated point has no direction to the
% next one, and the lane edges there would be NaN
pathXY = recordedXY(all(~isnan(recordedXY),2), :);
pathXY = pathXY([true; any(diff(pathXY,1,1) ~= 0, 2)], :);
numPoints = size(pathXY,1);
pathLength = sum(sqrt(sum(diff(pathXY,1,1).^2,2)));

% The lane edges. Default projection: 6 ft (1.83 m) to each side, a
% standard 12-ft lane. The last input, -1, means: no plot of its own.
[leftEdgeXY, rightEdgeXY] = fcn_plotRoad_calcLaneBoundaries(pathXY, [], -1);
defaultHalfWidth = mean(sqrt(sum((leftEdgeXY - pathXY).^2,2)));
% A [left right] pair: right distances are negative (left is positive)
[wideLeftXY, ~] = fcn_plotRoad_calcLaneBoundaries(pathXY, [wideLeftDistance -defaultHalfWidth], -1);
% The lane as one polygon, and the check that it covers the lane: its
% area against the path's length times the lane's width
lanePolygon = fcn_plotRoad_calcLaneBoundingBox(leftEdgeXY, rightEdgeXY, -1);
laneArea = area(lanePolygon);
expectedArea = pathLength*2*defaultHalfWidth;

% The two views. The whole lap: the path's range, 10% larger. The zoomed
% view: zoomWidth meters across, centered on the path's middle point (on
% the west curve), with the same shape (height over width) as the whole
% lap, so the plot box is the same size in both views.
dataRange = [min(pathXY,[],1); max(pathXY,[],1)];
dataMargin = 0.1*diff(dataRange,1,1);
fullXLimits = dataRange(:,1)' + [-1 1]*dataMargin(1);
fullYLimits = dataRange(:,2)' + [-1 1]*dataMargin(2);
viewShape = diff(fullYLimits)/diff(fullXLimits);
zoomCenter = pathXY(round(numPoints/2),:);
zoomXLimits = zoomCenter(1) + [-1 1]*zoomWidth/2;
zoomYLimits = zoomCenter(2) + [-1 1]*zoomWidth*viewShape/2;

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.LeftEdgeXY = leftEdgeXY;
sceneData.RightEdgeXY = rightEdgeXY;
sceneData.WideLeftXY = wideLeftXY;
sceneData.WideLeftDistance = wideLeftDistance;
sceneData.DefaultHalfWidth = defaultHalfWidth;
sceneData.LanePolygon = lanePolygon;
sceneData.FullXLimits = fullXLimits;
sceneData.FullYLimits = fullYLimits;
sceneData.ZoomXLimits = zoomXLimits;
sceneData.ZoomYLimits = zoomYLimits;

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
    fcn_INTERNAL_makePanel({'Panel 1 (goal): take a recorded path as the center of a lane, and find the lane''s edges and the area it covers'}, ...
    1, secondsPerStep, drawStage(1)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): a vehicle''s path at the Test Track, one lap, %.0f points over %.0f m, is taken as the center of its lane.', numPoints, pathLength); ...
    'At this scale a 12-ft lane is thinner than the line, so the next panels zoom in to the dashed box.'}, ...
    1, secondsPerStep, drawStage(2)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 3: zoomed in to %.0f m across, on the west curve. By default, fcn_plotRoad_calcLaneBoundaries(path)', zoomWidth); ...
    sprintf('puts the edges %.2f m (6 ft) to each side, at right angles to the path: a 12-ft lane.', defaultHalfWidth); ...
    'Left is the driver''s left: the vehicle drives south here, so its left edge is to the east.'}, ...
    1, secondsPerStep, drawStage(3)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 4: a [left right] pair of distances can differ (right is negative): [%.2f %.2f] m', wideLeftDistance, -defaultHalfWidth); ...
    'reaches across the next lane on the left as well (cyan dashes).'}, ...
    1, secondsPerStep, drawStage(4)); ...
    fcn_INTERNAL_makePanel({'Panel 5: fcn_plotRoad_calcLaneBoundingBox(left, right) joins the two edges into one polygon (a polyshape).'; ...
    sprintf('Its area, %.0f square meters, is close to the path''s length times the lane''s width, %.0f: it covers the lane.', laneArea, expectedArea)}, ...
    1, secondsPerStep, drawStage(5)); ...
    fcn_INTERNAL_makePanel({'Panel 6 (summary): calcLaneBoundaries puts edges at set distances from a path;'; ...
    'calcLaneBoundingBox joins them into one polygon covering the lane.'; ...
    'Notice: the polygon can test whether a point is in the lane, with isinterior(lanePolygon, x, y).'; ...
    ['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
    1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_plotRoad_demoPanels(panels, Goal=goalText, FigureTag='script_demo_plotRoad_lanes', StartPanel=startPanel);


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

%% fcn_INTERNAL_makePanel
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction)
% One panel, with the fields fcn_plotRoad_demoPanels reads
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, ~)
% Draws the scene up to a stage into cleared axes: 1 the goal (empty
% axes, whole lap), 2 the path and the box the next panels zoom into,
% 3 zoomed, the default edges, 4 a wider left edge, 5 the lane polygon,
% 6 the summary (the whole lap again).
stepLines = {};
demoFigure = ancestor(demoAxes, 'figure');
% The plotRoad functions take a figure number and draw into that figure's
% current axes, so the demo's axes are made current first
set(demoFigure, 'CurrentAxes', demoAxes);
figNum = demoFigure.Number;

legendHandles = [];
if stage >= 5
    % The lane polygon, drawn first so the lines show on top of it
    h_lane = plot(demoAxes, sceneData.LanePolygon, 'FaceColor', [0.3 0.8 0.3], 'FaceAlpha', 0.4, 'EdgeColor', 'none');
    set(h_lane, 'DisplayName', 'the lane polygon (polyshape)');
end
if stage >= 2
    % The vehicle's path, taken as the lane's center
    h_path = fcn_plotRoad_plotXY(sceneData.PathXY, 'k.', figNum);
    set(h_path, 'DisplayName', 'the vehicle''s path (lane center)');
    legendHandles = h_path;
end
if stage == 2
    % The box the next panels zoom into
    boxX = sceneData.ZoomXLimits([1 2 2 1 1]);
    boxY = sceneData.ZoomYLimits([1 1 2 2 1]);
    h_box = plot(demoAxes, boxX, boxY, 'm--', 'LineWidth', 1.5, 'DisplayName', 'where panels 3 to 5 zoom in');
    legendHandles = [legendHandles h_box];
end
if stage >= 3
    % The default edges, 6 ft to each side
    h_left = fcn_plotRoad_plotXY(sceneData.LeftEdgeXY, 'b-', figNum);
    h_right = fcn_plotRoad_plotXY(sceneData.RightEdgeXY, 'r-', figNum);
    set(h_left, 'DisplayName', 'left edge', 'LineWidth', 2);
    set(h_right, 'DisplayName', 'right edge', 'LineWidth', 2);
    legendHandles = [legendHandles h_left h_right];
end
if stage == 4
    % A wider left edge, from a [left right] pair of distances
    h_wideLeft = fcn_plotRoad_plotXY(sceneData.WideLeftXY, 'c--', figNum);
    set(h_wideLeft, 'LineWidth', 2, 'DisplayName', ...
        sprintf('left edge at [%.2f %.2f] m', sceneData.WideLeftDistance, -sceneData.DefaultHalfWidth));
    legendHandles = [legendHandles h_wideLeft];
end
if stage >= 5
    legendHandles = [legendHandles h_lane];
end

% The view: the whole lap, or zoomed in on the west curve. Both have the
% same shape, so the plot box keeps its size. The labels are set after
% the plotRoad calls, which set their own title and labels each time.
if stage >= 3 && stage <= 5
    xLimits = sceneData.ZoomXLimits;
    yLimits = sceneData.ZoomYLimits;
else
    xLimits = sceneData.FullXLimits;
    yLimits = sceneData.FullYLimits;
end
title(demoAxes, ''); % none: the narration says what each panel shows
grid(demoAxes, 'on');
axis(demoAxes, 'equal');
xlim(demoAxes, xLimits);
ylim(demoAxes, yLimits);
xlabel(demoAxes, 'East of the base station [m]');
ylabel(demoAxes, 'North of the base station [m]');
if ~isempty(legendHandles)
    legend(demoAxes, legendHandles); % fcn_plotRoad_demoPanels places it under the plot, centered
end
end % Ends fcn_INTERNAL_drawScene
