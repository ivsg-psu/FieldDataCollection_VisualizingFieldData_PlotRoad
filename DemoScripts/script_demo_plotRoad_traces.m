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
%
% It shows its work in one figure, told in assertion-evidence style: each
% step's title is one claim, and the figure shows the evidence for it. The
% subtitle, the data used, stays the same throughout. It prints nothing to
% the Command Window. The last step waits for a key press or a click in
% the figure, then closes the figure. Each step is explained, with its
% picture, in Documents/Documentation_PlotRoad_DemoTraces.md.
%
% fcn_plotRoad_plotTraceLL and fcn_plotRoad_plotHeadTailLL do the same on
% a map, in latitude and longitude (see the maps demo for map figures).
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v1.0 (2026-12-06)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD4), from the plotTraceXY, plotTraceLL,
%   % plotTraces and plotHeadTail sections of script_demo_plotRoad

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
zoomHalfWidth = 25;   % step 4: half the width of the zoomed view, in meters
traceToZoomOn = 2;    % step 4: the view is centered where this trace ends

%% Check that this repo is set up
if ~exist('fcn_plotRoad_plotTraceXY','file') || ~exist('GPS','class')
    error('Run script_demo_plotRoad first, from the repo root: it puts this repo''s folders and libraries on the path.');
end

%% The data: five surveyed lane-marking traces, from LLA to ENU meters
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
    thisENU = gpsObject.WGSLLA2ENU(thisLLA(:,1), thisLLA(:,2), thisLLA(:,3));
    traceENU{ith_trace} = thisENU(:,1:2);
end
allENU = cat(1, traceENU{:});
numPoints = size(allENU,1);

%% The figure, named with the menu option
if exist('demoMenuChoice','var')
    demoLabel = sprintf('Demo %s', demoMenuChoice);
    clear demoMenuChoice
else
    demoLabel = 'Demo';
end
goalText = 'Plotting traces: ';
setupText = sprintf('Data: %.0f lane-marking traces, %.0f points, surveyed at the Test Track, in meters East and North of the base station', ...
    numTraces, numPoints);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_plotRoad_traces', sprintf('%s: plotting traces', demoLabel));
figNum = demoFigure.Number;
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
% Limits fixed from the data, 10% larger, so steps 1 to 3 have the same view
dataRange = [min(allENU,[],1); max(allENU,[],1)];
dataMargin = 0.1*diff(dataRange,1,1);
fullLimits = [dataRange(:,1)' + [-1 1]*dataMargin(1), dataRange(:,2)' + [-1 1]*dataMargin(2)];
zoomCenter = traceENU{traceToZoomOn}(end,:);
zoomLimits = [zoomCenter(1) + [-1 1]*zoomHalfWidth, zoomCenter(2) + [-1 1]*zoomHalfWidth];

%% Step 1: the goal
fcn_INTERNAL_setView(demoAxes, fullLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText 'a trace is an ordered line of points, such as a surveyed ' ...
    'lane marking; plotRoad draws traces and marks where each starts and ends'], setupText, secondsPerStep);

%% Step 2: one call draws a cell array of traces, one line each
% The third input, 0, turns off the start and end marks. On empty axes,
% plotTraceXY makes the background grey, so white lines stand out.
clear lineFormat
lineFormat.Color = [1 1 1];
lineFormat.LineWidth = 2;
h_plainTraces = fcn_plotRoad_plotTraceXY(traceENU, lineFormat, 0, figNum);
fcn_INTERNAL_setView(demoAxes, fullLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['one call, fcn_plotRoad_plotTraceXY(traces, format, 0, figNum), ' ...
    'draws a cell array of traces, one line each: here, %.0f traces end to end'], numTraces)], setupText, secondsPerStep);

%% Step 3: with the flag set to 1, each trace's start and end are marked
set(h_plainTraces(ishghandle(h_plainTraces)), 'Visible', 'off');
fcn_plotRoad_plotTraceXY(traceENU, lineFormat, 1, figNum);
fcn_INTERNAL_setView(demoAxes, fullLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText 'with the flag set to 1, each trace''s start is marked ' ...
    'green (a circle and its first segment) and its end red (an x and its last segment)'], setupText, secondsPerStep);

%% Step 4: zoomed in, one trace's end meets the next one's start
fcn_INTERNAL_setView(demoAxes, zoomLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['zoomed in to %.0f m across: trace %.0f ends (red) ' ...
    'where trace %.0f starts (green), so the order of the traces can be checked by eye'], ...
    2*zoomHalfWidth, traceToZoomOn, traceToZoomOn+1)], setupText, secondsPerStep);

%% Step 5: plotTraces takes latitude and longitude, and converts them itself
% Inputs: the trace, its type ("LLA"), the format, a reference direction
% (only for STH plots; empty here), the start/end flag, then figure numbers
% for an LLA map, an ENU plot and an STH plot. Only the ENU one is given.
clear checkFormat
checkFormat.Color = [1 1 0];
checkFormat.LineStyle = '--';
checkFormat.LineWidth = 3;
fcn_plotRoad_plotTraces(traceLLA{traceToZoomOn}, "LLA", checkFormat, [], 0, [], figNum, []);
fcn_INTERNAL_setView(demoAxes, zoomLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['fcn_plotRoad_plotTraces(LLA, "LLA", ...) converts to ' ...
    'ENU itself: its line (yellow dashes) lies on trace %.0f as converted by the GPS class'], traceToZoomOn)], ...
    setupText, secondsPerStep);

%% Step 6: the summary, then wait for the user
fcn_INTERNAL_setView(demoAxes, fullLimits);
fcn_INTERNAL_narrate(demoAxes, [goalText 'plotTraceXY draws traces with their starts and ends marked; ' ...
    'plotTraces converts LLA, ENU or STH; the LL versions do the same on a map'], ...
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
