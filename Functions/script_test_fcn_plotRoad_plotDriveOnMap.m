%% script_test_fcn_plotRoad_plotDriveOnMap
% This is a script to exercise the function:
% fcn_plotRoad_plotDriveOnMap
% This function was written on 2026_12_18 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_plotRoad_plotDriveOnMap
%   % * First write (W021, release A), from VDClass's
%   %   script_test_fcn_VD_plotDriveOnMap (its BUG case 90001, VDClass bug
%   %   B012, kept as it was), plus a drifting-car case (the nose follows
%   %   Yaw, not the direction of travel: Sean, 2026-12-18 00:07). GIF and
%   %   PNG files go to tempdir. Each section makes its own inputs.
%   % * Release B (Q066 A): DEMO case 10003 (View "all", reference
%   %   curves, distance marks), TEST cases 20005 (the route view's panel,
%   %   against time and against distance; automatic marks and their color)
%   %   and 20006 (Animate in each color ramp), and three error IDs
%
% 2026_12_19 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_plotRoad_plotDriveOnMap
%   % * W031 (menu demo 8): TEST case 20008 (Parent, Position, AxesTag,
%   %   the compact layout chosen by the space and forced off, and
%   %   DrawAtTime, also after the figure is closed), and the error IDs
%   %   badParent, badPosition and badCompact
%
% 2026_12_20 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_plotRoad_plotDriveOnMap
%   % * W034: TEST case 20008 also checks that DrawAtTime's second time
%   %   loads the camera's tiles first, that the camera's ticks stay inside
%   %   its map with the limits read only once, and that the panel's legend
%   %   shows a stand-in dot; new TEST case 20009: place names stay inside
%   %   the route map, and no distance label sits on a place (Q092 A)

% TO-DO:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu
% - (none)

%% Set up the workspace

close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% DEMO figures start with 1

close all;
fprintf(1,'Figure: 1XXXX: DEMO cases\n');

%% DEMO case: the route view of a 10 s drive, colored by speed

figNum = 10001;
titleString = sprintf('DEMO case: the route view of a 10 s drive north from the Reber Building, colored by speed');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% The drive: positions (m, east and north of the reference point), the
% heading (rad from East), and a value to color by (speed in mph)
times = (0:0.05:10)';
drive = struct('Time', times, 'X', 2*times, 'Y', 1.5*times.^2 + 5*times, ...
    'Yaw', atan2(3*times+5, 2), 'Value', hypot(2, 3*times+5)/0.44704);

% drive: the structure above; [40.793427 -77.864420]: the reference
% point's latitude and longitude; View="route": the whole route;
% ValueLabel: the colorbar's label; Places: a name to write on the map;
% FigNum=figNum: the figure to draw in
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="route", ...
    ValueLabel="Speed (mph)", Places=struct('Name', "Reber Building", 'LatLon', [40.793427 -77.864420]), ...
    FigNum=figNum);

% Check results: one latitude and longitude per time, starting at the
% reference point and going north; the figure drawn, with a colorbar
assert(isequal(size(plotInfo.DriveLatLon), [numel(times) 2]));
assert(max(abs(plotInfo.DriveLatLon(1,:) - [40.793427 -77.864420])) < 1E-9);
assert(plotInfo.DriveLatLon(end,1) > plotInfo.DriveLatLon(1,1));
thisFigure = findall(groot,'Type','figure','Number',figNum);
assert(isscalar(findall(thisFigure,'Type','colorbar')));

%% DEMO case: the follow view, the car drawn to scale, its wheels steering

figNum = 10002;
titleString = sprintf('DEMO case: the follow view of the same drive, the car drawn to scale');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

times = (0:0.05:10)';
drive = struct('Time', times, 'X', 2*times, 'Y', 1.5*times.^2 + 5*times, ...
    'Yaw', atan2(3*times+5, 2), 'Value', hypot(2, 3*times+5)/0.44704, 'SteeringAngle', 0.1*sin(times));
% The car's sizes (m): center of gravity to front axle A and rear axle B,
% track width, tire radius (a 2013 Toyota Prius, roughly)
carSize = struct('A', 1.07, 'B', 1.63, 'TrackWidth', 1.53, 'TireRadius', 0.31);

