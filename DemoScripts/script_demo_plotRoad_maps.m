%% script_demo_plotRoad_maps
% Demo: plotting on a map. The Test Track centerline, converted from
% meters East and North to latitude and longitude, is drawn over a
% satellite image with fcn_plotRoad_plotLL and fcn_plotRoad_plotLLI; rings
% around a point come from fcn_plotRoad_plotLLCircle, and
% fcn_plotRoad_zoomToRegion jumps to the named areas of the Test Track,
% one after another, then shows them all at once, one panel each.
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_maps
% The satellite image comes from the internet; without a connection, the
% map is blank (or a street map), but the data still plot.
%
% It shows its work in one figure, told in assertion-evidence style: each
% step's title is one claim, and the figure shows the evidence for it. The
% subtitle, the data used, stays the same throughout. It prints nothing to
% the Command Window. The last step waits for a key press or a click in
% the figure, then closes the figure. Each step is explained, with its
% picture, in Documents/Documentation_PlotRoad_DemoMaps.md.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v1.0 (2026-12-06)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD3), from the plotLL, plotLLI,
%   plotLLCircle and zoomToRegion sections of script_demo_plotRoad
% - Step 5 tours all 8 named regions; a new step 6 shows them at once,
%   an overview and one panel each (Sean's idea, prototype approved as
%   Q024 A)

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
keepEveryNth = 10;      % points kept from the centerline (every 10th), for speed
ringRadius = 150;       % step 4: radius of the outer ring, in meters
numberOfRings = 6;      % step 4: rings, from the center out to ringRadius
zoomLevelForRegion = 18; % steps 5 and 6: map zoom level for the named regions
secondsPerRegion = 1;    % step 5: seconds at each region of the tour (the last stays secondsPerStep)
% Steps 5 and 6: the Test Track regions fcn_plotRoad_zoomToRegion knows (the
% list is in its header). Spaces and capitals are allowed: the function
% removes them.
regionNames = {'Bridge', 'Pendulum', 'Vegetation Site One', 'Vegetation Site Two', ...
    'Nominal Site', 'Vehicle Durability Course', 'Crash Test Course', 'Vehicle Handling Area'};
numRegions = numel(regionNames);

%% Check that this repo is set up
if ~exist('fcn_plotRoad_plotLL','file') || ~exist('GPS','class')
    error('Run script_demo_plotRoad first, from the repo root: it puts this repo''s folders and libraries on the path.');
end

