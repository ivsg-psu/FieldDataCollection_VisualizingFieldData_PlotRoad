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
% To open it at a chosen panel (as its explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 7; script_demo_plotRoad_testTrackDrive
% The satellite image comes from the internet; without a connection, the
% map is blank (or a street map), but the data still plot.
%
% The data file holds positions only, no radio measurements, so the color
% here is a computed quantity (the distance from each point to the radio),
% and the radio's place is chosen for illustration. With measured data,
% the same calls would show, for example, signal strength.
%
% It shows its work as panels in one figure, played by
% fcn_plotRoad_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. The map panels, the replay included, draw on map axes (geoaxes)
% made in place of the plot axes; the setting flagReplayOnMap = false draws
% the replay in meters East and North of the base station instead. It
% prints nothing to the Command Window. It ends when the reader presses
% Close (or q, or Escape) or closes the figure. Each panel is explained in
% Documents/Documentation_PlotRoad_DemoExplanation_testTrackDrive.md.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.0 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD7): a workflow demo joining the map,
%   % ring, intensity, zoom and animation functions
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0 (template v1.6; PlotRoad W023, D018): the demo is a
%   % list of panels played by fcn_plotRoad_demoPanels. Results are
%   % computed first; each panel redraws the scene from scratch up to its
%   % stage, so the reader can pause, step back and forward;
%   % demoStartPanel opens it at a chosen panel. The helper functions
%   % openDemoFigure, setTitle, narrate, wrap, showBandScale and
%   % waitForUser are gone. Map panels draw on a geoaxes tile in place of
%   % the plot axes, with the map box in the same place in each. The
%   % replay is one panel with one step per frame, each frame a new map
%   % (about 0.27 s a frame, hidden); flagReplayOnMap = false draws it in
%   % ENU meters with animatePlot('plotXYI', ...) instead (about 0.16 s).
%   % The frames where the vehicle comes within the first ring are marks
%   % on the progress bar. The distance bands are named in a legend, not a
%   % color bar, so the map box never shrinks.
% - Each panel's narration starts with its panel number as the
%   % navigator counts it ("Panel 1 (goal):", "Panel 4:", "Panel 7
%   % (summary):"), in place of Goal / Setup / Step k / Summary, which
%   % did not match "Panel n of N" (Sean, T005; bug B004, D022)
% - The colors fade from dark blue (near the radio) to grey (far), as a
%   % signal weakens with distance, still one per band and the same for
%   % the rings and the positions (Sean, T005b, 2026-12-17)
% - The replay keeps one map, in a panel tile ('demoPanels_panelTile'),
%   % for all its frames and redraws only the positions and the vehicle;
%   % before, each frame made a new satellite map, which froze MATLAB on
%   % screen (bug B007, Sean's Q047 C)
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The replay on the map makes its colored positions and the vehicle's
%   % marker once, on the panel's first frame; each frame then only shows
%   % the positions up to it and moves the marker (no plots made or
%   % deleted, no figure() calls). Before, each frame remade five map
%   % plots, each calling figure() (card #2, bug B007, Sean's Q065 A)

% TO-DO:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 3;       % how long each still panel shows while playing
ringRadius = 500;         % radius of the outer ring, in meters
numberOfBands = 5;        % rings, and colors for the distances (here 100 m each)
zoomLevelForRegion = 17;  % map zoom level around the radio
secondsPerFrame = 0.1;    % the replay: how long each frame shows
pointsPerFrame = 20;      % the replay: the drive advances this many points each frame
% The replay is drawn on the map (true): the map and the positions are made
% on the panel's first frame, and each frame after only shows more of them
% (2026-12-18, card #2). If it plays too slowly or flickers on screen, set
% false to draw it in ENU meters on the plot axes instead.
flagReplayOnMap = true;

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_plotRoad_plotLLI','file') || ~exist('fcn_plotRoad_demoPanels','file') || ~exist('GPS','class')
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
goalText = sprintf('%s: one Test Track drive, from positions to a radio map', demoLabel);
if exist('demoStartPanel','var')
    startPanel = demoStartPanel;
    clear demoStartPanel
else
    startPanel = 1;
end

%% The work: every result the panels show, computed first
% The data: a recorded drive, in ENU meters (East and North of the Test
% Track base station), converted to latitude and longitude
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
radioXY = radioENU(1,1:2);

% The computed quantity shown as color: each point's distance to the radio
distanceToRadio = sqrt(sum((driveXY - radioXY).^2,2));
% The colors: dark blue near the radio, fading to grey far from it, as a
% signal's strength fades with distance (Sean, T005b, 2026-12-17: "a dark
% blue that becomes increasingly grey, representing a signal whose
% strength is fading with distance"); reduceColorMap keeps one color per
% band of this 256-color fade
fadeFraction = linspace(0, 1, 256)';
fadingColorMap = (1-fadeFraction)*[0.05 0.15 0.60] + fadeFraction*[0.75 0.75 0.75];
bandColors = fcn_plotRoad_reduceColorMap(fadingColorMap, numberOfBands, -1);
% The color is the distance BAND, the same bands as the rings: band 1 is
% inside the first ring, band 2 between the first and second, and so on;
% points past the last ring are in the last band. As an intensity from 0
% to 1, each band gets exactly one color of bandColors.
bandWidth = ringRadius/numberOfBands;
distanceBand = min(floor(distanceToRadio/bandWidth), numberOfBands-1);
bandIntensity = distanceBand/(numberOfBands-1);
numberWithinFirstRing = sum(distanceToRadio <= bandWidth);

% The names of the bands, for the legend
bandNames = cell(numberOfBands,1);
for ith_band = 1:numberOfBands-1
    bandNames{ith_band} = sprintf('%.0f to %.0f m', (ith_band-1)*bandWidth, ith_band*bandWidth);
end
bandNames{numberOfBands} = sprintf('%.0f m and farther', (numberOfBands-1)*bandWidth);

% The map's limits, fixed from the data, 10% larger, so every map panel
% (but the zoom) has the same view
latitudeRange = [min(driveLL(:,1)) max(driveLL(:,1))];
longitudeRange = [min(driveLL(:,2)) max(driveLL(:,2))];
mapLimits = [latitudeRange + [-1 1]*0.1*diff(latitudeRange); longitudeRange + [-1 1]*0.1*diff(longitudeRange)];

% The replay's frames: frame k shows the positions up to lastPointInFrame(k)
lastPointInFrame = unique([pointsPerFrame:pointsPerFrame:numPoints numPoints])';
numFrames = numel(lastPointInFrame);
% The marks: each time the vehicle comes within the first ring, the frame
% that first shows it there. A click on the progress bar near one lands there.
isInFirstRing = distanceBand == 0;
entryPoints = find(diff([false; isInFirstRing]) == 1);
entryFrames = unique(arrayfun(@(p) find(lastPointInFrame >= p, 1, 'first'), entryPoints))';

% The replay's first narration line, for the map or for meters
if flagReplayOnMap
    replayLine = 'Panel 7: fcn_plotRoad_animatePlot(''plotLLI'', k, ...) replays the drive in time order; the white circle is the vehicle now.';
else
    replayLine = ['Panel 7: fcn_plotRoad_animatePlot(''plotXYI'', k, ...) replays the drive in time order, in meters East and North ' ...
        'of the base station (the same call with ''plotLLI'' does it on the map).'];
end

% The replay's limits, in meters: the drive, the base station and the
% radio, 10% larger
xyRange = [min([driveXY; 0 0; radioXY],[],1); max([driveXY; 0 0; radioXY],[],1)];
xyMargin = 0.1*diff(xyRange,1,1);

% What the drawing function needs, in one structure
sceneData.DriveXY = driveXY;
sceneData.DriveLL = driveLL;
sceneData.DriveLLA = driveLLA;
sceneData.RadioLL = radioLL;
sceneData.RadioXY = radioXY;
sceneData.DistanceToRadio = distanceToRadio;
sceneData.BandIntensity = bandIntensity;
sceneData.BandColors = bandColors;
sceneData.BandNames = bandNames;
sceneData.BandWidth = bandWidth;
sceneData.RingRadius = ringRadius;
sceneData.NumberOfBands = numberOfBands;
sceneData.MapLimits = mapLimits;
sceneData.ZoomLevel = zoomLevelForRegion;
sceneData.FlagReplayOnMap = flagReplayOnMap;
sceneData.LastPointInFrame = lastPointInFrame;
sceneData.EntryFrames = entryFrames;
sceneData.XLimits = xyRange(:,1)' + [-1 1]*xyMargin(1);
sceneData.YLimits = xyRange(:,2)' + [-1 1]*xyMargin(2);

%% The panels: one per step of the story
% Each panel's drawing function draws the whole scene up to that panel
% (its "stage"), from scratch, so any panel can be shown again.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
    fcn_INTERNAL_makePanel({'Panel 1 (goal): take one recorded drive from raw positions to a picture of where a roadside radio could reach it, with a few plotRoad calls.'; ...
    'First, fcn_plotRoad_plotLL([], [], figNum) makes the satellite map of the Test Track and marks the base station (green star).'}, ...
    1, secondsPerStep, drawStage(1), []); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): one recorded drive, %.0f positions in meters East and North of the base station, converted to latitude and longitude with the GPS class.', numPoints); ...
    'The file holds positions only, so the color later is computed: each position''s distance to a radio placed, for illustration, at the Pendulum (magenta diamond).'}, ...
    1, secondsPerStep, drawStage(2), []); ...
    fcn_INTERNAL_makePanel({'Panel 3: fcn_plotRoad_plotTraceLL(LLA, format, 1, figNum) draws the drive (white dots) as one trace;'; ...
    'its third input, 1, marks the start (green circle) and the end (red x). The gaps are messages the vehicle did not record.'}, ...
    1, secondsPerStep, drawStage(3), []); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 4: fcn_plotRoad_plotLLCircle draws %.0f rings around the radio, %.0f m apart, out to %.0f m,', numberOfBands, bandWidth, ringRadius); ...
    sprintf('each in one color of fcn_plotRoad_reduceColorMap(fadingColors, %.0f): dark blue near the radio, fading to grey far away, as a signal weakens.', numberOfBands)}, ...
    1, secondsPerStep, drawStage(4), []); ...
    fcn_INTERNAL_makePanel({'Panel 5: fcn_plotRoad_plotLLI([LL I], format, colors, figNum) colors each position by its distance band to the radio (I, computed):'; ...
    'a position between two rings takes the outer ring''s color; past the last ring, the last color.'}, ...
    1, secondsPerStep, drawStage(5), []); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 6: fcn_plotRoad_zoomToRegion(''Test Track'', ''Pendulum'', %.0f, figNum) zooms in on the radio:', zoomLevelForRegion); ...
    sprintf('%.0f of the %.0f positions were within %.0f m of it (the dark purple dots).', numberWithinFirstRing, numPoints, bandWidth)}, ...
    1, secondsPerStep, drawStage(6), []); ...
    fcn_INTERNAL_makePanel({replayLine; ...
    sprintf('The %.0f blue ticks on the progress bar mark each time the vehicle comes within %.0f m of the radio: click one to jump there.', numel(entryFrames), bandWidth)}, ...
    numFrames, secondsPerFrame, drawStage(7), entryFrames); ...
    fcn_INTERNAL_makePanel({'Panel 8 (summary): plotLL, plotTraceLL, plotLLCircle, plotLLI, zoomToRegion and animatePlot together turn a recorded drive into a map of where it passed near a radio.'; ...
    'Notice: the colors are distance bands that match the rings, so each dot can be read against the ring just outside it.'; ...
    ['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
    1, secondsPerStep, drawStage(5), [])];

%% Play the panels
fcn_plotRoad_demoPanels(panels, Goal=goalText, FigureTag='script_demo_plotRoad_testTrackDrive', StartPanel=startPanel);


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
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction, markSteps)
% One panel, with the fields fcn_plotRoad_demoPanels reads. markSteps
% lists the steps worth jumping to ([] for none).
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
panel.Marks = markSteps;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws the scene up to a stage, from scratch: 1 the map and base station,
% 2 the radio, 3 the drive (plotTraceLL), 4 the rings (plotLLCircle), 5 the
% positions colored by distance band (plotLLI), 6 the same zoomed in on
% the radio (zoomToRegion), 7 the replay, one frame per step
% (animatePlot), on the map or in ENU meters. Every stage but the replay
% in meters draws on a map tile.
if stage == 7
    if sceneData.FlagReplayOnMap
        stepLines = fcn_INTERNAL_drawReplayOnMap(demoAxes, sceneData, stepIndex);
    else
        stepLines = fcn_INTERNAL_drawReplay(demoAxes, sceneData, stepIndex);
    end
    return