% View="follow": the camera follows the car; VehicleSize=carSize: the
% car's sizes; SteeringDrawGain=4: the front wheels drawn at 4 times their
% angle, so they can be seen to turn; ShowTime=5: the moment shown
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="follow", ...
    VehicleSize=carSize, SteeringDrawGain=4, ValueLabel="Speed (mph)", ShowTime=5, FigNum=figNum);

% Check results: the figure drawn, the map about 44 m across (the default
% window) and centered on the car at t = 5 s
thisFigure = findall(groot,'Type','figure','Number',figNum);
mapAxes = findall(thisFigure,'Type','geoaxes');
[latitudeLimits, longitudeLimits] = geolimits(mapAxes);
assert(abs(diff(longitudeLimits)*111320*cosd(40.793427) - 44) < 0.5);
assert(max(abs([mean(latitudeLimits) mean(longitudeLimits)] - plotInfo.DriveLatLon(times==5,:))) < 1E-6);

%% DEMO case: all three views in one figure: the route, the camera on the car, and speed against distance

figNum = 10003;
titleString = sprintf('DEMO case: the route, the camera on the car, and speed against distance, in one figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

times = (0:0.05:10)';
speeds = hypot(2, 3*times+5);                       % m/s
drive = struct('Time', times, 'X', 2*times, 'Y', 1.5*times.^2 + 5*times, ...
    'Yaw', atan2(3*times+5, 2), 'Value', speeds/0.44704, 'SteeringAngle', 0.1*sin(times), ...
    'Station', cumtrapz(times, speeds));            % distance along the route, m
carSize = struct('A', 1.07, 'B', 1.63, 'TrackWidth', 1.53, 'TireRadius', 0.31);
% Curves to draw behind the speed on the panel: a plan, and a limit
referenceCurves = struct('Name', {'speed plan', 'speed limit'}, ...
    'X', {[0 drive.Station(end)], []}, 'Y', {[10 70], 50}, 'Style', {'-', '--'});

% View="all": both maps and the panel; ReferenceCurves: the curves behind
% the speed; DistanceMarkStep=50: a mark every 50 m along the route,
% matched by the panel's ticks; CreditText: the map data's credit line
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="all", VehicleSize=carSize, ...
    ValueLabel="Speed (mph)", ReferenceCurves=referenceCurves, DistanceMarkStep=50, ...
    CreditText="Map data (c) OpenStreetMap contributors (ODbL)", FigNum=figNum);

% Check results: two maps and the panel; the panel's ticks are the marks;
% one colorbar shared by both maps
thisFigure = findall(groot,'Type','figure','Number',figNum);
assert(numel(findall(thisFigure,'Type','geoaxes'))==2);
panelAxes = findall(thisFigure,'Type','axes');
assert(isscalar(panelAxes));
assert(isequal(xticks(panelAxes), 0:50:50*floor(drive.Station(end)/50)));
assert(isscalar(findall(thisFigure,'Type','colorbar')));
assert(numel(findall(thisFigure,'Tag','distanceMark')) >= 1);

%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  _______ ______  _____ _______ _____
% |__   __|  ____|/ ____|__   __/ ____|
%    | |  | |__  | (___    | | | (___
%    | |  |  __|  \___ \   | |  \___ \
%    | |  | |____ ____) |  | |  ____) |
%    |_|  |______|_____/   |_| |_____/
%
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=TESTS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TEST figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% Test case: GIF and PNG files of each view, drawn in hidden figures (FigNum empty)

figNum = 20001;
titleString = sprintf('Test case: GIF and PNG files of each view, no figure on the screen');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

times = (0:0.1:4)';
drive = struct('Time', times, 'X', zeros(41,1), 'Y', 14*times, 'Yaw', pi/2*ones(41,1), 'Value', 14*ones(41,1)/0.44704);
carSize = struct('A', 1.07, 'B', 1.63, 'TrackWidth', 1.53, 'TireRadius', 0.31);
figuresBefore = numel(findall(groot, 'Type', 'figure'));
gifFile = fullfile(tempdir, 'script_test_fcn_plotRoad_plotDriveOnMap_route.gif');
pngFile = fullfile(tempdir, 'script_test_fcn_plotRoad_plotDriveOnMap_route.png');
routeInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420 0], View="route", ColorRamp="blue", ...
    Basemap="none", FrameStep=1, TileWait=0, GifFile=gifFile, PngFile=pngFile);
