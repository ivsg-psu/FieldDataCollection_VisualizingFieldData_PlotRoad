%% script_demo_plotRoad_testTrackDrive
% Demo: a Test Track drive, from start to finish. One recorded drive is
% taken through the steps of a typical study: put it on the map, place a
% roadside radio, show how far each recorded point was from the radio,
% zoom in on the radio, and replay the drive in time order. It uses
% fcn_plotRoad_plotLL, plotTraceLL (with plotHeadTailLL), plotLLCircle,
% plotLLI, reduceColorMap, zoomToRegion and animatePlot together.
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_testTrackDrive
% The satellite image comes from the internet; without a connection, the
% map is blank (or a street map), but the data still plot.
%
% The data file holds positions only, no radio measurements, so the color
% here is a computed quantity (the distance from each point to the radio),
% and the radio's place is chosen for illustration. With measured data,
% the same calls would show, for example, signal strength.
%
% It shows its work in one figure, told in assertion-evidence style: each
% step's title is one claim, and the figure shows the evidence for it. The
% subtitle, the data used, stays the same throughout. It prints nothing to
% the Command Window. The last step waits for a key press or a click in
% the figure, then closes the figure. Each step is explained, with its
% picture, in Documents/Documentation_PlotRoad_DemoTestTrackDrive.md.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v1.0 (2026-12-06)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD7): a workflow demo joining the map,
%   % ring, intensity, zoom and animation functions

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
ringRadius = 500;         % steps 3 and 4: radius of the outer ring, in meters
numberOfBands = 5;        % steps 3 and 4: rings, and colors for the distances (here 100 m each)
zoomLevelForRegion = 17;  % step 5: map zoom level around the radio
secondsPerFrame = 0.02;   % step 6: the pause between animation frames
pointsPerFrame = 10;      % step 6: the drive advances this many points each frame

%% Check that this repo is set up
if ~exist('fcn_plotRoad_plotLLI','file') || ~exist('GPS','class')
    error('Run script_demo_plotRoad first, from the repo root: it puts this repo''s folders and libraries on the path.');
end

%% The data: a recorded drive, from ENU meters to latitude and longitude
dataFile = fullfile(pwd,'Data','SampleCV2XData.mat');
if ~exist(dataFile,'file')
    error('Run this demo from the PlotRoad repo root: the file %s was not found.', dataFile);
end
loadedData = load(dataFile,'XYdata');
driveXY = loadedData.XYdata(:,1:2);
driveXY = driveXY(all(~isnan(driveXY),2),:); % rows of NaN (gaps) are dropped
numPoints = size(driveXY,1);
[baseLatitude, baseLongitude, baseAltitude] = fcn_INTERNAL_baseStation();
gpsObject = GPS(baseLatitude, baseLongitude, baseAltitude);
driveLLA = gpsObject.ENU2WGSLLA([driveXY zeros(numPoints,1)]);
driveLL = driveLLA(:,1:2);

% The roadside radio: placed at the Large Impact Pendulum, for illustration
radioLL = [40.864488410607457 -77.830725795805066];
radioENU = gpsObject.WGSLLA2ENU(radioLL(1), radioLL(2), baseAltitude);
% The computed quantity shown as color: each point's distance to the radio
distanceToRadio = sqrt(sum((driveXY - radioENU(1,1:2)).^2,2));
bandColors = fcn_plotRoad_reduceColorMap(turbo(256), numberOfBands, -1);
% The color is the distance BAND, the same bands as the rings: band 1 is
% inside the first ring, band 2 between the first and second, and so on;
% points past the last ring are in the last band. As an intensity from 0
% to 1, each band gets exactly one color of bandColors.
bandWidth = ringRadius/numberOfBands;
distanceBand = min(floor(distanceToRadio/bandWidth), numberOfBands-1);
bandIntensity = distanceBand/(numberOfBands-1);

%% The figure, named with the menu option
if exist('demoMenuChoice','var')
    demoLabel = sprintf('Demo %s', demoMenuChoice);
    clear demoMenuChoice
else
    demoLabel = 'Demo';
end
goalText = 'A Test Track drive: ';
setupText = sprintf('Data: one recorded drive, %.0f positions; the radio is placed at the Pendulum for illustration', numPoints);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_plotRoad_testTrackDrive', sprintf('%s: a Test Track drive', demoLabel));
figNum = demoFigure.Number;
latitudeRange = [min(driveLL(:,1)) max(driveLL(:,1))];
longitudeRange = [min(driveLL(:,2)) max(driveLL(:,2))];
mapLimits = [latitudeRange + [-1 1]*0.1*diff(latitudeRange); longitudeRange + [-1 1]*0.1*diff(longitudeRange)];

%% Step 1: the map, with the base station
fcn_plotRoad_plotLL([], [], figNum);
demoAxes = get(demoFigure,'CurrentAxes');
geolimits(demoAxes, mapLimits(1,:), mapLimits(2,:));
fcn_INTERNAL_narrate(demoAxes, [goalText 'from a recorded drive to a picture of where a roadside radio ' ...
    'could reach it, in five calls; first, the map and base station (green star)'], setupText, secondsPerStep);

