function plotInfo = fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, options)
%fcn_plotRoad_plotDriveOnMap    draws a drive on a map: the whole route colored by a value, or a camera that follows the vehicle
%
% Draws a drive (a vehicle's positions and headings over time) on a map
% (MATLAB geographic axes, a street or satellite map behind), in one of two
% views, as a still picture, an animated GIF, or both:
%
%   View = "route"  : the whole route seen from above, the vehicle's trace
%                     colored by a value (for example speed), a marker at
%                     the vehicle, optional place names.
%   View = "follow" : the camera follows the vehicle, which is drawn to
%                     scale (body outline and four wheels, the front ones
%                     turned by the steering) with a colored trail behind
%                     it. The map's place and the colorbar stay still from
%                     frame to frame.
%
% The vehicle's X and Y (m, east and north) are turned into latitude and
% longitude about referenceLLA. The map tiles come over the internet;
% without it the drawing is on a blank background (Basemap="none" draws
% none on purpose).
%
% FORMAT:
%
%      plotInfo = fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, ...
%          (View=...), (ColorRamp=...), (ValueRange=...), (ValueLabel=...), ...
%          (Basemap=...), (RouteLatLon=...), (Places=...), ...
%          (VehicleSize=...), (SteeringDrawGain=...), (WindowSize=...), ...
%          (FrameStep=...), (FrameDelay=...), (TileWait=...), (ShowTime=...), ...
%          (TitleString=...), (CreditText=...), (GifFile=...), (PngFile=...), ...
%          (FigNum=...))
%
% INPUTS:
%
%      drive: a structure, one value per time in each field:
%          Time  : N x 1, s (N at least 2, increasing)
%          X, Y  : N x 1, m, east and north of referenceLLA
%          Yaw   : N x 1, rad, the direction the vehicle's nose points,
%                  counterclockwise from East. It may differ from the
%                  direction of travel (drifting, spinning).
%        and, optional:
%          Value         : N x 1, the value the trace is colored by (for
%                          example speed in mph). Left out: one color.
%          SteeringAngle : N x 1, rad, the front road-wheel angle, for the
%                          follow view's wheels. Left out: 0.
%
%      referenceLLA: [latitude longitude] or [latitude longitude altitude]
%      of the point X = 0, Y = 0, degrees.
%
%      (OPTIONAL INPUTS, Name=Value)
%
%      View: "route" (default) or "follow".
%
%      ColorRamp: a ramp name for fcn_plotRoad_colorRamp ("redYellowGreen",
%      the default; "blue") or an M x 3 colormap.
%
%      ValueRange: [low high] of drive.Value for the first and last color.
%      Default []: 0 to the data's top, rounded up to a multiple of 10.
%
%      ValueLabel: the colorbar's label. Default "Value".
%
%      Basemap: the map behind (a geobasemap name, or "none"). Default "":
%      "streets-dark" for the route view, "satellite" for the follow view.
%
%      RouteLatLon: [] (default) or M x 2 [latitude longitude] of the
%      planned route, drawn thin under the vehicle.
%
%      Places: [] (default) or a structure array with Name and LatLon (1 x
%      2), written on the route view.
%
%      VehicleSize: needed by the follow view. A structure, in meters:
%          A, B         : center of gravity to front and rear axle
%          TrackWidth   : between the left and right wheels
%          TireRadius   : the wheels are drawn this long each way
%          FrontOverhang: body past the front axle (default 0.9)
%          RearOverhang : body past the rear axle (default 1.0)
%          BodyWidth    : (default TrackWidth + 0.24)
%
%      SteeringDrawGain: the front wheels are drawn turned this many times
%      their true angle, so small steering can be seen. Default 1.
%
%      WindowSize: the follow view's window, m from west to east. Default
%      44.
%
%      FrameStep: s between GIF frames. Default: 50 frames over the drive
%      (route view), 0.5 s (follow view).
%
%      FrameDelay: s each GIF frame is shown. Default 0.1.
%
%      TileWait: s to wait for map tiles before each GIF frame. Default 0
%      (route view: the map does not move), 1 (follow view). The first
%      frame always waits 3 s, unless TileWait is 0 and Basemap is "none".
%
%      ShowTime: the time of the still picture (the figure left open, and
%      PngFile). Default: the end (route view); the moment of the largest
%      steering angle (follow view).
%
%      TitleString: the title. Default: made from the drive.
%
%      CreditText: a line of small text under the map, for the map data's
%      credit (for example "Map data (c) OpenStreetMap contributors
%      (ODbL)"). Default "": none.
%
%      GifFile: "" (default: no GIF) or the GIF file to write.
%
%      PngFile: "" (default: no PNG) or the PNG file for the still picture.
%
%      FigNum: the figure to draw in; it is left open, showing the still
%      picture. A figure already open keeps its place and size. If empty
%      ([], the default): with GifFile or PngFile, a hidden figure of its
%      own is used and closed at the end; with neither, nothing is drawn
%      (D033). If set to -1, skips any input checking or debugging, no
%      figures will be generated and no files written, and sets up code to
%      maximize speed.
%
% OUTPUTS:
%
%      plotInfo: a structure with
%          DriveLatLon : N x 2 [latitude longitude] of the vehicle
%          FrameTimes  : F x 1 times drawn into the GIF, s ([] if none)
%          FrameCount  : F
%          GifFile, PngFile : the files written ("" if none)
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:plotDriveOnMap:badDrive        drive is not a structure
%                                              with Time, X, Y, Yaw (N x 1,
%                                              N at least 2)
%      plotRoad:plotDriveOnMap:badSizes        a field of drive has not
%                                              one value per time
%      plotRoad:plotDriveOnMap:badReference    referenceLLA is not [lat lon]
%                                              or [lat lon alt]
%      plotRoad:plotDriveOnMap:badView         View is not "route" or
%                                              "follow"
%      plotRoad:plotDriveOnMap:badVehicleSize  the follow view has no
%                                              VehicleSize with A, B,
%                                              TrackWidth, TireRadius
%      plotRoad:plotDriveOnMap:badValueRange   ValueRange is not [low high]
%                                              with high above low
%
% DEPENDENCIES:
%
%      fcn_GPS_enu2lla (GPSClass), fcn_plotRoad_colorRamp,
%      fcn_plotRoad_calcObjectLL, fcn_plotRoad_writeGifFrame
%
% EXAMPLES:
%
%      plotInfo = fcn_plotRoad_plotDriveOnMap(drive, [40.7934 -77.8644], ...
%          View="follow", VehicleSize=struct('A',1.2,'B',1.5,'TrackWidth',1.5,'TireRadius',0.3), ...
%          GifFile=fullfile(tempdir,'follow.gif'));
%
%      See the script:
%
%      script_test_fcn_plotRoad_plotDriveOnMap
%
%      for a full test suite.
%
% This function was written on 2026_12_18 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_plotRoad_plotDriveOnMap
%   % * First write (W021, release A of
%   %   Documents/Documentation_PlotRoad_DriveOnMap.md): the general part
%   %   of VDClass's fcn_VD_plotDriveOnMap (its copy of 2026-12-18 00:10),
%   %   without VDClass's structures or units: the drive's fields have
%   %   general names, the value, its label and range, the vehicle's sizes
%   %   and the credit line are inputs. Keeps VDClass's fix for its bug
%   %   B012 (the follow view's map and colorbar jumped from frame to
%   %   frame). The vehicle is placed with fcn_plotRoad_calcObjectLL, about
%   %   its own position each frame

% TO-DO:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu
% - Release B: the panel under the map (value against distance or time),
%   the "all" view, and live play in the figure
% - The vehicle's outline from the other repo's handoff copy (piece P2),
%   in place of the box and wheels built here from VehicleSize


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
arguments
    drive
    referenceLLA
    options.View = "route"
    options.ColorRamp = "redYellowGreen"
    options.ValueRange = []
    options.ValueLabel = "Value"
    options.Basemap = ""
    options.RouteLatLon = []
    options.Places = []
    options.VehicleSize = []
    options.SteeringDrawGain = 1
    options.WindowSize = 44
    options.FrameStep = []
    options.FrameDelay = 0.1
    options.TileWait = []
    options.ShowTime = []
    options.TitleString = ""
    options.CreditText = ""
    options.GifFile = ""
    options.PngFile = ""
    options.FigNum = []         % Figure to plot into; [] for a hidden one when files are asked for, -1 for fast mode
end
figNum = options.FigNum;

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figure number is given
% as -1, which is not a valid figure number.
flag_max_speed = 0;
if isequal(figNum,-1)
    flag_do_debug = 0; % % % % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; % % % % Flag to plot the results for debugging
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_PLOTROAD_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_PLOTROAD_FLAG_CHECK_INPUTS");
    MATLABFLAG_PLOTROAD_FLAG_DO_DEBUG = getenv("MATLABFLAG_PLOTROAD_FLAG_DO_DEBUG");
    if ~isempty(MATLABFLAG_PLOTROAD_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_PLOTROAD_FLAG_DO_DEBUG)
        flag_do_debug = str2double(MATLABFLAG_PLOTROAD_FLAG_DO_DEBUG);
        flag_check_inputs  = str2double(MATLABFLAG_PLOTROAD_FLAG_CHECK_INPUTS);
    end
end

% flag_do_debug = 1;

if flag_do_debug
    st = dbstack; %#ok<*UNRCH>
    fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
    debug_figNum = 999978; %#ok<NASGU>
else
    debug_figNum = []; %#ok<NASGU>
end


%% check input arguments
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____                   _
%  |_   _|                 | |
%    | |  _ __  _ __  _   _| |_ ___
%    | | | '_ \| '_ \| | | | __/ __|
%   _| |_| | | | |_) | |_| | |_\__ \
%  |_____|_| |_| .__/ \__,_|\__|___/
%              | |
%              |_|
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Inputs
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