assert(isequal(routeInfo.FrameTimes, [0;1;2;3;4]));
assert(numel(imfinfo(gifFile))==5);
assert(isfile(pngFile));
gifFile = fullfile(tempdir, 'script_test_fcn_plotRoad_plotDriveOnMap_follow.gif');
followInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420 0], View="follow", VehicleSize=carSize, ...
    Basemap="none", FrameStep=2, TileWait=0, GifFile=gifFile);
assert(followInfo.FrameCount==3 && numel(imfinfo(gifFile))==3);
assert(numel(findall(groot, 'Type', 'figure'))==figuresBefore);   % its own figures are closed again

%% Test case: a drifting car: the nose follows Yaw, not the direction of travel

figNum = 20002;
titleString = sprintf('Test case: a drifting car: the nose follows Yaw, not the direction of travel');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Moving north at 10 m/s while facing east (Yaw = 0)
times = (0:0.1:2)';
drive = struct('Time', times, 'X', zeros(21,1), 'Y', 10*times, 'Yaw', zeros(21,1));
carSize = struct('A', 1.07, 'B', 1.63, 'TrackWidth', 1.53, 'TireRadius', 0.31);
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="follow", VehicleSize=carSize, ...
    Basemap="none", ShowTime=1, FigNum=figNum);
% The body's outline (the thinner of the two body lines): longer east to
% west than north to south
thisFigure = findall(groot,'Type','figure','Number',figNum);
bodyLine = findall(thisFigure, 'Type', 'line', 'LineWidth', 3);
eastWestMeters = (max(bodyLine.LongitudeData) - min(bodyLine.LongitudeData))*111320*cosd(40.793427);
northSouthMeters = (max(bodyLine.LatitudeData) - min(bodyLine.LatitudeData))*111320;
fprintf(1,'   body: %.2f m east-west, %.2f m north-south\n', eastWestMeters, northSouthMeters);
assert(abs(eastWestMeters - (1.07+0.9+1.63+1.0)) < 0.01);   % the car's length lies east-west
assert(abs(northSouthMeters - (1.53+0.24)) < 0.01);         % its width north-south
% And no value given: no colorbar
assert(isempty(findall(thisFigure,'Type','colorbar')));

%% Test case: FigNum empty and no files: nothing drawn, no figure (D033)

figNum = 20003;
titleString = sprintf('Test case: FigNum empty and no files: nothing drawn, no figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);
close all;

times = (0:0.1:1)';
drive = struct('Time', times, 'X', times, 'Y', times, 'Yaw', pi/4*ones(11,1));
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420]);
assert(isequal(size(plotInfo.DriveLatLon), [11 2]) && plotInfo.FrameCount==0);
assert(isempty(findall(groot,'Type','figure')));

%% Test case: the route view with its panel against time; distance marks chosen automatically

figNum = 20005;
titleString = sprintf('Test case: the route view with its panel against time; automatic distance marks');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

times = (0:0.1:20)';
drive = struct('Time', times, 'X', 10*times, 'Y', zeros(201,1), 'Yaw', zeros(201,1), 'Value', 10+times);
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], ShowPanel=true, Basemap="none", FigNum=figNum);
thisFigure = findall(groot,'Type','figure','Number',figNum);
panelAxes = findall(thisFigure,'Type','axes');
assert(isscalar(panelAxes) && strcmp(panelAxes.XLabel.String, 'Time (s)'));
assert(isempty(findall(thisFigure,'Tag','distanceMark')));   % no Station: no marks
% With Station: marks every round step, 5 to 10 of them (200 m: every 20 m)
drive.Station = 10*times;
fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], ShowPanel=true, Basemap="none", FigNum=figNum);
thisFigure = findall(groot,'Type','figure','Number',figNum);
panelAxes = findall(thisFigure,'Type','axes');
assert(strcmp(panelAxes.XLabel.String, 'Distance along the route (m)'));
assert(isequal(xticks(panelAxes), 0:20:200));
% The marks' color: dark on a light (blank) map
markLabels = findall(thisFigure,'Tag','distanceMark');
assert(all(markLabels(1).Color < 0.5));