end
stepLines = {};
demoFigure = ancestor(demoAxes, 'figure');
figNum = demoFigure.Number;
mapTile = fcn_INTERNAL_makeMapTile(demoAxes);

% The map and the base station (green star): the first plotLL call, with
% no data, loads the satellite image into the current (map) axes
fcn_plotRoad_plotLL([], [], figNum);
legendHandles = geoplot(mapTile, NaN, NaN, '*', 'Color', [0 1 0], 'LineWidth', 3, 'MarkerSize', 10, ...
    'DisplayName', 'Base station');

if stage == 3 || stage == 4
    % The drive as one trace, white dots; the third input, 1, marks the
    % start (green) and the end (red), through fcn_plotRoad_plotHeadTailLL.
    % plotTraceLL takes [latitude longitude altitude].
    driveFormat = struct('Color', [1 1 1], 'Marker', '.', 'MarkerSize', 6, 'LineStyle', 'none');
    h_drive = fcn_plotRoad_plotTraceLL(sceneData.DriveLLA, driveFormat, 1, figNum);
    set(h_drive, 'DisplayName', 'The drive');
    h_start = geoplot(mapTile, NaN, NaN, 'o', 'Color', [0 1 0], 'DisplayName', 'Start');
    h_end = geoplot(mapTile, NaN, NaN, 'x', 'Color', [1 0 0], 'DisplayName', 'End');
    legendHandles = [legendHandles h_drive(1) h_start h_end];