view = lower(string(options.View));
if 0==flag_max_speed
    if flag_check_inputs == 1
        % The number of inputs is checked by the arguments block above

        % drive: a structure with Time, X, Y, Yaw, at least 2 times
        if ~isstruct(drive) || ~isscalar(drive) || ~all(isfield(drive, {'Time','X','Y','Yaw'})) || numel(drive.Time)<2
            error('plotRoad:plotDriveOnMap:badDrive', ...
                'drive must be a structure with Time, X, Y and Yaw (N x 1 each, N of at least 2).');
        end
        numberOfTimes = numel(drive.Time);
        fieldsToMatch = intersect({'X','Y','Yaw','Value','SteeringAngle'}, fieldnames(drive));
        if any(cellfun(@(name) numel(drive.(name))~=numberOfTimes, fieldsToMatch))
            error('plotRoad:plotDriveOnMap:badSizes', ...
                'Each field of drive (X, Y, Yaw, and Value and SteeringAngle if given) must have one value per time.');
        end

        % referenceLLA: 2 or 3 numbers
        if ~isnumeric(referenceLLA) || ~any(numel(referenceLLA)==[2 3]) || any(~isfinite(referenceLLA))
            error('plotRoad:plotDriveOnMap:badReference', ...
                'referenceLLA must be [latitude longitude altitude] or [latitude longitude].');
        end

        % View: one of two words
        if ~isscalar(view) || ~any(view==["route" "follow"])
            error('plotRoad:plotDriveOnMap:badView', ...
                'View must be "route" or "follow".');
        end

        % The follow view needs the vehicle's sizes
        if view=="follow" && (~isstruct(options.VehicleSize) || ~all(isfield(options.VehicleSize, {'A','B','TrackWidth','TireRadius'})))
            error('plotRoad:plotDriveOnMap:badVehicleSize', ...
                'The follow view needs VehicleSize, a structure with A, B, TrackWidth and TireRadius (m).');
        end

        % ValueRange: [] or two numbers, low then high
        if ~isempty(options.ValueRange) && (~isnumeric(options.ValueRange) || numel(options.ValueRange)~=2 ...
                || any(~isfinite(options.ValueRange)) || options.ValueRange(2)<=options.ValueRange(1))
            error('plotRoad:plotDriveOnMap:badValueRange', ...
                'ValueRange must be [low high], two numbers with high above low.');
        end
    end
