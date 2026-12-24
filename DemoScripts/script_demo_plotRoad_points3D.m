%% script_demo_plotRoad_points3D
% Demo: plotting points in 3D. Lane-marking points surveyed at the PSU
% Test Track, converted from latitude, longitude and altitude to meters
% East, North and Up, are drawn with fcn_plotRoad_plotXYZ, then colored
% with fcn_plotRoad_plotXYZI.
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_points3D
% To open it at a chosen panel (as its explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 4; script_demo_plotRoad_points3D
%
% It shows its work as panels in one figure, played by
% fcn_plotRoad_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. It prints nothing to the Command Window. It ends when the reader
% presses Close (or q, or Escape) or closes the figure. Each panel is
% explained in Documents/Documentation_PlotRoad_DemoExplanation_points3D.md.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.0 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD2), from the plotXYZ and plotXYZI
%   % sections of script_demo_plotRoad
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0 (template v1.6; PlotRoad W023, D018): the demo is a
%   % list of panels played by fcn_plotRoad_demoPanels. Results are
%   % computed first; each panel redraws the scene from scratch up to its
%   % stage, so the reader can pause, step back and forward;
%   % demoStartPanel opens it at a chosen panel. The helper functions
%   % openDemoFigure, narrate, wrap and waitForUser are gone. A setup
%   % panel shows the base station, the origin of every East, North and
%   % Up value. The height colormap has 32 colors, not 256, so a panel
%   % redraws quickly.
% - Each panel's narration starts with its panel number as the
%   % navigator counts it ("Panel 1 (goal):", "Panel 4:", "Panel 7
%   % (summary):"), in place of Goal / Setup / Step k / Summary, which
%   % did not match "Panel n of N" (Sean, T005; bug B004, D022)
% - The summary (panel 7) shows panel 5's figure, the height colored,
%   % since the demo is about the height; the trace number was an aside
%   % (Sean, T005b, 2026-12-17)
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Each panel clears the plot's title itself, since the newer navigator
%   % no longer erases it (W038)

% TO-DO:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 3;   % how long each panel shows while playing
verticalStretch = 50; % step 2 on: how many times the Up axis is stretched

%% Check that this repo is set up
% Demo scripts use the repo's functions and the GPS class (GPSClass
% library), so the path must be set first.
if ~exist('fcn_plotRoad_plotXYZ','file') || ~exist('fcn_plotRoad_demoPanels','file') || ~exist('GPS','class')
    error('Run script_demo_plotRoad first, from the repo root: it puts this repo''s folders and libraries on the path.');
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
goalText = sprintf('%s: plot surveyed points in 3D, in meters East, North and Up', demoLabel);
if exist('demoStartPanel','var')
    startPanel = demoStartPanel;
    clear demoStartPanel
else
    startPanel = 1;
end

%% The work: every result the panels show, computed first
% The data: five traces of surveyed lane-marking points, each row
% [latitude longitude altitude] in degrees and meters. The GPS class
% converts them to meters East, North and Up of the Test Track base
% station.
dataFile = fullfile(pwd,'Data','ExampleLLAArrays.mat');
if ~exist(dataFile,'file')
    error('Run this demo from the PlotRoad repo root: the file %s was not found.', dataFile);
end
loadedData = load(dataFile,'LLA_positions_cell_array');
traceLLA = loadedData.LLA_positions_cell_array;
numTraces = numel(traceLLA);
[baseLatitude, baseLongitude, baseAltitude] = fcn_INTERNAL_baseStation();
gpsObject = GPS(baseLatitude, baseLongitude, baseAltitude);
traceENU = cell(1, numTraces);
for ith_trace = 1:numTraces
    thisLLA = traceLLA{ith_trace};
    traceENU{ith_trace} = gpsObject.WGSLLA2ENU(thisLLA(:,1), thisLLA(:,2), thisLLA(:,3));
end