%% The data: the Test Track centerline, from ENU meters to latitude and longitude
centerlineFile = fullfile(pwd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if ~exist(centerlineFile,'file')
    error('Run this demo from the PlotRoad repo root: the file %s was not found.', centerlineFile);
end
loadedData = load(centerlineFile,'XY_data');
centerlineXY = loadedData.XY_data(1:keepEveryNth:end,1:2);
numPoints = size(centerlineXY,1);
% The GPS class (from the GPSClass library) converts meters East, North and
% Up of the base station into latitude, longitude and altitude
[baseLatitude, baseLongitude, baseAltitude] = fcn_INTERNAL_baseStation();
gpsObject = GPS(baseLatitude, baseLongitude, baseAltitude);
centerlineLLA = gpsObject.ENU2WGSLLA([centerlineXY zeros(numPoints,1)]);
centerlineLL = centerlineLLA(:,1:2);
% The intensity used in step 3: each point's distance from the base
% station, in meters (computed here, not measured)
distanceFromBase = sqrt(sum(centerlineXY.^2,2));
% Step 4's ring center: the Large Impact Pendulum, as fcn_plotRoad_zoomToRegion
% has it
pendulumLL = [40.864488410607457 -77.830725795805066];

%% The figure, named with the menu option
if exist('demoMenuChoice','var')
    demoLabel = sprintf('Demo %s', demoMenuChoice);
    clear demoMenuChoice
else
    demoLabel = 'Demo';
end
goalText = 'Plotting on a map: ';
setupText = sprintf('Data: the Test Track centerline, %.0f points (every %.0fth), converted to latitude and longitude', ...
    numPoints, keepEveryNth);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_plotRoad_maps', sprintf('%s: plotting on a map', demoLabel));
figNum = demoFigure.Number;
% Map limits from the data, 10% larger, so steps 1 to 4 have the same view
latitudeRange = [min(centerlineLL(:,1)) max(centerlineLL(:,1))];
longitudeRange = [min(centerlineLL(:,2)) max(centerlineLL(:,2))];
mapLimits = [latitudeRange + [-1 1]*0.1*diff(latitudeRange); longitudeRange + [-1 1]*0.1*diff(longitudeRange)];

%% Step 1: with no data, plotLL opens the map and marks the base station
% The first plotLL call in an empty figure makes the map axes (geoaxes)
fcn_plotRoad_plotLL([], [], figNum);
demoAxes = get(demoFigure,'CurrentAxes');
geolimits(demoAxes, mapLimits(1,:), mapLimits(2,:));
fcn_INTERNAL_narrate(demoAxes, [goalText 'with no data, fcn_plotRoad_plotLL([], [], figNum) opens ' ...
    'a satellite map of the Test Track and marks the base station, the ENU origin, with a green star'], ...
    setupText, secondsPerStep);

%% Step 2: the centerline, converted to latitude and longitude, lies on the track
clear lineFormat
lineFormat.Color = [1 1 0];
lineFormat.LineWidth = 2;
h_centerline = fcn_plotRoad_plotLL(centerlineLL, lineFormat, figNum);
geolimits(demoAxes, mapLimits(1,:), mapLimits(2,:));
fcn_INTERNAL_narrate(demoAxes, [goalText 'converted with the GPS class, the centerline lies on ' ...
    'the track in the satellite image: fcn_plotRoad_plotLL(LL, format, figNum)'], setupText, secondsPerStep);

%% Step 3: plotLLI colors each point by a third column, the intensity
set(h_centerline, 'Visible', 'off');
clear pointFormat
pointFormat.Marker = '.';
pointFormat.MarkerSize = 12;
pointFormat.LineStyle = 'none';
distanceColorMap = turbo(256);
h_distance = fcn_plotRoad_plotLLI([centerlineLL distanceFromBase], pointFormat, distanceColorMap, figNum);
geolimits(demoAxes, mapLimits(1,:), mapLimits(2,:));
fcn_INTERNAL_showColorScale(demoAxes, distanceColorMap, distanceFromBase, 'Distance from the base station [m]');
fcn_INTERNAL_narrate(demoAxes, [goalText 'fcn_plotRoad_plotLLI([Lat Lon I], format, colormap, figNum) ' ...
    sprintf('colors each point by I: here, its distance from the base station, %.0f to %.0f m', ...
    min(distanceFromBase), max(distanceFromBase))], setupText, secondsPerStep);

%% Step 4: rings of a given radius in meters, around any point
set(h_distance(isgraphics(h_distance)), 'Visible', 'off');
delete(findobj(demoFigure, 'Type', 'ColorBar'));
set(h_centerline, 'Visible', 'on');
ringColorMap = flipud(autumn(numberOfRings));
fcn_plotRoad_plotLLCircle([pendulumLL 0], ringRadius, [], ringColorMap, [numberOfRings 90], figNum); % center as [lat lon alt]
geolimits(demoAxes, mapLimits(1,:), mapLimits(2,:));
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['fcn_plotRoad_plotLLCircle(center, radius, ...) draws ' ...
    'rings in meters: here, %.0f rings out to %.0f m around the Pendulum, as a radio''s range might be shown'], ...
    numberOfRings, ringRadius)], setupText, secondsPerStep);

%% Step 5: zoomToRegion jumps to a named area of the Test Track: a tour of all of them
% zoomToRegion zooms the figure's current axes, here the one map
for ith_region = 1:numRegions
    fcn_plotRoad_zoomToRegion('Test Track', regionNames{ith_region}, zoomLevelForRegion, figNum);
    if ith_region < numRegions
        secondsToShow = secondsPerRegion;
    else
        secondsToShow = secondsPerStep;
    end
    fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['fcn_plotRoad_zoomToRegion(''Test Track'', regionName, ' ...
        '%.0f, figNum) jumps to a named area at zoom level %.0f: %d of %d, ''%s'''], zoomLevelForRegion, ...
        zoomLevelForRegion, ith_region, numRegions, regionNames{ith_region})], setupText, secondsToShow);
end

%% Step 6: all the named areas at once, one panel each, and an overview
regionLayout = fcn_INTERNAL_showRegionGrid(demoFigure, centerlineLL, regionNames, zoomLevelForRegion, mapLimits);
fcn_INTERNAL_narrate(regionLayout, [goalText sprintf(['all %d named areas at once: each panel is zoomed by one ' ...
    'fcn_plotRoad_zoomToRegion call; the overview numbers them'], numRegions)], setupText, secondsPerStep);