end

% Files asked for?
gifFile = string(options.GifFile);
pngFile = string(options.PngFile);
flag_files = strlength(gifFile)>0 || strlength(pngFile)>0;

% Draw? A figure number asks for it; with none, files ask for a hidden
% figure of the function's own (D033). Fast mode draws nothing.
flag_do_plots = 0;
flag_own_figure = 0;
if 0==flag_max_speed
    if ~isempty(figNum)
        flag_do_plots = 1;
    elseif flag_files
        flag_do_plots = 1;
        flag_own_figure = 1;
    end
end

%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

referenceLLA = [reshape(referenceLLA(1:2),1,2) 0];
timeHistory = drive.Time(:);
numberOfTimes = numel(timeHistory);
driveLLA = fcn_GPS_enu2lla([drive.X(:) drive.Y(:) zeros(numberOfTimes,1)], referenceLLA);
driveLatLon = driveLLA(:,1:2);

plotInfo = struct('DriveLatLon', driveLatLon, 'FrameTimes', [], 'FrameCount', 0, ...
    'GifFile', "", 'PngFile', "");

%% Plot the results
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_| |_| |_|\___/|_|
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if flag_do_plots

    % The value and its colors
    flag_has_value = isfield(drive,'Value') && ~isempty(drive.Value);
    if flag_has_value
        valueHistory = drive.Value(:);
    else
        valueHistory = zeros(numberOfTimes,1);
    end
    if isnumeric(options.ColorRamp)
        colorMap = options.ColorRamp;
    else
        colorMap = fcn_plotRoad_colorRamp(options.ColorRamp, FigNum=-1);
    end
    valueRange = options.ValueRange;
    if isempty(valueRange)
        valueRange = [0 max(10*ceil(max(valueHistory)/10), 10)];
    end
    if isfield(drive,'SteeringAngle') && ~isempty(drive.SteeringAngle)
        steeringHistory = drive.SteeringAngle(:);
    else
        steeringHistory = zeros(numberOfTimes,1);
    end

    % Defaults that depend on the view
    basemapName = string(options.Basemap);
    if strlength(basemapName)==0
        if view=="route", basemapName = "streets-dark"; else, basemapName = "satellite"; end
    end
    frameStep = options.FrameStep;
    if isempty(frameStep)
        if view=="route", frameStep = (timeHistory(end) - timeHistory(1))/49; else, frameStep = 0.5; end
    end
    tileWait = options.TileWait;
    if isempty(tileWait)
        tileWait = double(view=="follow");
    end
    firstWait = 3;
    if tileWait==0 && basemapName=="none"
        firstWait = 0;   % nothing to wait for
    end
    showTime = options.ShowTime;
    if isempty(showTime)
        if view=="route"
            showTime = timeHistory(end);
        else
            [~, mostSteering] = max(abs(steeringHistory));
            showTime = timeHistory(mostSteering);
        end
    end

    % The figure
    windowSizes = struct('route', [660 600], 'follow', [520 560]);
    figHandle = fcn_INTERNAL_figure(flag_own_figure, figNum, windowSizes.(view));

    % Draw the view once, then move it to each time
    if view=="route"
        scene = fcn_INTERNAL_routeScene(figHandle, driveLatLon, valueHistory, flag_has_value, options, basemapName, ...
            colorMap, valueRange, timeHistory);
    else
        scene = fcn_INTERNAL_followScene(figHandle, driveLatLon, valueHistory, flag_has_value, options, basemapName, ...
            colorMap, valueRange);
        scene.VehicleXY = fcn_INTERNAL_vehicleParts(options.VehicleSize);
    end
    drawRow = @(row) fcn_INTERNAL_drawRow(scene, view, row, drive, driveLatLon, valueHistory, steeringHistory, ...
        timeHistory, options, referenceLLA);

    % The GIF
    if strlength(gifFile)>0
        frameTimes = (timeHistory(1):frameStep:timeHistory(end))';
        if frameTimes(end) < timeHistory(end)
            frameTimes(end+1,1) = timeHistory(end);
        end
        frameRows = interp1(timeHistory, (1:numberOfTimes)', frameTimes, 'nearest');
        gifColors = [];
        for ith_frame = 1:numel(frameRows)
            drawRow(frameRows(ith_frame));
            gifColors = fcn_plotRoad_writeGifFrame(figHandle, gifFile, ith_frame, ColorMap=gifColors, ...
                DelayTime=options.FrameDelay, IsLastFrame=(ith_frame==numel(frameRows)), ...
                FirstWait=firstWait, TileWait=tileWait);
        end
        plotInfo.FrameTimes = frameTimes;
        plotInfo.FrameCount = numel(frameTimes);
        plotInfo.GifFile = gifFile;
    end

    % The still picture
    showRow = interp1(timeHistory, (1:numberOfTimes)', min(max(showTime, timeHistory(1)), timeHistory(end)), 'nearest');
    drawRow(showRow);
    drawnow;
    if strlength(pngFile)>0
        if firstWait>0
            pause(max(tileWait, 1)); drawnow;   % the map tiles
        end
        exportgraphics(figHandle, pngFile, 'Resolution', 96);
        plotInfo.PngFile = pngFile;
    end
    if flag_own_figure
        close(figHandle);
    end

end % Ends check if plotting

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function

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

%% fcn_INTERNAL_figure
function figHandle = fcn_INTERNAL_figure(flagOwnFigure, figNum, windowSize)
% A hidden figure of its own, or the one asked for. An open figure keeps
% its place, size and docking (VDClass B014: windows "move around all over
% the place" when drawn again); only a new one is placed, in the middle of
% the screen. figure(figNum) on an open figure would show a hidden one, so
% it is found first.
screenSize = get(groot, 'ScreenSize');
newPosition = [max(screenSize(1:2) + (screenSize(3:4) - windowSize)/2, 1) windowSize];
if flagOwnFigure
    figHandle = figure('Visible', 'off', 'Name', 'fcn_plotRoad_plotDriveOnMap', 'WindowStyle', 'normal', ...
        'IntegerHandle', 'off', 'Position', newPosition);
else
    figHandle = findall(groot, 'Type', 'figure', 'Number', figNum);
    if isempty(figHandle)
        figHandle = figure(figNum);
        if ~strcmp(get(figHandle, 'WindowStyle'), 'docked')
            set(figHandle, 'Position', newPosition);
        end
    else
        figHandle = figHandle(1);
    end
    clf(figHandle);
end
set(figHandle, 'Color', [1 1 1]);
end % Ends fcn_INTERNAL_figure

%% fcn_INTERNAL_routeScene
function scene = fcn_INTERNAL_routeScene(figHandle, driveLatLon, valueHistory, flagHasValue, options, basemapName, ...
    colorMap, valueRange, timeHistory)
% The whole route on a map, framed to the drive, the route and the places
mapAxes = geoaxes(figHandle, 'Position', [0.09 0.1 0.76 0.8]);
geobasemap(mapAxes, basemapName);
hold(mapAxes, 'on');
allLatLon = [driveLatLon; options.RouteLatLon];
if ~isempty(options.Places)
    allLatLon = [allLatLon; vertcat(options.Places.LatLon)];
end
pad = 0.0006;
geolimits(mapAxes, [min(allLatLon(:,1))-2*pad max(allLatLon(:,1))+pad], [min(allLatLon(:,2))-pad max(allLatLon(:,2))+pad]);
if ~isempty(options.RouteLatLon)
    geoplot(mapAxes, options.RouteLatLon(:,1), options.RouteLatLon(:,2), '-', 'Color', '#9c9c9c', 'LineWidth', 1);
end
scene.Trace = geoscatter(mapAxes, driveLatLon(1,1), driveLatLon(1,2), 40, valueHistory(1), 'filled');
colormap(mapAxes, colorMap);
clim(mapAxes, valueRange);
if flagHasValue
    colorBar = colorbar(mapAxes);
    colorBar.Label.String = char(options.ValueLabel);
else
    scene.Trace.CData = colorMap(round(end/2),:);   % one color
end
scene.Car = geoplot(mapAxes, driveLatLon(1,1), driveLatLon(1,2), 'o', 'MarkerSize', 13, ...
    'MarkerFaceColor', '#f2a600', 'MarkerEdgeColor', '#191919', 'LineWidth', 2);
% Place names: white on dark maps, black on light ones
labelColor = 'k';
if contains(basemapName, ["dark" "satellite"])
    labelColor = 'w';
end
for ith_place = 1:numel(options.Places)
    text(mapAxes, options.Places(ith_place).LatLon(1), options.Places(ith_place).LatLon(2), "     " + string(options.Places(ith_place).Name), ...
        'FontWeight', 'bold', 'FontSize', 11, 'Color', labelColor);
end
mapAxes.LatitudeAxis.TickLabelFormat = 'dd';
mapAxes.LongitudeAxis.TickLabelFormat = 'dd';
titleString = string(options.TitleString);
if strlength(titleString)==0
    titleString = sprintf('The drive: %.1f s', timeHistory(end) - timeHistory(1));
end
title(mapAxes, titleString, 'FontSize', 10);
scene.TimeText = text(mapAxes, 0.01, 0.97, '', 'Units', 'normalized', 'FontSize', 10, 'FontWeight', 'bold', ...
    'Color', labelColor, 'VerticalAlignment', 'top');
fcn_INTERNAL_credit(figHandle, options.CreditText);
% Every 5th row is close enough to read as a line
scene.TraceRows = (1:5:numel(valueHistory))';
scene.FlagHasValue = flagHasValue;
scene.MapAxes = mapAxes;
end % Ends fcn_INTERNAL_routeScene

%% fcn_INTERNAL_followScene
function scene = fcn_INTERNAL_followScene(figHandle, driveLatLon, valueHistory, flagHasValue, options, basemapName, ...
    colorMap, valueRange)
% The follow view: the camera window, the vehicle, its trail
mapPosition = [0.2 0.1 0.62 0.8];
mapAxes = geoaxes(figHandle, 'Position', mapPosition);
geobasemap(mapAxes, basemapName);
hold(mapAxes, 'on');
if ~isempty(options.RouteLatLon)
    geoplot(mapAxes, options.RouteLatLon(:,1), options.RouteLatLon(:,2), ':', 'Color', 'w', 'LineWidth', 1);
end
scene.Trail = geoscatter(mapAxes, driveLatLon(1,1), driveLatLon(1,2), 18, valueHistory(1), 'filled');
colormap(mapAxes, colorMap);
clim(mapAxes, valueRange);
if flagHasValue
    colorBar = colorbar(mapAxes);
    colorBar.Label.String = char(options.ValueLabel);
    % The colorbar's place is set here, not left to MATLAB. Left to itself,
    % MATLAB fits the map and the colorbar together again each time the
    % labels under the map change, which is almost every frame when the
    % camera moves: the map changed width and the colorbar jumped (VDClass
    % bug B012, Sean, 2026-12-12)
    colorBar.Position = [mapPosition(1)+mapPosition(3)+0.02 mapPosition(2) 0.035 mapPosition(4)];
else
    scene.Trail.CData = colorMap(round(end/2),:);
end
mapAxes.InnerPosition = mapPosition;
scene.Body = geoplot(mapAxes, NaN, NaN, '-', 'Color', '#191919', 'LineWidth', 5);
scene.BodyFill = geoplot(mapAxes, NaN, NaN, '-', 'Color', '#f2a600', 'LineWidth', 3);
scene.Wheels = geoplot(mapAxes, NaN, NaN, '-', 'Color', '#191919', 'LineWidth', 6);
% Lined up on the left, so the title does not slide as its numbers change
scene.Info = annotation(figHandle, 'textbox', [mapPosition(1)-0.02 mapPosition(2)+mapPosition(4)+0.005 0.78 0.05], ...
    'String', string(options.TitleString), 'EdgeColor', 'none', 'FontSize', 11, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'bottom');
fcn_INTERNAL_credit(figHandle, options.CreditText);
scene.TrailRows = (1:3:numel(valueHistory))';
scene.FlagHasValue = flagHasValue;
scene.FlagOwnTitle = strlength(string(options.TitleString))>0;
scene.MapAxes = mapAxes;
end % Ends fcn_INTERNAL_followScene

%% fcn_INTERNAL_credit
function fcn_INTERNAL_credit(figHandle, creditText)
% A line of small text at the bottom, if any
if strlength(string(creditText))>0
    annotation(figHandle, 'textbox', [0.01 0.0 0.98 0.03], 'String', char(creditText), 'EdgeColor', 'none', ...
        'FontSize', 8, 'HorizontalAlignment', 'left');
end
end % Ends fcn_INTERNAL_credit

%% fcn_INTERNAL_vehicleParts
function vehicleXY = fcn_INTERNAL_vehicleParts(vehicleSize)
% The body corners and the wheel centers in the vehicle's own frame (m, x
% forward, y left, the center of gravity at [0 0]), from VehicleSize
frontOverhang = 0.9;
rearOverhang = 1.0;
bodyWidth = vehicleSize.TrackWidth + 0.24;
if isfield(vehicleSize,'FrontOverhang'), frontOverhang = vehicleSize.FrontOverhang; end
if isfield(vehicleSize,'RearOverhang'), rearOverhang = vehicleSize.RearOverhang; end
if isfield(vehicleSize,'BodyWidth'), bodyWidth = vehicleSize.BodyWidth; end
bodyFront = vehicleSize.A + frontOverhang;
bodyRear = vehicleSize.B + rearOverhang;
halfWidth = bodyWidth/2;
vehicleXY.Body = [bodyFront halfWidth; -bodyRear halfWidth; -bodyRear -halfWidth; bodyFront -halfWidth; bodyFront halfWidth];
halfTrack = vehicleSize.TrackWidth/2;
vehicleXY.WheelCenters = [vehicleSize.A halfTrack; vehicleSize.A -halfTrack; -vehicleSize.B halfTrack; -vehicleSize.B -halfTrack];
vehicleXY.TireRadius = vehicleSize.TireRadius;
end % Ends fcn_INTERNAL_vehicleParts

%% fcn_INTERNAL_drawRow
function fcn_INTERNAL_drawRow(scene, view, row, drive, driveLatLon, valueHistory, steeringHistory, timeHistory, options, referenceLLA)
% Moves the drawing to one row of the drive
if view=="route"
    shown = scene.TraceRows(scene.TraceRows <= row);
    % Points and colors in one call, so their counts always match
    if scene.FlagHasValue
        set(scene.Trace, 'LatitudeData', driveLatLon(shown,1), 'LongitudeData', driveLatLon(shown,2), 'CData', valueHistory(shown));
    else
        set(scene.Trace, 'LatitudeData', driveLatLon(shown,1), 'LongitudeData', driveLatLon(shown,2));
    end
    set(scene.Car, 'LatitudeData', driveLatLon(row,1), 'LongitudeData', driveLatLon(row,2));
    timeText = sprintf('t = %.1f s', timeHistory(row) - timeHistory(1));
    if scene.FlagHasValue
        timeText = sprintf('%s, %s %.0f', timeText, char(options.ValueLabel), valueHistory(row));
    end
    set(scene.TimeText, 'String', timeText);
    return;
end

% The follow view. The vehicle, in its own frame: the body, then each wheel
% as a short line through its center, one tire radius each way; the front
% wheels turned by SteeringDrawGain times the steering. Placed on the map
% about the vehicle's own position (fcn_plotRoad_calcObjectLL)
vehicleXY = scene.VehicleXY;
wheelXY = nan(12,2);
for ith_wheel = 1:4
    wheelAngle = (ith_wheel<=2)*options.SteeringDrawGain*steeringHistory(row);
    halfWheel = vehicleXY.TireRadius*[cos(wheelAngle) sin(wheelAngle)];
    wheelXY(3*ith_wheel-2:3*ith_wheel-1,:) = vehicleXY.WheelCenters(ith_wheel,:) + [-halfWheel; halfWheel];
end
bodyLL = fcn_plotRoad_calcObjectLL(vehicleXY.Body, driveLatLon(row,:), drive.Yaw(row), FigNum=-1);
wheelLL = fcn_plotRoad_calcObjectLL(wheelXY, driveLatLon(row,:), drive.Yaw(row), FigNum=-1);
set([scene.Body scene.BodyFill], 'LatitudeData', bodyLL(:,1), 'LongitudeData', bodyLL(:,2));
set(scene.Wheels, 'LatitudeData', wheelLL(:,1), 'LongitudeData', wheelLL(:,2));
shown = scene.TrailRows(scene.TrailRows <= row);
if scene.FlagHasValue
    set(scene.Trail, 'LatitudeData', driveLatLon(shown,1), 'LongitudeData', driveLatLon(shown,2), 'CData', valueHistory(shown));
else
    set(scene.Trail, 'LatitudeData', driveLatLon(shown,1), 'LongitudeData', driveLatLon(shown,2));
end

% The camera: a window of WindowSize meters, west to east, on the vehicle
metersPerDegreeLatitude = 111320;
metersPerDegreeLongitude = 111320*cosd(referenceLLA(1));
halfWindow = options.WindowSize/2;
geolimits(scene.MapAxes, driveLatLon(row,1) + halfWindow/metersPerDegreeLatitude*[-1 1], ...
    driveLatLon(row,2) + halfWindow/metersPerDegreeLongitude*[-1 1]);
[latitudeLimits, longitudeLimits] = geolimits(scene.MapAxes);
fcn_INTERNAL_steadyTicks(scene.MapAxes.LatitudeAxis, latitudeLimits, 5, 'SN');
fcn_INTERNAL_steadyTicks(scene.MapAxes.LongitudeAxis, longitudeLimits, 2.5, 'WE');

if ~scene.FlagOwnTitle
    % Short numbers are padded with a space as wide as a digit (character
    % 8199), and the sign is always shown, so the words stay in place
    padded = @(numberFormat, value) strrep(sprintf(numberFormat, value), ' ', char(8199));
    steeringDegrees = round(steeringHistory(row)*180/pi, 1) + 0;   % + 0 turns "-0.0" into "+0.0"
    steeringText = strrep(padded('%+5.1f', steeringDegrees), '-', char(8722));   % a minus as wide as a plus
    infoText = ['t = ' padded('%5.2f', timeHistory(row) - timeHistory(1)) ' s'];
    if scene.FlagHasValue
        infoText = [infoText '    ' char(options.ValueLabel) ' ' padded('%4.0f', valueHistory(row))];
    end
    infoText = [infoText '    steering ' steeringText ' deg'];
    if options.SteeringDrawGain~=1
        infoText = [infoText sprintf(' (wheels drawn %gx)', options.SteeringDrawGain)];
    end
    set(scene.Info, 'String', infoText);
end
end % Ends fcn_INTERNAL_drawRow

%% fcn_INTERNAL_steadyTicks
function fcn_INTERNAL_steadyTicks(mapRuler, limits, aboutHowMany, hemispheres)
% Tick marks at a round spacing that depends only on the size of the
% window, every label with the same number of decimals ("77.8680" and
% "77.8682", never "77.868"), so labels slide with the map and the axis
% names beside them stay in place (VDClass bug B012)
roughStep = diff(limits)/aboutHowMany;
decade = 10^floor(log10(roughStep));
roundSteps = [1 2 5 10]*decade;
[~, nearest] = min(abs(log(roundSteps/roughStep)));
tickStep = roundSteps(nearest);
decimals = max(0, -floor(log10(tickStep) + 1E-6));
tickValues = tickStep*(ceil(limits(1)/tickStep):floor(limits(2)/tickStep));
mapRuler.TickValues = tickValues;
tickLabels = cell(numel(tickValues),1);
for ith_tick = 1:numel(tickValues)
    tickLabels{ith_tick} = [num2str(abs(tickValues(ith_tick)), sprintf('%%.%df', decimals)) char(176) hemispheres(1 + (tickValues(ith_tick) >= 0))];
end
mapRuler.TickLabels = tickLabels;
end % Ends fcn_INTERNAL_steadyTicks
