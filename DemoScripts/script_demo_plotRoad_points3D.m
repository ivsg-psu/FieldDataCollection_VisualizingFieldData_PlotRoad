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
%
% It shows its work in one figure, told in assertion-evidence style: each
% step's title is one claim, and the figure shows the evidence for it. The
% subtitle, the data used, stays the same throughout. It prints nothing to
% the Command Window. The last step waits for a key press or a click in
% the figure, then closes the figure. Each step is explained, with its
% picture, in Documents/Documentation_PlotRoad_DemoPoints3D.md.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v1.0 (2026-12-06)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD2), from the plotXYZ and plotXYZI
%   % sections of script_demo_plotRoad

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
verticalStretch = 50; % step 3: how many times the Up axis is stretched

%% Check that this repo is set up
if ~exist('fcn_plotRoad_plotXYZ','file') || ~exist('GPS','class')
    error('Run script_demo_plotRoad first, from the repo root: it puts this repo''s folders and libraries on the path.');
end

%% The data: surveyed lane-marking points, from LLA to ENU meters
% Five traces, each [latitude longitude altitude] in degrees and meters.
% The GPS class (from the GPSClass library) converts them to meters East,
% North and Up of the Test Track base station.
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
allENU = cat(1, traceENU{:});
traceNumber = repelem((1:numTraces)', cellfun(@(x) size(x,1), traceENU));
numPoints = size(allENU,1);
heightRange = [min(allENU(:,3)) max(allENU(:,3))];
horizontalSpan = max(max(allENU(:,1:2),[],1) - min(allENU(:,1:2),[],1));

%% The figure, named with the menu option
if exist('demoMenuChoice','var')
    demoLabel = sprintf('Demo %s', demoMenuChoice);
    clear demoMenuChoice
else
    demoLabel = 'Demo';
end
goalText = 'Plotting points in 3D: ';
setupText = sprintf('Data: %.0f lane-marking points in %.0f traces, surveyed at the Test Track, in meters East, North and Up of the base station', ...
    numPoints, numTraces);
axisLabels = {'East [m]', 'North [m]', 'Up [m]'};

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_plotRoad_points3D', sprintf('%s: plotting points in 3D', demoLabel));
figNum = demoFigure.Number;
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
grid(demoAxes,'on');
view(demoAxes, 3);
dataRange = [min(allENU,[],1); max(allENU,[],1)];
dataMargin = 0.1*max(diff(dataRange,1,1), [1 1 0.5]);
limitsENU = dataRange + [-1; 1]*dataMargin;

%% Step 1: the goal
fcn_INTERNAL_setView(demoAxes, limitsENU, 1);
fcn_INTERNAL_narrate(demoAxes, [goalText 'surveyed points have a height as well as a position; ' ...
    'plotRoad draws them in 3D, in meters'], setupText, secondsPerStep, axisLabels);

%% Step 2: one call per trace draws each point at its East, North and Up
h_traces = gobjects(numTraces,1);
for ith_trace = 1:numTraces
    h_traces(ith_trace) = fcn_plotRoad_plotXYZ(traceENU{ith_trace}, 'k.-', figNum);
end
fcn_INTERNAL_setView(demoAxes, limitsENU, 1);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['fcn_plotRoad_plotXYZ(XYZ, ''k.-'', figNum) draws each ' ...
    'point at its East, North and Up position: here, %.0f traces, one call each'], numTraces)], setupText, secondsPerStep, axisLabels);

%% Step 3: stretching the Up axis shows the height change
fcn_INTERNAL_setView(demoAxes, limitsENU, verticalStretch);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['the height changes by %.1f m across %.0f m, too little ' ...
    'to see at equal scale; stretching Up %.0f times shows it'], diff(heightRange), horizontalSpan, verticalStretch)], ...
    setupText, secondsPerStep, axisLabels);