%% Test case: Animate in a hidden figure plays through, in each color ramp, then the last stays

figNum = 20006;
titleString = sprintf('Test case: Animate plays through each color ramp; the last stays, files use the first');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

times = (0:0.1:4)';
drive = struct('Time', times, 'X', zeros(41,1), 'Y', 14*times, 'Yaw', pi/2*ones(41,1), 'Value', 14+times);
carSize = struct('A', 1.07, 'B', 1.63, 'TrackWidth', 1.53, 'TireRadius', 0.31);
pngFile = fullfile(tempdir, 'script_test_fcn_plotRoad_plotDriveOnMap_animate.png');
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="all", VehicleSize=carSize, ...
    ColorRamp=["redYellowGreen" "blue"], Animate=true, Basemap="none", TileWait=0, PngFile=pngFile, FigNum=figNum);
assert(~plotInfo.Closed && isfile(pngFile));
thisFigure = findall(groot,'Type','figure','Number',figNum);
blueRamp = fcn_plotRoad_colorRamp("blue");
mapAxes = findall(thisFigure,'Type','geoaxes');
assert(isequal(colormap(mapAxes(1)), blueRamp));   % the last ramp stays on screen

% ShowPlayClock=true: the play clock's line is drawn, ending at the drive's
% last time (no wall time in a hidden figure, which plays without waiting)
close(figNum);
fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="all", VehicleSize=carSize, ...
    Animate=true, Basemap="none", TileWait=0, ShowPlayClock=true, FigNum=figNum);
thisFigure = findall(groot,'Type','figure','Number',figNum);
clockText = findall(thisFigure, 'Tag', 'playClock');
assert(isscalar(clockText) && startsWith(clockText.String, 'drive  4.00 s'), 'play clock: ''%s''', clockText.String);

%% Test case: the trail's dots are no more than TrailPixels apart on the camera map, at any speed

figNum = 20007;
titleString = sprintf('Test case: trail dots no more than TrailPixels apart on the camera map, slow or fast');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Speed rises from about 5 to 35 m/s; samples every 0.05 s are 0.3 to
% 1.75 m apart, about 16 pixels on the camera map at the end
times = (0:0.05:10)'; speeds = hypot(2, 3*times+5);
drive = struct('Time', times, 'X', 2*times, 'Y', 1.5*times.^2 + 5*times, 'Yaw', atan2(3*times+5, 2), ...
    'Value', speeds/0.44704, 'Station', cumtrapz(times, speeds));
carSize = struct('A', 1.07, 'B', 1.63, 'TrackWidth', 1.53, 'TireRadius', 0.31);
for trailPixels = [2 4 8]
    fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="all", VehicleSize=carSize, ...
        Basemap="none", TrailPixels=trailPixels, FigNum=figNum);
    thisFigure = findall(groot,'Type','figure','Number',figNum);
    mapAxesList = findall(thisFigure,'Type','geoaxes');
    % The camera map is the narrower one
    mapSpans = zeros(numel(mapAxesList),1);
    for ith_map = 1:numel(mapAxesList)
        [~, longitudeLimits] = geolimits(mapAxesList(ith_map));
        mapSpans(ith_map) = diff(longitudeLimits);
    end
    [~, cameraIndex] = min(mapSpans);
    cameraAxes = mapAxesList(cameraIndex);
    pixelPosition = getpixelposition(cameraAxes, true);
    pixelsPerMeter = pixelPosition(3)/(mapSpans(cameraIndex)*111320*cosd(40.793427));
    trail = findall(cameraAxes, 'Type', 'scatter');
    gapsMeters = hypot(diff(trail.LatitudeData(:))*111320, diff(trail.LongitudeData(:))*111320*cosd(40.793427));
    assert(max(gapsMeters)*pixelsPerMeter <= 1.01*trailPixels, ...
        'TrailPixels %g: the largest gap was %.1f pixels', trailPixels, max(gapsMeters)*pixelsPerMeter);
    assert(numel(gapsMeters) > 100);   % the whole drive, not a piece of it
    close(figNum);