%% Step 7: the summary, then wait for the user
fcn_INTERNAL_narrate(regionLayout, [goalText 'plotLL and plotLLI draw latitude and longitude on a satellite ' ...
    'map; plotLLCircle draws rings in meters; zoomToRegion jumps to a named area'], ...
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

%% fcn_INTERNAL_showRegionGrid
function regionLayout = fcn_INTERNAL_showRegionGrid(demoFigure, centerlineLL, regionNames, zoomLevel, mapLimits)
% Replaces the one map with a grid: an overview of the Test Track on the
% left, and on the right one panel per named region, each zoomed by
% fcn_plotRoad_zoomToRegion itself. The overview's numbered markers sit at
% the centers the panels were zoomed to, so the region list lives only in
% zoomToRegion. The figure is widened to fit 9 maps (kept on the screen).
numRegions = numel(regionNames);
figurePosition = get(demoFigure, 'Position');
screenSize = get(groot, 'ScreenSize');
newWidth = min(1500, screenSize(3) - 40);
newHeight = min(700, screenSize(4) - 120);
newLeft = max(20, min(figurePosition(1), screenSize(3) - newWidth - 20));
newBottom = max(40, min(figurePosition(2), screenSize(4) - newHeight - 80));
set(demoFigure, 'Position', [newLeft newBottom newWidth newHeight]);
clf(demoFigure);
regionLayout = tiledlayout(demoFigure, 2, 6, 'TileSpacing', 'compact', 'Padding', 'compact');

% The panels, 2 rows of 4, right of the overview
tileNumbers = [3 4 5 6 9 10 11 12];
regionCenters = nan(numRegions, 2);
for ith_region = 1:numRegions
    regionAxes = geoaxes(regionLayout);
    regionAxes.Layout.Tile = tileNumbers(ith_region);
    geobasemap(regionAxes, 'satellite');
    hold(regionAxes, 'on');
    geoplot(regionAxes, centerlineLL(:,1), centerlineLL(:,2), '-', 'Color', [1 1 0], 'LineWidth', 1.5);
    set(demoFigure, 'CurrentAxes', regionAxes); % zoomToRegion zooms the current axes
    fcn_plotRoad_zoomToRegion('Test Track', regionNames{ith_region}, zoomLevel, demoFigure.Number);
    regionCenters(ith_region,:) = regionAxes.MapCenter;
    title(regionAxes, sprintf('%d. ''%s''', ith_region, regionNames{ith_region}), 'FontSize', 9, 'Interpreter', 'none');
    regionAxes.LatitudeAxis.TickLabels = {};
    regionAxes.LongitudeAxis.TickLabels = {};
    regionAxes.LatitudeLabel.String = '';
    regionAxes.LongitudeLabel.String = '';
    regionAxes.Scalebar.Visible = 'off';
end

% The overview, 2 by 2 tiles on the left
overviewAxes = geoaxes(regionLayout);
overviewAxes.Layout.Tile = 1;
overviewAxes.Layout.TileSpan = [2 2];
geobasemap(overviewAxes, 'satellite');
hold(overviewAxes, 'on');
geoplot(overviewAxes, centerlineLL(:,1), centerlineLL(:,2), '-', 'Color', [1 1 0], 'LineWidth', 1.5);
geoscatter(overviewAxes, regionCenters(:,1), regionCenters(:,2), 140, [1 0.3 0.3], 'filled', ...
    'MarkerEdgeColor', 'w', 'LineWidth', 1.5);
for ith_region = 1:numRegions
    text(overviewAxes, regionCenters(ith_region,1), regionCenters(ith_region,2), ...
        sprintf('  %d', ith_region), 'Color', 'w', 'FontWeight', 'bold', 'FontSize', 13);
end
geolimits(overviewAxes, mapLimits(1,:), mapLimits(2,:));
title(overviewAxes, sprintf('The Test Track: the %d named areas', numRegions));
overviewAxes.LatitudeLabel.String = '';
overviewAxes.LongitudeLabel.String = '';
end % Ends fcn_INTERNAL_showRegionGrid

%% fcn_INTERNAL_narrate
function fcn_INTERNAL_narrate(demoAxes, assertionText, subtitleText, secondsToShow)
% The step's claim (the assertion) is the title; the subtitle stays the
% same. demoAxes may also be a tiled layout (step 6), titled the same way. Map axes have no X and Y labels (latitude and longitude are on
% the ticks). Then a pause, so the step can be read before the next one
% changes the figure.
title(demoAxes, fcn_INTERNAL_wrap(assertionText, 90), 'Interpreter', 'none', 'FontWeight', 'bold');
subtitle(demoAxes, subtitleText, 'Interpreter', 'none');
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
