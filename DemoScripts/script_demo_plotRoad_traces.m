%% script_demo_plotRoad_traces
% Demo: plotting traces. A trace is an ordered line of points, such as a
% surveyed lane marking. Five traces from the PSU Test Track are drawn with
% fcn_plotRoad_plotTraceXY, which can mark where each starts and ends
% (fcn_plotRoad_plotHeadTailXY), and with fcn_plotRoad_plotTraces, which
% takes latitude and longitude and converts them itself.
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_traces
% To open it at a chosen panel (as its explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 5; script_demo_plotRoad_traces
%
% It shows its work as panels in one figure, played by
% fcn_plotRoad_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. It prints nothing to the Command Window. It ends when the reader
% presses Close (or q, or Escape) or closes the figure. Each panel is
% explained in Documents/Documentation_PlotRoad_DemoExplanation_traces.md.
%
% fcn_plotRoad_plotTraceLL and fcn_plotRoad_plotHeadTailLL do the same on
% a map, in latitude and longitude (menu demo 7, the Test Track drive,
% shows them).
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.0 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD4), from the plotTraceXY, plotTraceLL,
%   % plotTraces and plotHeadTail sections of script_demo_plotRoad
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0 (template v1.6; PlotRoad W023, D018): the demo is a
%   % list of panels played by fcn_plotRoad_demoPanels. Results are
%   % computed first; each panel redraws the scene from scratch up to its
%   % stage, so the reader can pause, step back and forward;
%   % demoStartPanel opens it at a chosen panel. The helper functions
%   % openDemoFigure, narrate, wrap, setView and waitForUser are gone. A
%   % setup panel shows the surveyed points before they are drawn as
%   % traces, with the base station. The zoomed view keeps the full
%   % view's shape, so the plot box does not change between panels.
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
secondsPerStep = 3;   % how long each panel shows while playing
zoomHalfWidth = 25;   % zoomed panels: half the width of the view, in meters
traceToZoomOn = 2;    % zoomed panels: the view is centered where this trace ends

%% Check that this repo is set up
% Demo scripts use the repo's functions and the GPS class, so the path
% must be set first.
if ~exist('fcn_plotRoad_plotTraceXY','file') || ~exist('fcn_plotRoad_demoPanels','file') || ~exist('GPS','class')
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
goalText = sprintf('%s: draw traces, and see where each starts and ends', demoLabel);
if exist('demoStartPanel','var')
    startPanel = demoStartPanel;
    clear demoStartPanel
else
    startPanel = 1;
end

%% The work: every result the panels show, computed first
% The data: five surveyed lane-marking traces, each a list of
% [latitude longitude altitude] rows, in the order they were surveyed
dataFile = fullfile(pwd,'Data','ExampleLLAArrays.mat');
if ~exist(dataFile,'file')
    error('Run this demo from the PlotRoad repo root: the file %s was not found.', dataFile);
end
loadedData = load(dataFile,'LLA_positions_cell_array');
traceLLA = loadedData.LLA_positions_cell_array;
numTraces = numel(traceLLA);

% Each trace converted to meters East and North of the Test Track base
% station, with the GPS class
[baseLatitude, baseLongitude, baseAltitude] = fcn_INTERNAL_baseStation();
gpsObject = GPS(baseLatitude, baseLongitude, baseAltitude);
traceENU = cell(1, numTraces);
for ith_trace = 1:numTraces
    thisLLA = traceLLA{ith_trace};
    thisENU = gpsObject.WGSLLA2ENU(thisLLA(:,1), thisLLA(:,2), thisLLA(:,3));
    traceENU{ith_trace} = thisENU(:,1:2);
end
allENU = cat(1, traceENU{:});
numPoints = size(allENU,1);

% The full view: the data and the base station, 10% larger, so every
% full-view panel has the same view
dataRange = [min([allENU; 0 0],[],1); max([allENU; 0 0],[],1)];
dataMargin = 0.1*diff(dataRange,1,1);
fullXLimits = dataRange(:,1)' + [-1 1]*dataMargin(1);
fullYLimits = dataRange(:,2)' + [-1 1]*dataMargin(2);