end

%% Test case: drawn into part of a caller's figure (Parent, Position, AxesTag), then moved with DrawAtTime

figNum = 20008;
titleString = sprintf('Test case: Parent, Position, AxesTag and DrawAtTime (a demo''s panel, W031)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

times = (0:0.05:10)'; speeds = hypot(2, 3*times+5);
drive = struct('Time', times, 'X', 2*times, 'Y', 1.5*times.^2 + 5*times, 'Yaw', atan2(3*times+5, 2), ...
    'Value', speeds/0.44704, 'SteeringAngle', 0.1*sin(times), 'Station', cumtrapz(times, speeds));
carSize = struct('A', 1.07, 'B', 1.63, 'TrackWidth', 1.53, 'TireRadius', 0.31);
% The caller's figure, with its own button and plot that must stay
callerFigure = figure(figNum);
set(callerFigure, 'Position', [100 100 760 720]);
callerButton = uicontrol(callerFigure, 'Style', 'pushbutton', 'String', 'Caller', 'Position', [10 10 80 30]);
callerAxes = axes(callerFigure, 'Position', [0.1 0.05 0.3 0.15]);
plot(callerAxes, 1:3, 1:3);
numberOfFigures = numel(findall(groot, 'Type', 'figure'));
drawSpace = [0.1 0.35 0.8 0.55];
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="all", VehicleSize=carSize, ...
    Basemap="none", Parent=callerFigure, Position=drawSpace, AxesTag="driveTile");

% Check results: no new figure; the caller's button and plot stay; the two
% maps and the panel carry the tag and sit inside the space; the space is
% small (608 x 396 pixels), so the layout is compact: no tick labels on
% the camera map
assert(numel(findall(groot, 'Type', 'figure')) == numberOfFigures);
assert(isgraphics(callerButton) && isgraphics(callerAxes));
taggedAxes = [findall(callerFigure, 'Type', 'geoaxes', 'Tag', 'driveTile'); findall(callerFigure, 'Type', 'axes', 'Tag', 'driveTile')];
assert(numel(taggedAxes) == 3);
% The camera's line (a text box) carries the tag too, for the caller to remove
assert(isscalar(findall(callerFigure, 'Type', 'textboxshape', 'Tag', 'driveTile')));
for ith_axes = 1:numel(taggedAxes)
    axesPlace = get(taggedAxes(ith_axes), 'Position');
    assert(axesPlace(1) >= drawSpace(1)-0.01 && axesPlace(2) >= drawSpace(2)-0.01 ...
        && axesPlace(1)+axesPlace(3) <= drawSpace(1)+drawSpace(3)+0.01 ...
        && axesPlace(2)+axesPlace(4) <= drawSpace(2)+drawSpace(4)+0.01, 'axes %.0f outside the space', ith_axes);
end
mapAxesList = findall(callerFigure, 'Type', 'geoaxes');
mapSpans = zeros(numel(mapAxesList),1);
for ith_map = 1:numel(mapAxesList)
    [~, longitudeLimits] = geolimits(mapAxesList(ith_map));
    mapSpans(ith_map) = diff(longitudeLimits);
end
[~, cameraIndex] = min(mapSpans);
[~, routeIndex] = max(mapSpans);
assert(all(cellfun(@isempty, mapAxesList(cameraIndex).LatitudeAxis.TickLabels)));

