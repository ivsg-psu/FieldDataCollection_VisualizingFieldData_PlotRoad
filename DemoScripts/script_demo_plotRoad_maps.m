%% script_demo_plotRoad_maps
% Demo: plotting on a map. The Test Track centerline, converted from
% meters East and North to latitude and longitude, is drawn over a
% satellite image with fcn_plotRoad_plotLL and fcn_plotRoad_plotLLI; rings
% around a point come from fcn_plotRoad_plotLLCircle, and
% fcn_plotRoad_zoomToRegion jumps to the named areas of the Test Track,
% one after another, then shows them all at once, a small map each.
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_maps
% To open it at a chosen panel (as its explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 6; script_demo_plotRoad_maps
% The satellite image comes from the internet; without a connection, the
% map is blank (or a street map), but the data still plot.
%
% It shows its work as panels in one figure, played by
% fcn_plotRoad_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. It prints nothing to the Command Window. It ends when the reader
% presses Close (or q, or Escape) or closes the figure. Each panel is
% explained in Documents/Documentation_PlotRoad_DemoExplanation_maps.md.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.0 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD3), from the plotLL, plotLLI,
%   plotLLCircle and zoomToRegion sections of script_demo_plotRoad
% - Step 5 tours all 8 named regions; a new step 6 shows them at once,
%   an overview and one panel each (Sean's idea, prototype approved as
%   Q024 A)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0 (template v1.6; PlotRoad W023, D018): the demo is a
%   % list of panels played by fcn_plotRoad_demoPanels. Results are
%   % computed first; each panel redraws the scene from scratch up to its
%   % stage, so the reader can pause, step back and forward;
%   % demoStartPanel opens it at a chosen panel. The navigator's axes are
%   % Cartesian, so each map panel draws on map axes (geoaxes) made in the
%   % same place and tagged 'demoPanels_tile'. The tour of the 8 named
%   % areas is one panel with a step per area; the side-by-side grid
%   % (D016) fits inside the demo's figure instead of widening it. The
%   % helper functions openDemoFigure, narrate, wrap and waitForUser are
%   % gone. plotLLI uses 32 colors (was 256), since each panel is redrawn.
% - Each panel's narration starts with its panel number as the
%   % navigator counts it ("Panel 1 (goal):", "Panel 4:", "Panel 7
%   % (summary):"), in place of Goal / Setup / Step k / Summary, which
%   % did not match "Panel n of N" (Sean, T005; bug B004, D022)
% - The rings are drawn in panel 5 only, no longer in the panels after it
%   % (Sean, T005b, 2026-12-17)

% TO-DO:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 3;      % how long each panel shows while playing
secondsPerRegion = 1.5;  % the tour (panel 6): seconds at each area (the last stays secondsPerStep)
keepEveryNth = 10;       % points kept from the centerline (every 10th), for speed
ringRadius = 150;        % panel 5: radius of the outer ring, in meters
numberOfRings = 6;       % panel 5: rings, from the center out to ringRadius
zoomLevelForRegion = 18; % panels 6 and 7: map zoom level for the named areas
% Panels 6 and 7: the Test Track areas fcn_plotRoad_zoomToRegion knows (the
% list is in its header). Spaces and capitals are allowed: the function
% removes them.
regionNames = {'Bridge', 'Pendulum', 'Vegetation Site One', 'Vegetation Site Two', ...
    'Nominal Site', 'Vehicle Durability Course', 'Crash Test Course', 'Vehicle Handling Area'};

%% Check that this repo is set up
% Demo scripts use the repo's functions and its libraries (the GPS class
% comes from GPSClass), so the path must be set first.
if ~exist('fcn_plotRoad_plotLL','file') || ~exist('fcn_plotRoad_demoPanels','file') || ~exist('GPS','class')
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
goalText = sprintf('%s: plot road data on a satellite map, in latitude and longitude', demoLabel);
if exist('demoStartPanel','var')
    startPanel = demoStartPanel;
    clear demoStartPanel
else
    startPanel = 1;
end

%% The work: every result the panels show, computed first
% The data: the Test Track centerline, in ENU coordinates: meters East and
% North of the Test Track base station. Every 10th point is kept, for
% speed.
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