% The zoomed view: centered where one trace ends, 2*zoomHalfWidth meters
% across, with the same shape as the full view, so the plot box keeps
% its size and shape when the view zooms in
zoomCenter = traceENU{traceToZoomOn}(end,:);
viewShape = diff(fullYLimits)/diff(fullXLimits);
zoomXLimits = zoomCenter(1) + [-1 1]*zoomHalfWidth;
zoomYLimits = zoomCenter(2) + [-1 1]*zoomHalfWidth*viewShape;

% What the drawing function needs, in one structure
sceneData.TraceLLA = traceLLA;
sceneData.TraceENU = traceENU;
sceneData.AllENU = allENU;
sceneData.TraceToZoomOn = traceToZoomOn;
sceneData.FullXLimits = fullXLimits;
sceneData.FullYLimits = fullYLimits;
sceneData.ZoomXLimits = zoomXLimits;
sceneData.ZoomYLimits = zoomYLimits;

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
    fcn_INTERNAL_makePanel({'Panel 1 (goal): a trace is an ordered line of points, such as a surveyed lane marking.'; ...
    'plotRoad draws traces, and marks where each one starts and ends, so their order can be checked by eye.'}, ...
    1, secondsPerStep, drawStage(1)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): %.0f lane-marking traces, %.0f points in all, surveyed at the Test Track in latitude and longitude,', numTraces, numPoints); ...
    'converted to meters East and North of the base station (+). As dots, their order cannot be seen.'}, ...
    1, secondsPerStep, drawStage(2)); ...
    fcn_INTERNAL_makePanel({'Panel 3: one call, fcn_plotRoad_plotTraceXY(traces, format, 0, figNum), draws a cell array of traces, one line each.'; ...
    sprintf('Here %.0f traces, end to end. The third input, 0, turns the start and end marks off; on empty axes the background turns grey.', numTraces)}, ...
    1, secondsPerStep, drawStage(3)); ...
    fcn_INTERNAL_makePanel({'Panel 4: with the third input set to 1, each trace''s start is marked green (a circle and its first segment)'; ...
    'and its end red (an x and its last segment). At this scale the marks are small.'}, ...
    1, secondsPerStep, drawStage(4)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 5: zoomed in to %.0f m across: trace %.0f ends (red) where trace %.0f starts (green),', 2*zoomHalfWidth, traceToZoomOn, traceToZoomOn+1); ...
    'so the order of the traces, and any gap between them, can be checked by eye.'}, ...
    1, secondsPerStep, drawStage(5)); ...
    fcn_INTERNAL_makePanel({'Panel 6: fcn_plotRoad_plotTraces(LLA, "LLA", ...) takes latitude and longitude, and converts them to meters itself.'; ...
    sprintf('Its line (yellow dashes) lies on trace %.0f as the GPS class converted it: the two conversions agree.', traceToZoomOn)}, ...
    1, secondsPerStep, drawStage(6)); ...
    fcn_INTERNAL_makePanel({'Panel 7 (summary): plotTraceXY draws traces with their starts and ends marked; plotTraces converts LLA, ENU or STH itself.'; ...
    'Notice: the LL versions, plotTraceLL and plotHeadTailLL, do the same on a map.'; ...
    ['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
    1, secondsPerStep, drawStage(7))];

%% Play the panels
fcn_plotRoad_demoPanels(panels, Goal=goalText, FigureTag='script_demo_plotRoad_traces', StartPanel=startPanel);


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
% axes), 2 the surveyed points and the base station, 3 the traces as
% lines (plotTraceXY, no marks), 4 the starts and ends marked, 5 zoomed in
% where one trace ends, 6 the same trace from plotTraces (LLA in), 7 the
% summary (the full view, starts and ends marked).
stepLines = {};
demoFigure = ancestor(demoAxes, 'figure');
% The plotRoad functions take a figure number and draw into that figure's
% current axes, so the demo's axes are made current first
set(demoFigure, 'CurrentAxes', demoAxes);
figNum = demoFigure.Number;

% The background: white until the traces are drawn
set(demoAxes, 'Color', [1 1 1], 'GridColor', [0.15 0.15 0.15]);

% The traces' format: thick white lines
traceFormat = struct('Color', [1 1 1], 'LineWidth', 2);