end
if stage >= 4
    % Rings around the radio, one per distance band, innermost first
    ringFormat = struct('LineWidth', 2);
    fcn_plotRoad_plotLLCircle([sceneData.RadioLL 0], sceneData.RingRadius, ringFormat, ...
        sceneData.BandColors, [sceneData.NumberOfBands 90], figNum);
end
if stage >= 5
    % Each position colored by its distance band: one color per band
    pointFormat = struct('Marker', '.', 'MarkerSize', 14, 'LineStyle', 'none');
    fcn_plotRoad_plotLLI([sceneData.DriveLL sceneData.BandIntensity], pointFormat, sceneData.BandColors, figNum);
end
if stage >= 2
    % The radio, on top of everything else
    h_radio = geoplot(mapTile, sceneData.RadioLL(1), sceneData.RadioLL(2), 'd', 'MarkerSize', 10, ...
        'MarkerFaceColor', [1 0 1], 'MarkerEdgeColor', [0 0 0], 'DisplayName', 'The radio (for illustration)');
    legendHandles = [legendHandles h_radio];
end
if stage == 4
    h_rings = geoplot(mapTile, NaN, NaN, '-', 'Color', sceneData.BandColors(1,:), 'LineWidth', 2, ...
        'DisplayName', sprintf('Rings, %.0f m apart', sceneData.BandWidth));
    legendHandles = [legendHandles h_rings];