% The intensity used in panel 4: each point's distance from the base
% station, in meters (computed here, not measured)
distanceFromBase = sqrt(sum(centerlineXY.^2,2));

% The colormaps. plotLLI makes one plot per color, and each panel is
% redrawn from scratch whenever the reader steps to it, so 32 colors, not
% 256. The rings: yellow (inside) to red (outside).
distanceColorMap = turbo(32);
ringColorMap = flipud(autumn(numberOfRings));

% Panel 5's ring center: the Large Impact Pendulum, as
% fcn_plotRoad_zoomToRegion has it
pendulumLL = [40.864488410607457 -77.830725795805066];

% Map limits from the data, 10% larger, so panels 1 to 5 have the same view
latitudeRange = [min(centerlineLL(:,1)) max(centerlineLL(:,1))];
longitudeRange = [min(centerlineLL(:,2)) max(centerlineLL(:,2))];
mapLimits = [latitudeRange + [-1 1]*0.1*diff(latitudeRange); longitudeRange + [-1 1]*0.1*diff(longitudeRange)];

% What the drawing function needs, in one structure
sceneData.CenterlineLL = centerlineLL;
sceneData.DistanceFromBase = distanceFromBase;
sceneData.DistanceColorMap = distanceColorMap;
sceneData.RingColorMap = ringColorMap;
sceneData.RingRadius = ringRadius;
sceneData.NumberOfRings = numberOfRings;
sceneData.PendulumLL = pendulumLL;
sceneData.RegionNames = regionNames;
sceneData.ZoomLevel = zoomLevelForRegion;
sceneData.MapLimits = mapLimits;
numRegions = numel(regionNames);

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
    fcn_INTERNAL_makePanel({'Panel 1 (goal): draw road data on a satellite map, in latitude and longitude, with one plotRoad call per data set,'; ...
    'then jump to the named areas of the Test Track.'}, ...
    1, secondsPerStep, drawStage(1)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): the Test Track centerline, %.0f points (every %.0fth), converted from meters East and North of the base station to latitude and longitude by the GPS class.', numPoints, keepEveryNth); ...
    'With no data, fcn_plotRoad_plotLL([], [], figNum) opens a satellite map of the Test Track and marks the base station, the ENU origin, with a green star.'}, ...
    1, secondsPerStep, drawStage(2)); ...
    fcn_INTERNAL_makePanel({'Panel 3: fcn_plotRoad_plotLL(LL, format, figNum) draws the centerline: converted with the GPS class, it lies on the track in the satellite image.'; ...
    'The format is a string, a color [R G B], or a structure of line properties, as in fcn_plotRoad_plotXY.'}, ...
    1, secondsPerStep, drawStage(3)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 4: fcn_plotRoad_plotLLI([Lat Lon I], format, colormap, figNum) colors each point by I: here, its distance from the base station, %.0f to %.0f m.', ...
    min(distanceFromBase), max(distanceFromBase))}, ...
    1, secondsPerStep, drawStage(4)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 5: fcn_plotRoad_plotLLCircle(center, radius, format, colormap, [rings points], figNum) draws rings in meters: here, %.0f rings out to %.0f m around the Pendulum,', ...
    numberOfRings, ringRadius); ...
    'as a roadside radio''s range might be shown.'}, ...
    1, secondsPerStep, drawStage(5)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 6: fcn_plotRoad_zoomToRegion(''Test Track'', regionName, %.0f, figNum) jumps to a named area of the Test Track at zoom level %.0f: a tour of all %d.', ...
    zoomLevelForRegion, zoomLevelForRegion, numRegions)}, ...
    numRegions, [secondsPerRegion*ones(1,numRegions-1) secondsPerStep], drawStage(6)); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 7: all %d named areas at once: each small map is zoomed by one fcn_plotRoad_zoomToRegion call, and the overview (left) numbers them.', numRegions)}, ...
    1, secondsPerStep, drawStage(7)); ...
    fcn_INTERNAL_makePanel({'Panel 8 (summary): plotLL and plotLLI draw latitude and longitude on a satellite map, plotLLCircle draws rings in meters, and zoomToRegion jumps to a named area.'; ...
    'Notice: every call draws into the figure''s current map axes, so the calls add to one map, and zoomToRegion moves whichever map is current.'; ...
    ['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
    1, secondsPerStep, drawStage(7))];

%% Play the panels
fcn_plotRoad_demoPanels(panels, Goal=goalText, FigureTag='script_demo_plotRoad_maps', StartPanel=startPanel);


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
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws the scene up to a stage: 1 the goal (the satellite map alone), 2
% the base station (plotLL with no data), 3 the centerline (plotLL), 4 the
% points colored by distance (plotLLI), 5 rings around the Pendulum
% (plotLLCircle), 6 the tour of the named areas (zoomToRegion, one area
% per step), 7 all the areas at once, a small map each.
%
% The navigator's axes (demoAxes) are ordinary axes, and a map cannot be
% drawn into them, so they are hidden and the map goes on map axes
% (geoaxes) made in the same place. Each is tagged 'demoPanels_tile', so
% the navigator deletes it before the next step is drawn.
stepLines = {};
demoFigure = ancestor(demoAxes, 'figure');
figNum = demoFigure.Number;
set(demoAxes, 'Visible', 'off');

if stage >= 7
    fcn_INTERNAL_drawRegionGrid(demoFigure, sceneData);
    return
end

% The one map, with its plot box exactly where the navigator's axes have
% theirs, so the box never moves from panel to panel
mapBox = get(demoAxes, 'InnerPosition');
mapAxes = geoaxes(demoFigure, 'Units', get(demoAxes, 'Units'), 'Position', mapBox, ...
    'PositionConstraint', 'innerposition', 'Tag', 'demoPanels_tile');
hold(mapAxes, 'on'); % before any plot: a plot without hold resets the axes, Tag included
% The plotRoad functions take a figure number and draw into that figure's
% current axes, so the map axes are made current first
set(demoFigure, 'CurrentAxes', mapAxes);

legendHandles = [];
if stage == 1
    % The goal: the satellite map alone
    geobasemap(mapAxes, 'satellite');
else
    % With no data, plotLL loads the satellite map and marks the base
    % station (the ENU origin) with a green star
    fcn_plotRoad_plotLL([], [], figNum);
    h_base = findobj(mapAxes, 'Type', 'line');
    set(h_base(1), 'DisplayName', 'The base station (ENU origin): fcn\_plotRoad\_plotLL([], [], figNum)');
    legendHandles = h_base(1);
end
if stage == 3 || stage >= 5
    % The centerline, a yellow line: the format is a structure here
    lineFormat = struct('Color', [1 1 0], 'LineWidth', 2);
    h_centerline = fcn_plotRoad_plotLL(sceneData.CenterlineLL, lineFormat, figNum);
    set(h_centerline, 'DisplayName', 'The centerline: fcn\_plotRoad\_plotLL(LL, format, figNum)');
    legendHandles = [legendHandles h_centerline];
end
if stage == 4
    % Each point colored by its distance from the base station
    pointFormat = struct('Marker', '.', 'MarkerSize', 12, 'LineStyle', 'none');
    fcn_plotRoad_plotLLI([sceneData.CenterlineLL sceneData.DistanceFromBase], pointFormat, sceneData.DistanceColorMap, figNum);
    fcn_INTERNAL_showColorScale(mapAxes, mapBox, sceneData.DistanceColorMap, sceneData.DistanceFromBase);
end
if stage == 5
    % Rings in meters around the Pendulum, in panel 5 only (Sean, T005b,
    % 2026-12-17: "the rings that show up in panel 5 should only be in
    % panel 5"); the center is [lat lon alt]
    h_rings = fcn_plotRoad_plotLLCircle([sceneData.PendulumLL 0], sceneData.RingRadius, [], ...
        sceneData.RingColorMap, [sceneData.NumberOfRings 90], figNum);
    set(h_rings(end), 'DisplayName', sprintf('Rings out to %.0f m: fcn\\_plotRoad\\_plotLLCircle', sceneData.RingRadius));
    legendHandles = [legendHandles h_rings(end)];
end

% The view: the tour jumps to one named area per step; every other panel
% has the same view (the plotRoad calls move the map's center and zoom, so
% the limits are set after them)
if stage == 6
    regionName = sceneData.RegionNames{stepIndex};
    fcn_plotRoad_zoomToRegion('Test Track', regionName, sceneData.ZoomLevel, figNum);
    stepLines = {sprintf('Area %.0f of %.0f: ''%s''', stepIndex, numel(sceneData.RegionNames), regionName)};
else
    geolimits(mapAxes, sceneData.MapLimits(1,:), sceneData.MapLimits(2,:));
end
if ~isempty(legendHandles)
    fcn_INTERNAL_placeMapLegend(demoFigure, mapAxes, legendHandles);
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_drawRegionGrid
function fcn_INTERNAL_drawRegionGrid(demoFigure, sceneData)
% All the named areas at once (D016): on the left, an overview of the
% Test Track with a numbered marker for each area; on the right, a small
% map per area, 2 rows of 4, each zoomed by fcn_plotRoad_zoomToRegion
% itself. The overview's markers sit at the centers the small maps were
% zoomed to, so the list of places lives only in zoomToRegion. Every map
% is tagged 'demoPanels_tile', and all of them fit in the space between
% the narration at the top and the control strip at the bottom, in
% normalized units, so they grow with the figure.
regionNames = sceneData.RegionNames;
numRegions = numel(regionNames);
figurePixels = getpixelposition(demoFigure);
gridBottom = (170 + 2 + 14)/figurePixels(4); % just above the control strip and its line
gridTop = 0.77;                              % just under the narration
titleRoom = 30/figurePixels(4);              % room for each map's title, two lines
overviewWidth = 0.30;
regionsLeft = 0.35;
columnWidth = (0.98 - regionsLeft)/4;
rowHeight = (gridTop - gridBottom)/2;
lineColor = [1 1 0];

% The small maps, 2 rows of 4, right of the overview
regionCenters = nan(numRegions, 2);
for ith_region = 1:numRegions
    columnIndex = mod(ith_region-1, 4);
    rowIndex = floor((ith_region-1)/4); % 0 is the top row
    regionBox = [regionsLeft + columnIndex*columnWidth + 0.005, ...
        gridTop - (rowIndex+1)*rowHeight + 0.005, columnWidth - 0.01, rowHeight - titleRoom - 0.01];
    regionAxes = geoaxes(demoFigure, 'Units', 'normalized', 'Position', regionBox, ...
        'PositionConstraint', 'innerposition', 'Tag', 'demoPanels_tile');
    hold(regionAxes, 'on'); % before any plot, so the Tag stays
    geobasemap(regionAxes, 'satellite');
    geoplot(regionAxes, sceneData.CenterlineLL(:,1), sceneData.CenterlineLL(:,2), '-', 'Color', lineColor, 'LineWidth', 1.5);
    set(demoFigure, 'CurrentAxes', regionAxes); % zoomToRegion zooms the current axes
    fcn_plotRoad_zoomToRegion('Test Track', regionNames{ith_region}, sceneData.ZoomLevel, demoFigure.Number);
    regionCenters(ith_region,:) = regionAxes.MapCenter;
    % The title: the number, then the name to type, wrapped to fit the
    % small map
    title(regionAxes, fcn_INTERNAL_wrapTitle(sprintf('%.0f. ''%s''', ith_region, regionNames{ith_region}), 18), ...
        'FontSize', 8, 'FontWeight', 'normal', 'Interpreter', 'none');
    fcn_INTERNAL_plainMap(regionAxes);
end

% The overview, on the left
overviewBox = [0.02 gridBottom overviewWidth gridTop - gridBottom - titleRoom];
overviewAxes = geoaxes(demoFigure, 'Units', 'normalized', 'Position', overviewBox, ...
    'PositionConstraint', 'innerposition', 'Tag', 'demoPanels_tile');
hold(overviewAxes, 'on');
geobasemap(overviewAxes, 'satellite');
geoplot(overviewAxes, sceneData.CenterlineLL(:,1), sceneData.CenterlineLL(:,2), '-', 'Color', lineColor, 'LineWidth', 1.5);
geoscatter(overviewAxes, regionCenters(:,1), regionCenters(:,2), 90, [1 0.3 0.3], 'filled', ...
    'MarkerEdgeColor', 'w', 'LineWidth', 1.5);
for ith_region = 1:numRegions
    text(overviewAxes, regionCenters(ith_region,1), regionCenters(ith_region,2), ...
        sprintf('  %.0f', ith_region), 'Color', 'w', 'FontWeight', 'bold', 'FontSize', 11);
end
geolimits(overviewAxes, sceneData.MapLimits(1,:), sceneData.MapLimits(2,:));
title(overviewAxes, sprintf('The Test Track: the %.0f named areas', numRegions), 'FontSize', 9);
fcn_INTERNAL_plainMap(overviewAxes);
end % Ends fcn_INTERNAL_drawRegionGrid

%% fcn_INTERNAL_wrapTitle
function titleLines = fcn_INTERNAL_wrapTitle(titleText, maxCharacters)
% Splits a title into lines of at most maxCharacters, at spaces (a single
% word longer than that keeps its own line)
words = strsplit(titleText, ' ');
titleLines = words(1);
for ith_word = 2:numel(words)
    candidate = [titleLines{end} ' ' words{ith_word}];
    if length(candidate) <= maxCharacters
        titleLines{end} = candidate;
    else
        titleLines{end+1} = words{ith_word}; %#ok<AGROW>
    end
end
end % Ends fcn_INTERNAL_wrapTitle

%% fcn_INTERNAL_plainMap
function fcn_INTERNAL_plainMap(mapAxes)
% A small map without tick labels, axis labels or scale bar, so the map
% itself fills its box
mapAxes.LatitudeAxis.TickLabels = {};
mapAxes.LongitudeAxis.TickLabels = {};
mapAxes.LatitudeLabel.String = '';
mapAxes.LongitudeLabel.String = '';
mapAxes.Scalebar.Visible = 'off';
end % Ends fcn_INTERNAL_plainMap

%% fcn_INTERNAL_placeMapLegend
function fcn_INTERNAL_placeMapLegend(demoFigure, mapAxes, legendHandles)
% The navigator places only its own axes' legend, so a map's legend is
% placed here, the same way: horizontal, centered, in the band just above
% the control strip, in one row (or two if one is wider than the figure).
% Location 'none' keeps MATLAB from shrinking the map to make room.
figurePixels = getpixelposition(demoFigure);
legendHandle = legend(mapAxes, legendHandles, 'Orientation', 'horizontal', 'Location', 'none', ...
    'NumColumns', numel(legendHandles), 'AutoUpdate', 'off');
set(legendHandle, 'Units', 'pixels');
legendPixels = get(legendHandle, 'Position');
if legendPixels(3) > figurePixels(3) - 20 && numel(legendHandles) > 1
    set(legendHandle, 'NumColumns', ceil(numel(legendHandles)/2));
    legendPixels = get(legendHandle, 'Position');
end
set(legendHandle, 'Position', [(figurePixels(3) - legendPixels(3))/2, 170 + 2 + 6, legendPixels(3), legendPixels(4)]);
set(legendHandle, 'Units', 'normalized');
end % Ends fcn_INTERNAL_placeMapLegend

%% fcn_INTERNAL_showColorScale
function fcn_INTERNAL_showColorScale(mapAxes, mapBox, colorMapMatrix, intensityValues)
% A color bar that matches the colors plotLLI used, from the smallest
% intensity to the largest. plotLLI rounds each point to the NEAREST
% color, so the first and last colors cover half-width bands at the ends:
% the bar shows them half as wide, by listing every middle color twice.
% The bar sits just right of the map, and the map is put back in its box
% (a color bar would otherwise shrink it).
numColors = size(colorMapMatrix,1);
bandIndices = [1, repelem(2:numColors-1, 2), numColors];
colormap(mapAxes, colorMapMatrix(bandIndices,:));
clim(mapAxes, [min(intensityValues) max(intensityValues)]);
colorBar = colorbar(mapAxes);
colorBar.Label.String = 'Distance from the base station [m]';
set(mapAxes, 'Position', mapBox);
set(colorBar, 'Units', get(mapAxes, 'Units'), 'Position', [mapBox(1) + mapBox(3) + 0.01, mapBox(2), 0.02, mapBox(4)]);
end % Ends fcn_INTERNAL_showColorScale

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