% DrawAtTime: the route map's car marker goes to the drive's place at t = 2 s
plotInfo.DrawAtTime(2);
routeCar = findall(mapAxesList(routeIndex), 'Type', 'line', 'Marker', 'o', 'MarkerSize', 13);
assert(isscalar(routeCar));
assert(max(abs([routeCar.LatitudeData routeCar.LongitudeData] - plotInfo.DriveLatLon(times==2,:))) < 1E-9);
% A time past the end shows the end
plotInfo.DrawAtTime(99);
assert(max(abs([routeCar.LatitudeData routeCar.LongitudeData] - plotInfo.DriveLatLon(end,:))) < 1E-9);
% That second, different time started a replay: the camera's map tiles
% were loaded along the drive first (W034, Sean's Q089 B), and the shown
% half-widths of the camera's map were read once and kept
cameraAxes = mapAxesList(cameraIndex);
assert(isappdata(cameraAxes, 'plotDriveOnMap_tilesLoaded'), 'the tiles were not loaded ahead of the replay');
assert(isappdata(cameraAxes, 'plotDriveOnMap_shownHalfSpan'));
% The camera's tick marks still sit inside its map after the move
[latitudeShown, ~] = geolimits(cameraAxes);
latitudeTicks = cameraAxes.LatitudeAxis.TickValues;
assert(~isempty(latitudeTicks) && all(latitudeTicks >= latitudeShown(1)-1E-9 & latitudeTicks <= latitudeShown(2)+1E-9));
% The panel's legend shows a stand-in dot, not the growing dots (W034: an
% entry linked to the dots was redrawn every frame)
panelAxes = findall(callerFigure, 'Type', 'axes', 'Tag', 'driveTile');
panelLegend = findall(callerFigure, 'Type', 'legend');
legendDots = findall(panelLegend.PlotChildren, 'Type', 'scatter');
assert(isscalar(legendDots) && all(isnan(legendDots.XData)), 'the legend is linked to the growing dots');
assert(ancestor(legendDots, 'axes')==panelAxes);
% Once the figure is closed, DrawAtTime does nothing (no error)
close(figNum);
plotInfo.DrawAtTime(3);

% Compact=false: the full layout even in the small space
callerFigure = figure(figNum);
set(callerFigure, 'Position', [100 100 760 720]);
fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="all", VehicleSize=carSize, ...
    Basemap="none", Parent=callerFigure, Position=drawSpace, Compact=false);
mapAxesList = findall(callerFigure, 'Type', 'geoaxes');
for ith_map = 1:numel(mapAxesList)
    [~, longitudeLimits] = geolimits(mapAxesList(ith_map));
    mapSpans(ith_map) = diff(longitudeLimits);
end
[~, cameraIndex] = min(mapSpans);
assert(~all(cellfun(@isempty, mapAxesList(cameraIndex).LatitudeAxis.TickLabels)));
close(figNum);

%% Test case: place names stay inside the route map, and no distance label sits on a place
% Sean's Q092 A (W034): in demo 8 the end's name ran off the map's right
% edge, and the "1400 m" mark sat on it

figNum = 20009;
titleString = sprintf('Test case: place names stay inside the route map; no distance label on a place');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

times = (0:0.05:10)'; speeds = hypot(2, 3*times+5);
drive = struct('Time', times, 'X', 2*times, 'Y', 1.5*times.^2 + 5*times, 'Yaw', atan2(3*times+5, 2), ...
    'Value', speeds/0.44704, 'Station', cumtrapz(times, speeds));
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="route", ShowPanel=true, Basemap="none", FigNum=figNum);
% The two places: the start (west, left half of the map) and the end (east)
places = struct('Name', {"Start building", "End shop"}, 'LatLon', {plotInfo.DriveLatLon(1,:), plotInfo.DriveLatLon(end,:)});
close(figNum);
markStep = 20;   % a mark every 20 m: one falls within a few meters of the end
fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], View="route", ShowPanel=true, Basemap="none", ...
    Places=places, DistanceMarkStep=markStep, FigNum=figNum);
routeAxes = findall(figure(figNum), 'Type', 'geoaxes');
[~, longitudeShown] = geolimits(routeAxes);
placeTexts = findall(routeAxes, 'Type', 'text', 'Tag', 'placeName');
assert(numel(placeTexts)==2);
startText = placeTexts(contains(string(get(placeTexts, 'String')), "Start"));
endText = placeTexts(contains(string(get(placeTexts, 'String')), "End"));
% The end is in the map's right half: its name is on the left of its point
assert(places(2).LatLon(2) > mean(longitudeShown));
assert(strcmp(endText.HorizontalAlignment, 'right') && strcmp(startText.HorizontalAlignment, 'left'));
% No distance label within a tenth of the map's width of either place
mapWidthMeters = diff(longitudeShown)*111320*cosd(40.793427);
markTexts = findall(routeAxes, 'Type', 'text', 'Tag', 'distanceMark');
assert(~isempty(markTexts));
for ith_mark = 1:numel(markTexts)
    markPlace = markTexts(ith_mark).Position(1:2);
    for ith_place = 1:2
        metersToPlace = hypot((markPlace(1) - places(ith_place).LatLon(1))*111320, ...
            (markPlace(2) - places(ith_place).LatLon(2))*111320*cosd(40.793427));
        assert(metersToPlace >= 0.1*mapWidthMeters - 1E-6, 'the label "%s" sits on a place', markTexts(ith_mark).String);
    end
