%% script_demo_plotRoad_pointsXY
% Demo: plotting XY points. The centerline of the PSU Test Track is drawn
% with fcn_plotRoad_plotXY, colored by an intensity with
% fcn_plotRoad_plotXYI, then shown with fewer colors using
% fcn_plotRoad_reduceColorMap.
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_pointsXY
% To open it at a chosen panel (as its explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 4; script_demo_plotRoad_pointsXY
%
% It shows its work as panels in one figure, played by
% fcn_plotRoad_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. It prints nothing to the Command Window. It ends when the reader
% presses Close (or q, or Escape) or closes the figure. Each panel is
% explained in Documents/Documentation_PlotRoad_DemoExplanation_pointsXY.md.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.0 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD1), from the plotXY, plotXYI and
%   % reduceColorMap sections of script_demo_plotRoad, in the
%   % assertion-evidence style of VDClass's demos
%   % * A key press or a click at the end closes the figure (B002, Sean's
%   %   % Q016 A, 2026-12-10); with no one at the keyboard it stays open
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0 (template v1.6; PlotRoad W023, D018): the demo is a
%   % list of panels played by fcn_plotRoad_demoPanels. Results are
%   % computed first; each panel redraws the scene from scratch up to its
%   % stage, so the reader can pause, step back and forward;
%   % demoStartPanel opens it at a chosen panel. The helper functions
%   % openDemoFigure, narrate, wrap and waitForUser are gone. A setup
%   % panel shows the base station, the origin of every XY value.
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
% - Maybe a last step showing the same data in latitude-longitude, once
%   % the other demos are built (Sean's T001 note, 2026-12-10 15:47)


%% Settings for this demo
secondsPerStep = 3;  % how long each panel shows while playing
numberOfBands = 5;   % colors kept by fcn_plotRoad_reduceColorMap

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_plotRoad_plotXY','file') || ~exist('fcn_plotRoad_demoPanels','file')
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
goalText = sprintf('%s: plot road data in meters, one call per data set', demoLabel);
if exist('demoStartPanel','var')
    startPanel = demoStartPanel;
    clear demoStartPanel
else
    startPanel = 1;
end

%% The work: every result the panels show, computed first
% The data: the Test Track centerline, in ENU coordinates: meters East (X)
% and North (Y) of the Test Track base station. Rows of NaN, if any,
% separate pieces of the line.
centerlineFile = fullfile(pwd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if ~exist(centerlineFile,'file')
    error('Run this demo from the PlotRoad repo root: the file %s was not found.', centerlineFile);
end
loadedData = load(centerlineFile,'XY_data');
centerlineXY = loadedData.XY_data(:,1:2);
numPoints = sum(all(~isnan(centerlineXY),2));

% The intensity: each point's distance from the base station, which is the
% ENU origin (computed here, not measured)
distanceFromBase = sqrt(sum(centerlineXY.^2,2));

% The colormaps: a full one, and the same with only a few colors kept
% (the last input, -1, means: no plot of its own, fast mode). plotXYI
% makes one plot per color, so the full map has 32 colors, not 256: each
% panel is redrawn from scratch, and 256 colors took about 7 s to draw
% (measured 2026-12-17, hidden), 32 about 1 s.
fullColorMap = turbo(32);
reducedColorMap = fcn_plotRoad_reduceColorMap(fullColorMap, numberOfBands, -1);

% Limits fixed from the data and the base station, 10% larger, so every
% panel has the same view
dataRange = [min([centerlineXY; 0 0],[],1); max([centerlineXY; 0 0],[],1)];
dataMargin = 0.1*diff(dataRange,1,1);

% What the drawing function needs, in one structure
sceneData.CenterlineXY = centerlineXY;
sceneData.DistanceFromBase = distanceFromBase;
sceneData.FullColorMap = fullColorMap;
sceneData.ReducedColorMap = reducedColorMap;
sceneData.XLimits = dataRange(:,1)' + [-1 1]*dataMargin(1);
sceneData.YLimits = dataRange(:,2)' + [-1 1]*dataMargin(2);

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
    fcn_INTERNAL_makePanel({'Panel 1 (goal): draw road data, in meters, with one plotRoad call per data set, and color it by a value'}, ...
    1, secondsPerStep, drawStage(1)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): the Test Track centerline, %.0f points, in meters East (X) and North (Y) of the base station (+).', numPoints); ...
    'The base station is the origin of every XY value in PlotRoad.'}, ...
    1, secondsPerStep, drawStage(2)); ...
    fcn_INTERNAL_makePanel({'Panel 3: one call, fcn_plotRoad_plotXY(XY, ''k.'', figNum), draws every point of the centerline.'; ...
    'The second input is the format, a string as in plot().'}, ...
    1, secondsPerStep, drawStage(3)); ...
    fcn_INTERNAL_makePanel({'Panel 4: the format can also be a color [R G B], or a structure of any line property:'; ...
    'here Color, LineStyle, LineWidth and Marker make a thick green line on the first quarter of the points.'}, ...
    1, secondsPerStep, drawStage(4)); ...
    fcn_INTERNAL_makePanel({'Panel 5: fcn_plotRoad_plotXYI([X Y I], format, colormap, figNum) colors each point by a third column, I:'; ...
    'here, its distance from the base station, from the first color (nearest) to the last (farthest).'}, ...
    1, secondsPerStep, drawStage(5)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 6: fcn_plotRoad_reduceColorMap(colormap, %.0f) keeps %.0f evenly spaced colors,', numberOfBands, numberOfBands); ...
    'so each band of distance can be read at a glance.'}, ...
    1, secondsPerStep, drawStage(6)); ...
    fcn_INTERNAL_makePanel({'Panel 7 (summary): plotXY sets the format, plotXYI adds a color per point, and reduceColorMap sets how many colors.'; ...
    'Notice: each call returns its plot handles, so the plot can be changed later (set(h, ...)).'; ...
    ['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
    1, secondsPerStep, drawStage(6))];

%% Play the panels
fcn_plotRoad_demoPanels(panels, Goal=goalText, FigureTag='script_demo_plotRoad_pointsXY', StartPanel=startPanel);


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
% axes), 2 the base station, 3 the points (plotXY), 4 a stretch with a
% structure format, 5 the points colored by distance (plotXYI), 6 the same
% with fewer colors (reduceColorMap).
stepLines = {};
demoFigure = ancestor(demoAxes, 'figure');
% The plotRoad functions take a figure number and draw into that figure's
% current axes, so the demo's axes are made current first
set(demoFigure, 'CurrentAxes', demoAxes);
figNum = demoFigure.Number;