% All the points in one array, and the number of the trace each is in
allENU = cat(1, traceENU{:});
traceNumber = repelem((1:numTraces)', cellfun(@(x) size(x,1), traceENU));
numPoints = size(allENU,1);
heightRange = [min(allENU(:,3)) max(allENU(:,3))];
horizontalSpan = max(max(allENU(:,1:2),[],1) - min(allENU(:,1:2),[],1));

% The colormaps: one for the height, one color per trace for the trace
% number. fcn_plotRoad_plotXYZI makes one plot per color used, so the
% height map has 32 colors, not 256: each panel is redrawn from scratch.
heightColorMap = turbo(32);
traceColorMap = lines(numTraces);

% Limits fixed, 10% larger than the data, so every panel has the same
% view. East and North include the base station. Up does not: the points
% are about 20 m above the base station, and with it in the box the 3 m
% of height change would be lost in empty space. So the base station is
% drawn on the floor of the box, and its legend entry says how far below
% the lowest point it really is.
dataRange = [min([allENU; 0 0 heightRange(1)],[],1); max([allENU; 0 0 heightRange(2)],[],1)];
dataMargin = 0.1*max(diff(dataRange,1,1), [1 1 0.5]);

% What the drawing function needs, in one structure
sceneData.TraceENU = traceENU;
sceneData.AllENU = allENU;
sceneData.TraceNumber = traceNumber;
sceneData.HeightColorMap = heightColorMap;
sceneData.TraceColorMap = traceColorMap;
sceneData.VerticalStretch = verticalStretch;
sceneData.LimitsENU = dataRange + [-1; 1]*dataMargin;
sceneData.BaseLabel = sprintf('The base station (0, 0), drawn on the floor: it is %.1f m below the lowest point', heightRange(1));

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
    fcn_INTERNAL_makePanel({'Panel 1 (goal): surveyed points have a height as well as a position; plotRoad draws them in 3D, in meters, one call per data set'}, ...
    1, secondsPerStep, drawStage(1)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): %.0f lane-marking points in %.0f traces, surveyed at the Test Track in latitude, longitude and altitude,', numPoints, numTraces); ...
    sprintf('converted by the GPS class to meters East, North and Up of the base station (+, drawn on the floor of the box: it is %.0f m below the points).', heightRange(1))}, ...
    1, secondsPerStep, drawStage(2)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 3: fcn_plotRoad_plotXYZ(XYZ, ''k.-'', figNum) draws each point at its East, North and Up position: here, %.0f traces, one call each.', numTraces); ...
    'At equal scale (1 m up drawn as long as 1 m across) the traces look flat.'}, ...
    1, secondsPerStep, drawStage(3)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 4: the height changes by %.1f m across %.0f m, too little to see at equal scale;', diff(heightRange), horizontalSpan); ...
    sprintf('stretching the Up axis %.0f times (the axes'' DataAspectRatio) shows the rise and fall. Only the axes change.', verticalStretch)}, ...
    1, secondsPerStep, drawStage(4)); ...
    fcn_INTERNAL_makePanel({'Panel 5: fcn_plotRoad_plotXYZI([X Y Z I], format, colormap, figNum) adds a color per point, from a fourth column, I:'; ...
    'here I is the height, so the color repeats what the Up axis shows (a check that the colors are right).'}, ...
    1, secondsPerStep, drawStage(5)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 6: I can be any value, not only the height: here, the number of the trace each point is in,'); ...
    sprintf('with a colormap of %.0f colors, one per trace, so the surveyed pieces can be told apart.', numTraces)}, ...
    1, secondsPerStep, drawStage(6)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 7 (summary): plotXYZ draws East, North and Up; stretching the Up axis shows the %.1f m of height change; plotXYZI colors each point by its height.', diff(heightRange)); ...
    'Notice: the color is any fourth column (panel 6 used the trace number); each call returns its plot handles, so the plot can be changed later (set(h, ...)).'; ...
    ['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
    1, secondsPerStep, drawStage(5))];

%% Play the panels
fcn_plotRoad_demoPanels(panels, Goal=goalText, FigureTag='script_demo_plotRoad_points3D', StartPanel=startPanel);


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
% Draws the scene up to a stage into cleared axes: 1 the goal (empty 3D
% axes), 2 the base station, 3 the traces in black (plotXYZ), 4 the same
% with the Up axis stretched, 5 the points colored by height (plotXYZI),
% 6 the points colored by trace number (plotXYZI).
stepLines = {};
demoFigure = ancestor(demoAxes, 'figure');
% The plotRoad functions take a figure number and draw into that figure's
% current axes, so the demo's axes are made current first
set(demoFigure, 'CurrentAxes', demoAxes);
figNum = demoFigure.Number;

legendHandles = [];
if stage >= 2
    % The base station: the ENU origin, drawn on the floor of the box
    % (it is below the box; see the limits in the work section)
    h_base = plot3(demoAxes, 0, 0, sceneData.LimitsENU(1,3), 'k+', 'MarkerSize', 14, 'LineWidth', 2, 'DisplayName', sceneData.BaseLabel);
    legendHandles = h_base;