end
% The marks' dots all stay (only labels are left out): one per 20 m
markDots = findall(routeAxes, 'Type', 'line', 'Marker', 'o', 'MarkerSize', 4);
assert(isscalar(markDots) && numel(markDots.LatitudeData) == floor(drive.Station(end)/markStep) + 1);

% Make sure plot opened up (judged by its handle, not gcf: skill matlab-from-claude)
assert(~isempty(findall(groot, 'Type', 'figure', 'Number', figNum)));
close(figNum);

%% Test case: each bad input gives its own error ID

figNum = 20004;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

times = (0:0.1:1)';
goodDrive = struct('Time', times, 'X', times, 'Y', times, 'Yaw', times);
shortDrive = goodDrive; shortDrive.Yaw = times(1:5);
noYaw = rmfield(goodDrive, 'Yaw');
% Each row: the inputs, then the error ID expected
badCases = {
    {noYaw, [40.79 -77.86]},                                'plotRoad:plotDriveOnMap:badDrive';        % no Yaw
    {'abc', [40.79 -77.86]},                                'plotRoad:plotDriveOnMap:badDrive';        % not a structure
    {shortDrive, [40.79 -77.86]},                           'plotRoad:plotDriveOnMap:badSizes';        % Yaw too short
    {goodDrive, 40.79},                                     'plotRoad:plotDriveOnMap:badReference';    % one number
    {goodDrive, [40.79 -77.86], 'View', "side"},            'plotRoad:plotDriveOnMap:badView';         % not a view
    {goodDrive, [40.79 -77.86], 'View', "follow"},          'plotRoad:plotDriveOnMap:badVehicleSize';  % no sizes
    {goodDrive, [40.79 -77.86], 'ValueRange', [5 1]},       'plotRoad:plotDriveOnMap:badValueRange';   % high below low
    {goodDrive, [40.79 -77.86], 'View', "all"},             'plotRoad:plotDriveOnMap:badVehicleSize';  % "all" needs sizes too
    {goodDrive, [40.79 -77.86], 'ReferenceCurves', 5},      'plotRoad:plotDriveOnMap:badReferenceCurves';  % not a structure
    {goodDrive, [40.79 -77.86], 'DistanceMarkStep', 10},    'plotRoad:plotDriveOnMap:noStation';       % no Station
    {goodDrive, [40.79 -77.86], 'TrailPixels', 0},          'plotRoad:plotDriveOnMap:badPixels';       % not above 0
    {goodDrive, [40.79 -77.86], 'TrailPixels', Inf},        'plotRoad:plotDriveOnMap:badPixels';       % only FramePixels may be Inf
    {goodDrive, [40.79 -77.86], 'FramePixels', [2 3]},      'plotRoad:plotDriveOnMap:badPixels';       % two numbers
    {goodDrive, [40.79 -77.86], 'ShowPlayClock', "yes"},    'plotRoad:plotDriveOnMap:badShowPlayClock';  % not true or false
    {goodDrive, [40.79 -77.86], 'Parent', -3},              'plotRoad:plotDriveOnMap:badParent';       % not a figure
    {goodDrive, [40.79 -77.86], 'Position', [0.5 0.5 0.6 0.2]}, 'plotRoad:plotDriveOnMap:badPosition'; % past the figure's edge
    {goodDrive, [40.79 -77.86], 'Position', [0 0 1]},       'plotRoad:plotDriveOnMap:badPosition';     % three numbers
    {goodDrive, [40.79 -77.86], 'Compact', "yes"},          'plotRoad:plotDriveOnMap:badCompact';      % not true or false
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_plotDriveOnMap(badCases{ith_case,1}{:}, 'FigNum', figNum);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% FAST Mode figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic fast mode - NO FIGURE, no files, even when files are named

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

times = (0:0.1:1)';
drive = struct('Time', times, 'X', times, 'Y', times, 'Yaw', pi/4*ones(11,1));
gifFile = [tempname '.gif'];   % a name no file has yet
slowInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], FigNum=[]);
fastInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420], GifFile=gifFile, FigNum=-1);
assert(isequal(slowInfo.DriveLatLon, fastInfo.DriveLatLon));
assert(~isfile(gifFile));
assert(isempty(findall(groot,'Type','figure')));