%% Step 2: the drive, converted from ENU meters, on the map
clear driveFormat
driveFormat.Color = [1 1 1];
driveFormat.Marker = '.';
driveFormat.MarkerSize = 6;
driveFormat.LineStyle = 'none';
% plotTraceLL draws the points as one trace; its third input, 1, marks the
% start (green) and the end (red), through fcn_plotRoad_plotHeadTailLL.
% It takes [latitude longitude altitude].
h_drive = fcn_plotRoad_plotTraceLL(driveLLA, driveFormat, 1, figNum);
geolimits(demoAxes, mapLimits(1,:), mapLimits(2,:));
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['fcn_plotRoad_plotTraceLL draws the %.0f recorded ' ...
    'positions (white), converted from ENU meters, with the start marked green and the end red'], numPoints)], ...
    setupText, secondsPerStep);

%% Step 3: rings around the radio, one per distance band
clear ringFormat
ringFormat.LineWidth = 2;
fcn_plotRoad_plotLLCircle([radioLL 0], ringRadius, ringFormat, bandColors, [numberOfBands 90], figNum);
geolimits(demoAxes, mapLimits(1,:), mapLimits(2,:));
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['fcn_plotRoad_plotLLCircle draws %.0f rings around ' ...
    'the radio, %.0f m apart, out to %.0f m, each band in its own color'], numberOfBands, ...
    ringRadius/numberOfBands, ringRadius)], setupText, secondsPerStep);

%% Step 4: each position colored by its distance to the radio
set(h_drive, 'Visible', 'off');
clear pointFormat
pointFormat.Marker = '.';
pointFormat.MarkerSize = 14;
pointFormat.LineStyle = 'none';
h_distance = fcn_plotRoad_plotLLI([driveLL bandIntensity], pointFormat, bandColors, figNum);
geolimits(demoAxes, mapLimits(1,:), mapLimits(2,:));
fcn_INTERNAL_showBandScale(demoAxes, bandColors, bandWidth, ...
    sprintf('Distance to the radio [m] (computed; the last color is %.0f m and farther)', ringRadius - bandWidth));
fcn_INTERNAL_narrate(demoAxes, [goalText 'fcn_plotRoad_plotLLI colors each position by its ' ...
    'distance band to the radio (computed), so a point between two rings takes the outer ring''s color'], ...
    setupText, secondsPerStep);

%% Step 5: zoomed in on the radio
fcn_plotRoad_zoomToRegion('Test Track', 'Pendulum', zoomLevelForRegion, figNum);
numberWithinFirstRing = sum(distanceToRadio <= ringRadius/numberOfBands);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['zoomed in on the radio with fcn_plotRoad_zoomToRegion: ' ...
    '%.0f of the %.0f positions were within %.0f m of it'], numberWithinFirstRing, numPoints, ringRadius/numberOfBands)], ...
    setupText, secondsPerStep);

%% Step 6: the drive replayed in time order
% animatePlot with 'plotLLI': timeIndex 0 sets up the colored points, then
% each call shows the points up to timeIndex
set(h_distance(isgraphics(h_distance)), 'Visible', 'off');
geolimits(demoAxes, mapLimits(1,:), mapLimits(2,:));
stepTitle = [goalText 'fcn_plotRoad_animatePlot(''plotLLI'', k, ...) replays the drive in time order: ' ...
    'the colors show when the vehicle came near the radio'];
h_replay = fcn_plotRoad_animatePlot('plotLLI', 0, [], [driveLL bandIntensity], pointFormat, bandColors, figNum);
fcn_INTERNAL_setTitle(demoAxes, stepTitle, setupText);
for timeIndex = [1:pointsPerFrame:numPoints numPoints]
    fcn_plotRoad_animatePlot('plotLLI', timeIndex, h_replay, [driveLL bandIntensity], pointFormat, bandColors, figNum);
    drawnow;
    pause(secondsPerFrame);
end
fcn_INTERNAL_narrate(demoAxes, stepTitle, setupText, secondsPerStep);

%% Step 7: the summary, then wait for the user
fcn_INTERNAL_narrate(demoAxes, [goalText 'plotLL, plotTraceLL, plotLLCircle, plotLLI, zoomToRegion and ' ...
    'animatePlot together turn a recorded drive into a map of where it passed near a radio'], ...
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
% same. Map axes have no X and Y labels (latitude and longitude are on
% the ticks).
title(demoAxes, fcn_INTERNAL_wrap(assertionText, 90), 'Interpreter', 'none');
subtitle(demoAxes, subtitleText, 'Interpreter', 'none');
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

%% fcn_INTERNAL_showBandScale
function fcn_INTERNAL_showBandScale(demoAxes, bandColors, bandWidth, labelText)
% A color bar with one color per distance band, each bandWidth meters
% wide, with a tick at each ring's radius
numBands = size(bandColors,1);
set(demoAxes, 'Colormap', bandColors);
clim(demoAxes, [0 numBands*bandWidth]);
colorBar = colorbar(demoAxes);
colorBar.Ticks = 0:bandWidth:numBands*bandWidth;
colorBar.Label.String = labelText;
end % Ends fcn_INTERNAL_showBandScale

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