end
if stage >= 5
    % The bands, named in the legend (a color bar would shrink the map)
    for ith_band = 1:sceneData.NumberOfBands
        h_band = geoplot(mapTile, NaN, NaN, '.', 'MarkerSize', 20, 'Color', sceneData.BandColors(ith_band,:), ...
            'DisplayName', sceneData.BandNames{ith_band});
        legendHandles = [legendHandles h_band]; %#ok<AGROW>
    end
end

% The same view in every map panel, but the zoom (the plotRoad functions
% move the map's center as they plot, so the view is set last)
if stage == 6
    fcn_plotRoad_zoomToRegion('Test Track', 'Pendulum', sceneData.ZoomLevel, figNum);
else
    geolimits(mapTile, sceneData.MapLimits(1,:), sceneData.MapLimits(2,:));
end
% The legend on the map, in its lower left corner (fcn_plotRoad_demoPanels
% places only the plot axes' legend): on grey while it names the white
% drive (panels 3 and 4), on white once it names the fading bands, so the
% grey of the farthest band still shows
if stage == 3 || stage == 4
    legendBackground = [0.7 0.7 0.7];
else
    legendBackground = [1 1 1];
end
legend(mapTile, legendHandles, 'Location', 'southwest', 'Color', legendBackground);
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_makeMapTile
function mapTile = fcn_INTERNAL_makeMapTile(demoAxes)
% Map axes (geoaxes) in place of the plot axes, which are hidden: geoplot
% cannot draw into ordinary axes. The tile takes the plot box's place, so
% the map box is in the same place in every map panel, and its Tag tells
% fcn_plotRoad_demoPanels to delete it before the next step. "hold on"
% first: a plot into axes without it resets them, Tag included.
demoFigure = ancestor(demoAxes, 'figure');
set(demoAxes, 'Visible', 'off');
mapTile = geoaxes(demoFigure, 'Units', get(demoAxes, 'Units'), 'Position', get(demoAxes, 'InnerPosition'), ...
    'Tag', 'demoPanels_tile');
hold(mapTile, 'on');
% The plotRoad functions draw into the figure's current axes
set(demoFigure, 'CurrentAxes', mapTile);
end % Ends fcn_INTERNAL_makeMapTile

%% fcn_INTERNAL_drawReplay
function stepLines = fcn_INTERNAL_drawReplay(demoAxes, sceneData, frameIndex)
% One frame of the replay, in ENU meters on the plot axes: the whole drive
% faint, the rings, the base station and the radio, then the positions up
% to this frame in their band colors, and the vehicle's place now. No
% legend: building one takes longer than the rest of the frame (panel 5's
% legend names the colors), so things are labeled in the plot.
demoFigure = ancestor(demoAxes, 'figure');
set(demoFigure, 'CurrentAxes', demoAxes);
figNum = demoFigure.Number;
lastPoint = sceneData.LastPointInFrame(frameIndex);

% The whole drive, faint, so the reader sees where it is going
plot(demoAxes, sceneData.DriveXY(:,1), sceneData.DriveXY(:,2), '.', 'Color', [0.85 0.85 0.85], 'MarkerSize', 4);

% The rings around the radio, in their band colors, innermost first
ringAngles = linspace(0, 2*pi, 91)';
for ith_ring = 1:sceneData.NumberOfBands
    ringRadius = ith_ring*sceneData.BandWidth;
    plot(demoAxes, sceneData.RadioXY(1) + ringRadius*cos(ringAngles), sceneData.RadioXY(2) + ringRadius*sin(ringAngles), ...
        '-', 'Color', sceneData.BandColors(ith_ring,:), 'LineWidth', 1.5);
end

% The positions so far, in their band colors: animatePlot with timeIndex
% 0 sets up the colored points (hidden), then with timeIndex k shows the
% points up to k
pointFormat = struct('Marker', '.', 'MarkerSize', 12, 'LineStyle', 'none');
replayData = [sceneData.DriveXY sceneData.BandIntensity];
h_replay = fcn_plotRoad_animatePlot('plotXYI', 0, [], replayData, pointFormat, sceneData.BandColors, figNum);
fcn_plotRoad_animatePlot('plotXYI', lastPoint, h_replay, replayData, pointFormat, sceneData.BandColors, figNum);

% The vehicle now, the base station and the radio, each labeled
vehicleXY = sceneData.DriveXY(lastPoint,:);
plot(demoAxes, vehicleXY(1), vehicleXY(2), 'o', 'MarkerSize', 12, 'LineWidth', 2, 'Color', [0 0 0]);
text(demoAxes, vehicleXY(1), vehicleXY(2), '   vehicle', 'FontWeight', 'bold', 'Clipping', 'on');
plot(demoAxes, 0, 0, 'k+', 'MarkerSize', 14, 'LineWidth', 2);
text(demoAxes, 0, 0, '   base station', 'Clipping', 'on');
plot(demoAxes, sceneData.RadioXY(1), sceneData.RadioXY(2), 'd', 'MarkerSize', 10, ...
    'MarkerFaceColor', [1 0 1], 'MarkerEdgeColor', [0 0 0]);
text(demoAxes, sceneData.RadioXY(1), sceneData.RadioXY(2), '   radio', 'Clipping', 'on');

% The same view and labels in every frame (the plotRoad functions set
% their own title and labels each time they plot)
grid(demoAxes, 'on');
axis(demoAxes, 'equal');
xlim(demoAxes, sceneData.XLimits);
ylim(demoAxes, sceneData.YLimits);
xlabel(demoAxes, 'East of the base station [m]');
ylabel(demoAxes, 'North of the base station [m]');
title(demoAxes, '');
stepLines = fcn_INTERNAL_replayLines(sceneData, frameIndex);
end % Ends fcn_INTERNAL_drawReplay

%% fcn_INTERNAL_drawReplayOnMap
function stepLines = fcn_INTERNAL_drawReplayOnMap(demoAxes, sceneData, frameIndex)
% One frame of the replay on the map (flagReplayOnMap true). Everything is
% made once, on the panel's first frame, in a panel tile that
% fcn_plotRoad_demoPanels keeps for all the panel's frames (Tag
% 'demoPanels_panelTile'): the map, the rings, the radio, the colored
% positions (animatePlot('plotLLI', 0, ...), which makes them hidden) and
% the vehicle's marker. Each frame after only shows the positions up to it
% (animatePlot('plotLLI', k, handles, ...), which changes data only) and
% moves the marker: nothing is made or deleted, no figure() is called, and
% the view is set once. Before (2026-12-17), every frame remade the
% positions, five map plots through plotLLI and plotLL, each calling
% figure(), which on screen kept MATLAB busy long after the demo (bug
% B007; card #2 fix, Sean's Q065 A).
demoFigure = ancestor(demoAxes, 'figure');
figNum = demoFigure.Number;
set(demoAxes, 'Visible', 'off');
pointFormat = struct('Marker', '.', 'MarkerSize', 14, 'LineStyle', 'none');
replayData = [sceneData.DriveLL sceneData.BandIntensity];
mapTile = findall(demoFigure, 'Type', 'geoaxes', 'Tag', 'demoPanels_panelTile');
if isempty(mapTile) || ~isappdata(mapTile, 'replayHandles')
    delete(mapTile);
    mapTile = geoaxes(demoFigure, 'Units', get(demoAxes, 'Units'), 'Position', get(demoAxes, 'InnerPosition'), ...
        'Tag', 'demoPanels_panelTile');
    hold(mapTile, 'on');
    set(demoFigure, 'CurrentAxes', mapTile);
    fcn_plotRoad_plotLL([], [], figNum);
    fcn_plotRoad_plotLLCircle([sceneData.RadioLL 0], sceneData.RingRadius, struct('LineWidth', 2), ...
        sceneData.BandColors, [sceneData.NumberOfBands 90], figNum);
    geoplot(mapTile, sceneData.RadioLL(1), sceneData.RadioLL(2), 'd', 'MarkerSize', 10, ...
        'MarkerFaceColor', [1 0 1], 'MarkerEdgeColor', [0 0 0]);
    % The positions, made once (hidden) and kept with the map
    h_replay = fcn_plotRoad_animatePlot('plotLLI', 0, [], replayData, pointFormat, sceneData.BandColors, figNum);
    h_vehicle = geoplot(mapTile, NaN, NaN, 'o', 'MarkerSize', 12, 'LineWidth', 2, 'Color', [1 1 1]);
    setappdata(mapTile, 'replayHandles', h_replay);
    setappdata(mapTile, 'replayVehicle', h_vehicle);
    geolimits(mapTile, sceneData.MapLimits(1,:), sceneData.MapLimits(2,:));
else
    h_replay = getappdata(mapTile, 'replayHandles');
    h_vehicle = getappdata(mapTile, 'replayVehicle');
end
lastPoint = sceneData.LastPointInFrame(frameIndex);
fcn_plotRoad_animatePlot('plotLLI', lastPoint, h_replay, replayData, pointFormat, sceneData.BandColors, figNum);
set(h_vehicle, 'LatitudeData', sceneData.DriveLL(lastPoint,1), 'LongitudeData', sceneData.DriveLL(lastPoint,2));
stepLines = fcn_INTERNAL_replayLines(sceneData, frameIndex);
end % Ends fcn_INTERNAL_drawReplayOnMap

%% fcn_INTERNAL_replayLines
function stepLines = fcn_INTERNAL_replayLines(sceneData, frameIndex)
% The narration for one frame of the replay: where the vehicle is, and,
% at a mark, which pass near the radio this is
lastPoint = sceneData.LastPointInFrame(frameIndex);
stepLines = {sprintf('Position %.0f of %.0f: %.0f m from the radio.', lastPoint, size(sceneData.DriveXY,1), ...
    sceneData.DistanceToRadio(lastPoint))};
passNumber = find(sceneData.EntryFrames == frameIndex, 1);
if ~isempty(passNumber)
    stepLines{end+1} = sprintf('Pass %.0f: the vehicle comes within %.0f m of the radio.', passNumber, sceneData.BandWidth);
end
end % Ends fcn_INTERNAL_replayLines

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