%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

%% BUG case: the follow view's map and colorbar jumped from frame to frame (VDClass B012)
% Sean, 2026-12-12 1:57 AM (in VDClass): the colorbar and the x-axis width
% changed with almost every redraw. MATLAB re-fitted the map beside the
% colorbar each time the tick labels changed.
figNum = 90001;
titleString = sprintf('BUG case: the map and colorbar stay still in the follow view');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

times = (0:0.1:12)';
drive = struct('Time', times, 'X', -9*times, 'Y', 11*times, 'Yaw', atan2(11,-9)*ones(121,1), 'Value', hypot(9,11)*ones(121,1));
carSize = struct('A', 1.07, 'B', 1.63, 'TrackWidth', 1.53, 'TireRadius', 0.31);
gifFile = fullfile(tempdir, 'script_test_fcn_plotRoad_plotDriveOnMap_steady.gif');
fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420 0], View="follow", VehicleSize=carSize, ...
    Basemap="none", FrameStep=0.5, TileWait=0, GifFile=gifFile);
% The frames themselves: everything right of the map (the colorbar, its
% numbers and its label) is the same picture in every frame. Colors may
% differ by 0.05 (of 1): a GIF has few colors. A colorbar that moves
% changes pixels by far more.
[frames, gifColors] = imread(gifFile, 'Frames', 'all');
barColumns = round(0.83*size(frames,2)):size(frames,2);
barRows = round(0.08*size(frames,1)):round(0.895*size(frames,1));
firstBar = ind2rgb(frames(barRows,barColumns,1,1), gifColors);
pixelsChanged = zeros(size(frames,4),1);
for ith_frame = 1:size(frames,4)
    thisBar = ind2rgb(frames(barRows,barColumns,1,ith_frame), gifColors);
    pixelsChanged(ith_frame) = nnz(max(abs(thisBar - firstBar), [], 3) > 0.05);
end
fprintf(1,'   colorbar pixels that differ from the first frame: at most %d\n', max(pixelsChanged));
assert(size(frames,4)==25);
assert(all(pixelsChanged==0));
% The axes: the same place, and the same number of meters, at each time
mapPositions = zeros(6,4);
metersAcross = zeros(6,2);
for ith_time = 1:6
    fcn_plotRoad_plotDriveOnMap(drive, [40.793427 -77.864420 0], View="follow", VehicleSize=carSize, ...
        Basemap="none", TileWait=0, ShowTime=2*(ith_time-1), FigNum=figNum);
    mapAxes = findall(findall(groot,'Type','figure','Number',figNum), 'Type', 'geoaxes');
    mapPositions(ith_time,:) = mapAxes.InnerPosition;
    [latitudeLimits, longitudeLimits] = geolimits(mapAxes);
    metersAcross(ith_time,:) = [diff(latitudeLimits) diff(longitudeLimits)*cosd(40.793427)]*111320;
end
fprintf(1,'   map width on the page: %.4f to %.4f; meters across: %.2f to %.2f\n', ...
    min(mapPositions(:,3)), max(mapPositions(:,3)), min(metersAcross(:,2)), max(metersAcross(:,2)));
assert(max(max(mapPositions) - min(mapPositions)) < 1E-6);
assert(max(max(metersAcross) - min(metersAcross)) < 0.05);
assert(abs(metersAcross(1,2) - 44) < 0.1);   % WindowSize, east to west

%% Fail conditions
if 1==0

    %% The follow view without the vehicle's sizes
    times = (0:0.1:1)';
    drive = struct('Time', times, 'X', times, 'Y', times, 'Yaw', times);
    fcn_plotRoad_plotDriveOnMap(drive, [40.79 -77.86], View="follow", FigNum=1);

end