legendHandles = [];
if stage >= 2
    % The base station: the ENU origin
    h_base = plot(demoAxes, 0, 0, 'k+', 'MarkerSize', 14, 'LineWidth', 2, 'DisplayName', 'The base station (0, 0)');
    legendHandles = h_base;
end
if stage >= 3 && stage <= 4
    % Every point, black dots: the format is a string, as in plot()
    h_points = fcn_plotRoad_plotXY(sceneData.CenterlineXY, 'k.', figNum);
    set(h_points, 'DisplayName', 'fcn\_plotRoad\_plotXY(XY, ''k.'', figNum)');
    legendHandles = [legendHandles h_points];
end
if stage == 4
    % A thick green line over the first quarter: the format is a structure
    plotFormat = struct('Color', [0 0.7 0], 'LineStyle', '-', 'LineWidth', 4, 'Marker', 'none');
    firstQuarter = 1:round(size(sceneData.CenterlineXY,1)/4);
    h_stretch = fcn_plotRoad_plotXY(sceneData.CenterlineXY(firstQuarter,:), plotFormat, figNum);
    set(h_stretch, 'DisplayName', 'the same call with a structure: Color, LineStyle, LineWidth, Marker');
    legendHandles = [legendHandles h_stretch];
end
if stage >= 5
    % Each point colored by its distance from the base station
    pointFormat = struct('Marker', '.', 'MarkerSize', 10, 'LineStyle', 'none');
    if stage == 5
        colorMapMatrix = sceneData.FullColorMap;
    else
        colorMapMatrix = sceneData.ReducedColorMap;
    end
    fcn_plotRoad_plotXYI([sceneData.CenterlineXY sceneData.DistanceFromBase], pointFormat, colorMapMatrix, figNum);
    fcn_INTERNAL_showColorScale(demoAxes, colorMapMatrix, sceneData.DistanceFromBase);
else
    % A hidden color bar holds its place, so the plot box keeps the same
    % size in every panel and does not jump when the colors appear
    colorBar = colorbar(demoAxes);
    set(colorBar, 'Visible', 'off');
end

% The same view and labels in every panel (the plotRoad functions set
% their own title and labels each time they plot). No title: the narration
% says what each panel shows.
title(demoAxes, '');
grid(demoAxes, 'on');
axis(demoAxes, 'equal');
xlim(demoAxes, sceneData.XLimits);
ylim(demoAxes, sceneData.YLimits);
xlabel(demoAxes, 'East of the base station [m]');
ylabel(demoAxes, 'North of the base station [m]');
if ~isempty(legendHandles)
    legend(demoAxes, legendHandles); % fcn_plotRoad_demoPanels places it under the plot, centered
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_showColorScale
function fcn_INTERNAL_showColorScale(demoAxes, colorMapMatrix, intensityValues)
% A color bar that matches the colors plotXYI used, from the smallest
% intensity to the largest. plotXYI rounds each point to the NEAREST
% color, so the first and last colors cover half-width bands at the ends:
% the bar shows them half as wide, by listing every middle color twice.
numColors = size(colorMapMatrix,1);
bandIndices = [1, repelem(2:numColors-1, 2), numColors];
set(demoAxes, 'Colormap', colorMapMatrix(bandIndices,:));
clim(demoAxes, [min(intensityValues) max(intensityValues)]);
colorBar = colorbar(demoAxes);
colorBar.Label.String = 'Distance from the base station [m]';
end % Ends fcn_INTERNAL_showColorScale