%% Step 4: a fourth column, intensity, colors each point: here, its height
set(h_traces, 'Visible', 'off');
clear pointFormat
pointFormat.Marker = '.';
pointFormat.MarkerSize = 20;
pointFormat.LineStyle = 'none';
heightColorMap = turbo(256);
h_height = fcn_plotRoad_plotXYZI([allENU allENU(:,3)], pointFormat, heightColorMap, figNum);
fcn_INTERNAL_setView(demoAxes, limitsENU, verticalStretch);
fcn_INTERNAL_showColorScale(demoAxes, heightColorMap, allENU(:,3), 'Up [m]');
fcn_INTERNAL_narrate(demoAxes, [goalText 'fcn_plotRoad_plotXYZI([X Y Z I], format, colormap, figNum) ' ...
    'adds a color per point: here, I is the height, so color repeats what the Up axis shows'], setupText, secondsPerStep, axisLabels);

%% Step 5: the intensity can be any value: here, which trace each point is in
set(h_height(isgraphics(h_height)), 'Visible', 'off');
traceColorMap = lines(numTraces);
h_traceColors = fcn_plotRoad_plotXYZI([allENU traceNumber], pointFormat, traceColorMap, figNum);
fcn_INTERNAL_setView(demoAxes, limitsENU, verticalStretch);
fcn_INTERNAL_showColorScale(demoAxes, traceColorMap, traceNumber, 'Trace number');
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['I can be any value, not only the height: here, the ' ...
    'number of the trace each point is in, with %.0f colors, one per trace'], numTraces)], setupText, secondsPerStep, axisLabels);

%% Step 6: the summary, then wait for the user
fcn_INTERNAL_narrate(demoAxes, [goalText 'plotXYZ draws East, North and Up; plotXYZI adds a color per ' ...
    'point from any value; stretch the Up axis to see small height changes'], ...
    'Press any key or click in this figure to end the demo and close the figure.', 0, axisLabels);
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
function fcn_INTERNAL_setView(demoAxes, limitsENU, verticalStretch)
% The same view in every step. plotXYZ sets "axis equal" each time it
% plots, so the limits and the vertical stretch are put back afterward.
set(demoAxes, 'XLim', limitsENU(:,1)', 'YLim', limitsENU(:,2)', 'ZLim', limitsENU(:,3)');
set(demoAxes, 'DataAspectRatio', [1 1 1/verticalStretch]);
view(demoAxes, [-35 30]);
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
function fcn_INTERNAL_narrate(demoAxes, assertionText, subtitleText, secondsToShow, axisLabels)
% The step's claim (the assertion) is the title; the subtitle stays the
% same. The plotRoad functions set their own title and axis labels each
% time they plot, so this puts them back after every step. Then a pause,
% so the step can be read before the next one changes the figure.
title(demoAxes, fcn_INTERNAL_wrap(assertionText, 90), 'Interpreter', 'none');
subtitle(demoAxes, subtitleText, 'Interpreter', 'none');
xlabel(demoAxes, axisLabels{1});
ylabel(demoAxes, axisLabels{2});
zlabel(demoAxes, axisLabels{3});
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

%% fcn_INTERNAL_showColorScale
function fcn_INTERNAL_showColorScale(demoAxes, colorMapMatrix, intensityValues, labelText)
% A color bar that matches the colors the plotRoad I-functions used, from
% the smallest intensity to the largest. They round each point to the
% NEAREST color, so the first and last colors cover half-width bands: the
% bar shows them half as wide, by listing every middle color twice.
numColors = size(colorMapMatrix,1);
bandIndices = [1, repelem(2:numColors-1, 2), numColors];
set(demoAxes, 'Colormap', colorMapMatrix(bandIndices,:));
clim(demoAxes, [min(intensityValues) max(intensityValues)]);
colorBar = colorbar(demoAxes);
colorBar.Label.String = labelText;
end % Ends fcn_INTERNAL_showColorScale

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