end
if stage >= 3 && stage <= 4
    % One call per trace, black dots joined by lines
    h_traces = gobjects(numel(sceneData.TraceENU),1);
    for ith_trace = 1:numel(sceneData.TraceENU)
        h_traces(ith_trace) = fcn_plotRoad_plotXYZ(sceneData.TraceENU{ith_trace}, 'k.-', figNum);
    end
    set(h_traces(1), 'DisplayName', 'fcn\_plotRoad\_plotXYZ(XYZ, ''k.-'', figNum), one call per trace');
    legendHandles = [legendHandles h_traces(1)];
end
if stage >= 5
    % Each point colored by a fourth column: the height, or the trace number
    pointFormat = struct('Marker', '.', 'MarkerSize', 20, 'LineStyle', 'none');
    if stage == 5
        fcn_plotRoad_plotXYZI([sceneData.AllENU sceneData.AllENU(:,3)], pointFormat, sceneData.HeightColorMap, figNum);
        fcn_INTERNAL_showColorScale(demoAxes, sceneData.HeightColorMap, sceneData.AllENU(:,3), 'Up [m]', []);
    else
        fcn_plotRoad_plotXYZI([sceneData.AllENU sceneData.TraceNumber], pointFormat, sceneData.TraceColorMap, figNum);
        numTraces = size(sceneData.TraceColorMap,1);
        fcn_INTERNAL_showColorScale(demoAxes, sceneData.TraceColorMap, sceneData.TraceNumber, 'Trace number', 1:numTraces);
    end
else
    % A hidden color bar holds its place, so the plot box keeps the same
    % size in every panel and does not jump when the colors appear
    colorBar = colorbar(demoAxes);
    set(colorBar, 'Visible', 'off');
end

% The same view and labels in every panel (the plotRoad functions set
% "axis equal", their own title and labels, and the view each time they
% plot). From step 2 on, the Up axis is stretched.
if stage >= 4
    stretch = sceneData.VerticalStretch;
else
    stretch = 1;
end
title(demoAxes, ''); % none: the narration says what each panel shows
grid(demoAxes, 'on');
set(demoAxes, 'XLim', sceneData.LimitsENU(:,1)', 'YLim', sceneData.LimitsENU(:,2)', 'ZLim', sceneData.LimitsENU(:,3)');
set(demoAxes, 'DataAspectRatio', [1 1 1/stretch]);
view(demoAxes, [-35 30]);
xlabel(demoAxes, 'East [m]');
ylabel(demoAxes, 'North [m]');
zlabel(demoAxes, 'Up [m]');
if ~isempty(legendHandles)
    legend(demoAxes, legendHandles); % fcn_plotRoad_demoPanels places it under the plot, centered
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_baseStation
function [baseLatitude, baseLongitude, baseAltitude] = fcn_INTERNAL_baseStation()
% The Test Track base station (the ENU origin): the values the main demo
% sets in its MATLABFLAG_PLOTROAD_REFERENCE_... flags, or the library's
% defaults
baseLatitude = str2double(getenv('MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE'));
baseLongitude = str2double(getenv('MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE'));
baseAltitude = str2double(getenv('MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE'));
if any(isnan([baseLatitude baseLongitude baseAltitude]))
    baseLatitude = 40.86368573;
    baseLongitude = -77.83592832;
    baseAltitude = 344.189;
end
end % Ends fcn_INTERNAL_baseStation

%% fcn_INTERNAL_showColorScale
function fcn_INTERNAL_showColorScale(demoAxes, colorMapMatrix, intensityValues, labelText, tickValues)
% A color bar that matches the colors the plotRoad I-functions used, from
% the smallest intensity to the largest. They round each point to the
% NEAREST color, so the first and last colors cover half-width bands: the
% bar shows them half as wide, by listing every middle color twice.
% tickValues, if not empty, sets the bar's tick marks (the trace numbers).
numColors = size(colorMapMatrix,1);
bandIndices = [1, repelem(2:numColors-1, 2), numColors];
set(demoAxes, 'Colormap', colorMapMatrix(bandIndices,:));
clim(demoAxes, [min(intensityValues) max(intensityValues)]);
colorBar = colorbar(demoAxes);
colorBar.Label.String = labelText;
if ~isempty(tickValues)
    colorBar.Ticks = tickValues;
end
end % Ends fcn_INTERNAL_showColorScale