legendHandles = [];
if stage >= 3
    % The traces, first, so that plotTraceXY finds the axes empty and
    % turns them grey with a light grid (Sean kept the grey: D013). Its
    % third input turns the start and end marks off (0) or on (1).
    flagMarkEnds = double(stage >= 4);
    fcn_plotRoad_plotTraceXY(sceneData.TraceENU, traceFormat, flagMarkEnds, figNum);
    set(demoAxes, 'Color', [1 1 1]*0.4, 'GridColor', [1 1 1]*0.85);
    % plotTraceXY returns numbers, not line objects, so the legend shows
    % sample lines that look the same (NaN: nothing is drawn)
    h_traces = plot(demoAxes, NaN, NaN, '-', 'Color', traceFormat.Color, 'LineWidth', traceFormat.LineWidth, ...
        'DisplayName', 'fcn\_plotRoad\_plotTraceXY: the traces');
    legendHandles = h_traces;
    if stage >= 4
        h_start = plot(demoAxes, NaN, NaN, '-o', 'Color', [0 1 0], 'LineWidth', traceFormat.LineWidth, ...
            'DisplayName', 'start of a trace');
        h_end = plot(demoAxes, NaN, NaN, '-x', 'Color', [1 0 0], 'LineWidth', traceFormat.LineWidth, ...
            'DisplayName', 'end of a trace');
        legendHandles = [legendHandles h_start h_end];
    end
end
if stage == 2
    % The surveyed points, as dots: nothing yet shows their order
    h_points = plot(demoAxes, sceneData.AllENU(:,1), sceneData.AllENU(:,2), 'k.', 'MarkerSize', 12, ...
        'DisplayName', 'the surveyed points');
    legendHandles = h_points;
end
if stage == 6
    % The same trace, given in latitude and longitude, converted by
    % plotTraces itself. Its inputs: the trace (an N x 3 array), its type,
    % the format, a reference direction (only for STH plots; empty here),
    % the start/end flag, then figure numbers for an LLA map, an ENU plot
    % and an STH plot: only the ENU one is given, so it draws only here.
    checkFormat = struct('Color', [1 1 0], 'LineStyle', '--', 'LineWidth', 3);
    fcn_plotRoad_plotTraces(sceneData.TraceLLA{sceneData.TraceToZoomOn}, "LLA", checkFormat, [], 0, [], figNum, []);
    h_check = plot(demoAxes, NaN, NaN, '--', 'Color', checkFormat.Color, 'LineWidth', checkFormat.LineWidth, ...
        'DisplayName', 'fcn\_plotRoad\_plotTraces, from LLA');
    legendHandles = [legendHandles h_check];
end
if stage >= 2
    % The base station: the ENU origin, the (0, 0) of every trace
    if stage >= 3
        baseColor = [1 1 1];
    else
        baseColor = [0 0 0];
    end
    h_base = plot(demoAxes, 0, 0, '+', 'Color', baseColor, 'MarkerSize', 14, 'LineWidth', 2, ...
        'DisplayName', 'the base station (0, 0)');
    legendHandles = [h_base legendHandles];
end

% The same view and labels in every panel (the plotRoad functions set
% their own title, labels and limits each time they plot); the zoomed
% panels keep the full view's shape, so the plot box does not change
title(demoAxes, ''); % none: the narration says what each panel shows
grid(demoAxes, 'on');
axis(demoAxes, 'equal');
if stage == 5 || stage == 6
    xlim(demoAxes, sceneData.ZoomXLimits);
    ylim(demoAxes, sceneData.ZoomYLimits);
else
    xlim(demoAxes, sceneData.FullXLimits);
    ylim(demoAxes, sceneData.FullYLimits);
end
xlabel(demoAxes, 'East of the base station [m]');
ylabel(demoAxes, 'North of the base station [m]');
if ~isempty(legendHandles)
    legendHandle = legend(demoAxes, legendHandles); % fcn_plotRoad_demoPanels places it under the plot, centered
    if stage >= 3
        % The same grey as the plot, so the white lines show in it too
        set(legendHandle, 'Color', [1 1 1]*0.4, 'TextColor', [1 1 1]);
    end
end
end % Ends fcn_INTERNAL_drawScene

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
