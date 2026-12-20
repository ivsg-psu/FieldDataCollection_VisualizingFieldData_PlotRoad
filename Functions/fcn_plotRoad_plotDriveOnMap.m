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
%   View = "all"    : both maps side by side, and a panel under them of the
%                     value against distance (or time); the vehicle moves
%                     through all three together.
%
% The route view can have the same panel under it (ShowPanel=true). The
% drive can also be played live in the figure (Animate=true).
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
%          (ShowPanel=...), (ReferenceCurves=...), (DistanceMarkStep=...), ...
%          (Animate=...), (PlaySpeed=...), (TrailPixels=...), (FramePixels=...), ...
%          (ShowPlayClock=...), (Parent=...), (Position=...), (AxesTag=...), ...
%          (Compact=...), (FigNum=...))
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
%          Station       : N x 1, m, distance along the route (for example
%                          from a path library). Given: the panel's x
%                          axis is distance, and distance marks can be
%                          drawn. Left out: the panel's x axis is time.
%
%      referenceLLA: [latitude longitude] or [latitude longitude altitude]
%      of the point X = 0, Y = 0, degrees.
%
%      (OPTIONAL INPUTS, Name=Value)
%
%      View: "route" (default), "follow" or "all".
%
%      ColorRamp: a ramp name for fcn_plotRoad_colorRamp ("redYellowGreen",
%      the default; "blue") or an M x 3 colormap. Several names, such as
%      ["redYellowGreen" "blue"]: Animate plays the drive once in each, and
%      the last stays; GifFile and PngFile use the first.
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
%      ShowPanel: true to draw the panel under the route view. Default
%      false ("all" always has it; "follow" never).
%
%      ReferenceCurves: [] (default) or a structure array of curves drawn
%      on the panel behind the drive's value, for example a plan or a
%      limit: Name (legend text), X (distance or time, as the panel's x
%      axis), Y (in the value's units), and optional Style (a line style,
%      default '-'), Color (default grey). A curve with one Y value is drawn
%      as a level line across the panel.
%
%      DistanceMarkStep: meters between distance marks along the drive on
%      the route map (light dots with "120 m" labels, light on dark maps
%      and dark on light ones), matched by the panel's x ticks. Default []:
%      a round step giving 5 to 10 marks. 0: none. Needs drive.Station.
%
%      Animate: true plays the drive in the figure FigNum, by the clock
%      (frames are dropped, not slowed, on a slow computer) but never
%      moving the camera more than FramePixels per frame, then leaves
%      the still picture. Closing the figure stops it. A hidden figure
%      plays 20 frames without waiting (tests). Default false.
%
%      PlaySpeed: how many times faster than real time Animate plays.
%      Default 1, real time (Sean, 2026-12-18 23:37: "quite realistic -
%      very smooth").
%
%      TrailPixels: the largest gap, in screen pixels, between the trail's
%      dots on the camera map (the route map when there is no camera), so
%      the eye joins them into a line. The drive is filled in between its
%      times (linear in time) until no step is longer. Default 4 (a dot is
%      about 6 pixels across).
%
%      FramePixels: the most the camera map may move, in screen pixels,
%      from one Animate frame to the next, so the eye blends the frames.
%      Where the vehicle is fast, play slows below PlaySpeed to keep to it.
%      Default Inf: by the clock only. A cap makes play smooth but in slow
%      motion at speed (Sean's trials at 3, 6, 10 and 16, 2026-12-18).
%
%      ShowPlayClock: true writes, large at the top of the figure during
%      Animate, the drive's time, the time since play began (wall clock),
%      and their ratio, to check that play keeps a steady pace. Default
%      false.
%
%      Parent: [] (default) or an open figure to draw into as it is: it is
%      not cleared, moved or brought forward (no figure() call), so the
%      caller's own buttons and plots stay. Used with Position, it puts
%      the drive inside another program's window, such as a demo's panel
%      (W031). Given, it is used in place of FigNum (FigNum=-1 still means
%      fast mode).
%
%      Position: [] (default: the whole figure) or [left bottom width
%      height], shares of the figure from 0 to 1: the space the maps, the
%      panel, the credit line and the play clock are laid out in.
%
%      AxesTag: "" (default) or a Tag given to the maps and the panel this
%      call makes, and to its text boxes (the camera's line, the credit
%      line), so a caller can find them: a demo's navigator keeps axes
%      tagged 'demoPanels_panelTile' between its steps and deletes them at
%      the next panel; the text boxes are the caller's to delete.
%
%      Compact: true for a layout that fits a small space: smaller text,
%      no axis names, no tick labels on the camera map, a taller panel.
%      false for the full layout. Default []: compact when the space is
%      under 80% of the view's own window (660 x 600 pixels for "route",
%      660 x 720 with the panel, 520 x 560 for "follow", 1240 x 800 for
%      "all") in either direction.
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
%          Closed      : true if the figure was closed during Animate
%                        (then no file is written)
%          DrawAtTime  : a function handle, called as
%                        plotInfo.DrawAtTime(t), that moves the vehicle,
%                        its trail and the panel's marker to the drive's
%                        time t (s, as in drive.Time; kept within the
%                        drive) without drawing the maps again: about 40
%                        ms a call with its drawnow, View "all" (W034,
%                        measured hidden). With a camera map, the first
%                        call to a second, different time starts a replay:
%                        the camera's map tiles are first loaded along the
%                        whole drive (a waitbar says about how long, about
%                        0.1 s per 22 m of drive at the default
%                        WindowSize), so the replay does not stop to load
%                        them. Live play (Animate) loads them first too.
%                        Does nothing once the maps are gone. [] when the
%                        figure is not left open (a hidden figure of the
%                        function's own).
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
%      plotRoad:plotDriveOnMap:badView         View is not "route",
%                                              "follow" or "all"
%      plotRoad:plotDriveOnMap:badVehicleSize  the follow or all view has
%                                              no VehicleSize with A, B,
%                                              TrackWidth, TireRadius
%      plotRoad:plotDriveOnMap:badReferenceCurves  ReferenceCurves is not a
%                                              structure array with Name,
%                                              X and Y
%      plotRoad:plotDriveOnMap:noStation       DistanceMarkStep was given
%                                              (not 0) but drive has no
%                                              Station
%      plotRoad:plotDriveOnMap:badValueRange   ValueRange is not [low high]
%                                              with high above low
%      plotRoad:plotDriveOnMap:badPixels       TrailPixels or FramePixels
%                                              is not one number above 0
%                                              (FramePixels may be Inf)
%      plotRoad:plotDriveOnMap:badShowPlayClock  ShowPlayClock is not true
%                                              or false
%      plotRoad:plotDriveOnMap:badParent       Parent is not an open figure
%      plotRoad:plotDriveOnMap:badPosition     Position is not [left bottom
%                                              width height] inside the
%                                              figure (shares 0 to 1)
%      plotRoad:plotDriveOnMap:badCompact      Compact is not [], true or
%                                              false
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
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_plotRoad_plotDriveOnMap
%   % * Release B of W021 (Sean, Q066 A): the panel under the map (value
%   %   against distance or time, ReferenceCurves; piece P8), distance
%   %   marks matched by the panel's ticks, their color picked from the
%   %   map (DistanceMarkStep; P10), View "all" (both maps and the panel
%   %   in one figure; P12), and live play (Animate, PlaySpeed, several
%   %   ColorRamps; P13a)
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_plotRoad_plotDriveOnMap
%   % * Tuning from Sean's T006 step 4 (22:34): at speed, the camera map
%   %   jumped and the trail's dots were too far apart to read as a line
%   %   (measured: 48 pixels apart, 16 pixels per sample). The drive is
%   %   now filled in between its times so steps are a few pixels on
%   %   screen at any speed (TrailPixels), and live play moves the camera
%   %   no more than FramePixels per frame. ShowPlayClock (Sean, 22:55):
%   %   the drive's time, the wall clock's and their ratio on screen
%   %   during play, to check the pace stays steady. Defaults from Sean's
%   %   trials (23:37): FramePixels Inf (by the clock), PlaySpeed 1 (real
%   %   time)
%
% 2026_12_19 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_plotRoad_plotDriveOnMap
%   % * For menu demo 8 (W031; Sean's Q079 A and Q080 C): Parent= (draw
%   %   into a figure as it is, no figure() call), Position= (lay out
%   %   inside a part of the figure, credit line and play clock included),
%   %   AxesTag= (tag the maps and panel), Compact= (small text, no axis
%   %   names, no tick labels on the camera map, a taller panel; chosen
%   %   by the space when not given), and the output
%   %   plotInfo.DrawAtTime(t), which moves the drive to time t without
%   %   drawing the maps again
%
% 2026_12_20 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_plotRoad_plotDriveOnMap
%   % * Faster replay frames (W034; Sean's Q088 B, Q089 B, Q090 B; measured
%   %   hidden in demo 8's View "all", tiles loaded: 79 ms a frame before,
%   %   42 ms after): the panel's legend shows a stand-in dot, not the
%   %   growing dots (an entry linked to them was redrawn every frame), and
%   %   the camera reads the map's shown limits back only once (reading
%   %   them made MATLAB lay out the whole figure every frame)
%   % * The camera's map tiles are loaded along the drive before a replay
%   %   (DrawAtTime's second, different time; Animate on screen), with a
%   %   waitbar: tiles loaded on the fly made the replay jump (Sean, T008b)
%   % * Place names in the map's right half are written on the left of
%   %   their point, and a distance mark near a place keeps its dot but not
%   %   its label (Sean's Q092 A: in demo 8 "Berkey Creamery" ran off the
%   %   map's edge, and "1400 m" sat on it)

% TO-DO:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu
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
    options.ShowPanel = false
    options.ReferenceCurves = []
    options.DistanceMarkStep = []
    options.Animate = false
    options.PlaySpeed = 1
    options.TrailPixels = 4
    options.FramePixels = Inf
    options.ShowPlayClock = false
    options.Parent = []         % A figure to draw into as it is (no figure() call, nothing cleared)
    options.Position = []       % [left bottom width height], shares of the figure, to draw in
    options.AxesTag = ""        % Tag given to the maps and the panel
    options.Compact = []        % true for small text and fewer labels; [] decides by the space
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
        fieldsToMatch = intersect({'X','Y','Yaw','Value','SteeringAngle','Station'}, fieldnames(drive));
        if any(cellfun(@(name) numel(drive.(name))~=numberOfTimes, fieldsToMatch))
            error('plotRoad:plotDriveOnMap:badSizes', ...
                'Each field of drive (X, Y, Yaw, and Value and SteeringAngle if given) must have one value per time.');
        end

        % referenceLLA: 2 or 3 numbers
        if ~isnumeric(referenceLLA) || ~any(numel(referenceLLA)==[2 3]) || any(~isfinite(referenceLLA))
            error('plotRoad:plotDriveOnMap:badReference', ...
                'referenceLLA must be [latitude longitude altitude] or [latitude longitude].');
        end

        % View: one of three words
        if ~isscalar(view) || ~any(view==["route" "follow" "all"])
            error('plotRoad:plotDriveOnMap:badView', ...
                'View must be "route", "follow" or "all".');
        end

        % The follow and all views need the vehicle's sizes
        if view~="route" && (~isstruct(options.VehicleSize) || ~all(isfield(options.VehicleSize, {'A','B','TrackWidth','TireRadius'})))
            error('plotRoad:plotDriveOnMap:badVehicleSize', ...
                'The follow and all views need VehicleSize, a structure with A, B, TrackWidth and TireRadius (m).');
        end

        % ReferenceCurves: [] or a structure array with Name, X, Y
        if ~isempty(options.ReferenceCurves) && (~isstruct(options.ReferenceCurves) ...
                || ~all(isfield(options.ReferenceCurves, {'Name','X','Y'})))
            error('plotRoad:plotDriveOnMap:badReferenceCurves', ...
                'ReferenceCurves must be a structure array with Name, X and Y.');
        end

        % Distance marks need the distance along the route
        if ~isempty(options.DistanceMarkStep) && ~isequal(options.DistanceMarkStep,0) ...
                && ~(isfield(drive,'Station') && ~isempty(drive.Station))
            error('plotRoad:plotDriveOnMap:noStation', ...
                'DistanceMarkStep needs drive.Station, the distance along the route (m).');
        end

        % ValueRange: [] or two numbers, low then high
        if ~isempty(options.ValueRange) && (~isnumeric(options.ValueRange) || numel(options.ValueRange)~=2 ...
                || any(~isfinite(options.ValueRange)) || options.ValueRange(2)<=options.ValueRange(1))
            error('plotRoad:plotDriveOnMap:badValueRange', ...
                'ValueRange must be [low high], two numbers with high above low.');
        end

        % TrailPixels: one number above 0; FramePixels: the same, or Inf
        if ~isnumeric(options.TrailPixels) || ~isscalar(options.TrailPixels) || ~isfinite(options.TrailPixels) ...
                || options.TrailPixels<=0 || ~isnumeric(options.FramePixels) || ~isscalar(options.FramePixels) ...
                || isnan(options.FramePixels) || options.FramePixels<=0
            error('plotRoad:plotDriveOnMap:badPixels', ...
                'TrailPixels must be one number above 0, and FramePixels one number above 0 or Inf.');
        end

        % ShowPlayClock: true or false
        if ~isscalar(options.ShowPlayClock) || ~(islogical(options.ShowPlayClock) || isnumeric(options.ShowPlayClock)) ...
                || ~any(double(options.ShowPlayClock)==[0 1])
            error('plotRoad:plotDriveOnMap:badShowPlayClock', ...
                'ShowPlayClock must be true or false.');
        end

        % Parent: [] or an open figure
        if ~isempty(options.Parent) && (~isscalar(options.Parent) || ~isgraphics(options.Parent, 'figure'))
            error('plotRoad:plotDriveOnMap:badParent', ...
                'Parent must be the handle of an open figure.');
        end

        % Position: [] or [left bottom width height], inside the figure
        if ~isempty(options.Position) && (~isnumeric(options.Position) || numel(options.Position)~=4 ...
                || any(~isfinite(options.Position)) || any(options.Position(3:4)<=0) ...
                || any(options.Position(1:2)<0) || any(options.Position(1:2)+options.Position(3:4) > 1+1E-9))
            error('plotRoad:plotDriveOnMap:badPosition', ...
                'Position must be [left bottom width height], shares of the figure from 0 to 1, inside it.');
        end

        % Compact: [] or true or false
        if ~isempty(options.Compact) && (~isscalar(options.Compact) ...
                || ~(islogical(options.Compact) || isnumeric(options.Compact)) || ~any(double(options.Compact)==[0 1]))
            error('plotRoad:plotDriveOnMap:badCompact', ...
                'Compact must be [], true or false.');
        end
    end
end

% Files asked for?
gifFile = string(options.GifFile);
pngFile = string(options.PngFile);
flag_files = strlength(gifFile)>0 || strlength(pngFile)>0;

% Draw? A figure number or a Parent figure asks for it; with neither,
% files ask for a hidden figure of the function's own (D033). Fast mode
% draws nothing.
flag_do_plots = 0;
flag_own_figure = 0;
if 0==flag_max_speed
    if ~isempty(figNum) || ~isempty(options.Parent)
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
    'GifFile', "", 'PngFile', "", 'Closed', false, 'DrawAtTime', []);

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
    % One colormap per ramp named; the first is used for files
    if isnumeric(options.ColorRamp)
        colorMaps = {options.ColorRamp};
    else
        rampNames = string(options.ColorRamp);
        colorMaps = cell(1,numel(rampNames));
        for ith_ramp = 1:numel(rampNames)
            colorMaps{ith_ramp} = fcn_plotRoad_colorRamp(rampNames(ith_ramp), FigNum=-1);
        end
    end
    colorMap = colorMaps{1};
    valueRange = options.ValueRange;
    if isempty(valueRange)
        valueRange = [0 max(10*ceil(max(valueHistory)/10), 10)];
    end
    if isfield(drive,'SteeringAngle') && ~isempty(drive.SteeringAngle)
        steeringHistory = drive.SteeringAngle(:);
    else
        steeringHistory = zeros(numberOfTimes,1);
    end

    % Distance along the route, if given (the panel's x axis and the marks)
    stationHistory = [];
    if isfield(drive,'Station') && ~isempty(drive.Station)
        stationHistory = drive.Station(:);
    end

    % Defaults that depend on the view. Each map has its own basemap:
    % streets for the whole route, satellite under the camera
    routeBasemap = string(options.Basemap);
    followBasemap = routeBasemap;
    if strlength(routeBasemap)==0
        routeBasemap = "streets-dark";
        followBasemap = "satellite";
    end
    frameStep = options.FrameStep;
    if isempty(frameStep)
        if view=="route", frameStep = (timeHistory(end) - timeHistory(1))/49; else, frameStep = 0.5; end
    end
    tileWait = options.TileWait;
    if isempty(tileWait)
        tileWait = double(view~="route");   % a moving map needs time for its tiles
    end
    firstWait = 3;
    if tileWait==0 && routeBasemap=="none"
        firstWait = 0;   % nothing to wait for
    end
    showTime = options.ShowTime;
    if isempty(showTime)
        if view~="follow" || options.Animate
            showTime = timeHistory(end);
        else
            [~, mostSteering] = max(abs(steeringHistory));
            showTime = timeHistory(mostSteering);
        end
    end
    flag_panel = view=="all" || (view=="route" && options.ShowPanel);

    % Where each part goes, as shares of the figure. With "all" the two
    % maps share one colorbar (the camera's), one title line and one
    % credit line
    layout = struct('Route', [0.09 0.1 0.76 0.8], 'Panel', [], 'Follow', [0.2 0.1 0.62 0.8], 'Shared', false);
    if view=="route" && flag_panel
        layout.Route = [0.09 0.36 0.78 0.58];
        layout.Panel = [0.09 0.08 0.78 0.2];
    elseif view=="all"
        layout = struct('Route', [0.075 0.43 0.39 0.5], 'Panel', [0.075 0.07 0.845 0.27], ...
            'Follow', [0.55 0.43 0.37 0.5], 'Shared', true);
    end

    % The figure: the Parent as it is (no figure() call, nothing cleared, so
    % a caller's buttons and plots stay), or a figure of the function's own,
    % or the one numbered FigNum
    windowSizes = struct('route', [660 600], 'follow', [520 560], 'all', [1240 800]);
    if view=="route" && flag_panel
        windowSizes.route = [660 720];
    end
    if ~isempty(options.Parent)
        figHandle = options.Parent;
    else
        figHandle = fcn_INTERNAL_figure(flag_own_figure, figNum, windowSizes.(view));
    end

    % The space to draw in (Position, shares of the figure), and whether
    % it is small: under 80% of the view's own window in either direction
    % (W031, Sean's Q080 C: the views squeezed into a demo's panel area had
    % overlapping labels). Compact: smaller text, no axis names, no tick
    % labels on the camera map, a taller panel
    drawArea = [0 0 1 1];
    if ~isempty(options.Position)
        drawArea = reshape(options.Position, 1, 4);
    end
    figurePixels = getpixelposition(figHandle);
    areaPixels = drawArea(3:4).*figurePixels(3:4);
    flagCompact = options.Compact;
    if isempty(flagCompact)
        flagCompact = any(areaPixels < 0.8*windowSizes.(view));
    end
    layout.Compact = logical(flagCompact);
    if layout.Compact && view=="all"
        layout.Route = [0.075 0.50 0.39 0.43];
        layout.Follow = [0.55 0.50 0.37 0.43];
        layout.Panel = [0.075 0.13 0.845 0.28];
    elseif layout.Compact && view=="route" && flag_panel
        layout.Route = [0.09 0.47 0.78 0.48];
        layout.Panel = [0.09 0.13 0.78 0.26];
    end
    % Every part's place, from shares of the space to shares of the figure
    layout.Area = drawArea;
    toFigure = @(share) [drawArea(1)+share(1)*drawArea(3), drawArea(2)+share(2)*drawArea(4), share(3)*drawArea(3), share(4)*drawArea(4)];
    for partName = ["Route" "Panel" "Follow"]
        if ~isempty(layout.(partName))
            layout.(partName) = toFigure(layout.(partName));
        end
    end

    % Fill in the drive between its times, so no step is longer on screen
    % than the trail's dot gap (TrailPixels) or a frame's move
    % (FramePixels). The scale is the camera map's: WindowSize meters across
    % its width. Without a camera it is the route map's, whose width in
    % meters is estimated from the drive's size and the map's margins
    if view=="route"
        mapWidthPixels = layout.Route(3)*figurePixels(3);
        mapWidthMeters = max(max(drive.X)-min(drive.X), max(drive.Y)-min(drive.Y)) + 150;
    else
        mapWidthPixels = layout.Follow(3)*figurePixels(3);
        mapWidthMeters = options.WindowSize;
    end
    finePixels = min(options.TrailPixels, options.FramePixels)/2;
    [drive, valueHistory, steeringHistory, stationHistory] = fcn_INTERNAL_fillIn(drive, valueHistory, ...
        steeringHistory, stationHistory, finePixels*mapWidthMeters/mapWidthPixels);
    timeHistory = drive.Time(:);
    numberOfTimes = numel(timeHistory);
    driveLLA = fcn_GPS_enu2lla([drive.X(:) drive.Y(:) zeros(numberOfTimes,1)], referenceLLA);
    driveLatLon = driveLLA(:,1:2);
    options.TrailStep = max(1, floor(options.TrailPixels/finePixels));   % rows from one trail dot to the next
    options.FrameRows = max(1, floor(options.FramePixels/finePixels));   % the most rows one frame may move

    % Draw each part once, then move them all to each time
    scene = struct('Route', [], 'Follow', [], 'Panel', []);
    distanceMarks = fcn_INTERNAL_distanceMarks(options.DistanceMarkStep, stationHistory);
    if view~="follow"
        scene.Route = fcn_INTERNAL_routeScene(figHandle, driveLatLon, valueHistory, flag_has_value, options, routeBasemap, ...
            colorMap, valueRange, timeHistory, layout, stationHistory, distanceMarks);
    end
    if view~="route"
        scene.Follow = fcn_INTERNAL_followScene(figHandle, driveLatLon, valueHistory, flag_has_value, options, followBasemap, ...
            colorMap, valueRange, layout);
        scene.Follow.VehicleXY = fcn_INTERNAL_vehicleParts(options.VehicleSize);
    end
    if flag_panel
        scene.Panel = fcn_INTERNAL_panelScene(figHandle, valueHistory, flag_has_value, options, colorMap, valueRange, ...
            timeHistory, stationHistory, distanceMarks, layout);
    end
    % The maps and the panel this function made, and its text boxes (the
    % camera's line, the credit line), tagged if asked: a demo's navigator
    % keeps axes tagged 'demoPanels_panelTile' between its steps, and a
    % caller can find the text boxes to remove them with the axes
    sceneAxes = gobjects(0);
    sceneBoxes = gobjects(0);
    if ~isempty(scene.Route)
        sceneAxes(end+1) = scene.Route.MapAxes;
        sceneBoxes = [sceneBoxes scene.Route.CreditBox];
    end
    if ~isempty(scene.Follow)
        sceneAxes(end+1) = scene.Follow.MapAxes;
        sceneBoxes = [sceneBoxes scene.Follow.Info scene.Follow.CreditBox];
    end
    if ~isempty(scene.Panel), sceneAxes(end+1) = ancestor(scene.Panel.Dots, 'axes'); end
    if strlength(string(options.AxesTag))>0
        set([sceneAxes sceneBoxes], 'Tag', char(options.AxesTag));
    end
    drawRow = @(row) fcn_INTERNAL_drawRow(scene, row, drive, driveLatLon, valueHistory, steeringHistory, ...
        timeHistory, options, referenceLLA);
    % With a camera map: where its tiles are loaded ahead of a replay (live
    % play, or the second time DrawAtTime is asked for; Sean's Q089 B)
    followAxes = [];
    preloadRows = [];
    if ~isempty(scene.Follow)
        followAxes = scene.Follow.MapAxes;
        preloadRows = fcn_INTERNAL_preloadRows(driveLatLon, options.WindowSize);
    end

    % Played live, once per color ramp: each frame is the moment the clock
    % has reached, so a slow computer drops frames instead of playing in
    % slow motion
    if options.Animate
        flagVisible = strcmp(get(figHandle,'Visible'),'on') && usejava('desktop');
        if flagVisible && ~isempty(followAxes)
            fcn_INTERNAL_preloadTiles(drawRow, preloadRows, followAxes);   % no stops to load tiles while it plays
        end
        drawRow(1);
        if flagVisible
            drawnow; pause(2);   % the first map pictures arrive
        end
        for ith_ramp = 1:numel(colorMaps)
            fcn_INTERNAL_recolor(figHandle, colorMaps{ith_ramp});
            fcn_INTERNAL_play(figHandle, drawRow, timeHistory, options.PlaySpeed, options.FrameRows, flagVisible, ...
                isequal(double(options.ShowPlayClock), 1), layout.Area);
            if ~isgraphics(figHandle)
                break;   % the figure was closed
            end
            if flagVisible && ith_ramp < numel(colorMaps)
                pause(1.5);   % time to see the finished drive before the next colors
            end
        end
        if isgraphics(figHandle)
            fcn_INTERNAL_recolor(figHandle, colorMap);   % files use the first ramp
        end
    end
    if ~isgraphics(figHandle)
        % Closed during play: nothing more to draw or write
        plotInfo.Closed = true;
        return;
    end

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
    if options.Animate && numel(colorMaps)>1
        fcn_INTERNAL_recolor(figHandle, colorMaps{end});   % the last ramp played stays
    end
    if flag_own_figure
        close(figHandle);
    else
        % A quick way to show another moment later, without drawing the
        % maps again: plotInfo.DrawAtTime(t) moves the vehicle, trail and
        % panel to the drive's time t (s, as in drive.Time). A caller such
        % as a demo's navigator calls it at each step (W031)
        plotInfo.DrawAtTime = @(t) fcn_INTERNAL_drawAtTime(t, drawRow, timeHistory, sceneAxes, followAxes, preloadRows);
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
    colorMap, valueRange, timeHistory, layout, stationHistory, distanceMarks)
% The whole route on a map, framed to the drive, the route and the places
mapAxes = geoaxes(figHandle, 'Position', layout.Route);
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
if flagHasValue && ~layout.Shared   % with "all", the camera's colorbar serves both maps
    colorBar = colorbar(mapAxes);
    colorBar.Label.String = char(options.ValueLabel);
elseif ~flagHasValue
    scene.Trace.CData = colorMap(round(end/2),:);   % one color
end
scene.Car = geoplot(mapAxes, driveLatLon(1,1), driveLatLon(1,2), 'o', 'MarkerSize', 13, ...
    'MarkerFaceColor', '#f2a600', 'MarkerEdgeColor', '#191919', 'LineWidth', 2);
% Place names and marks: light on dark maps, dark on light ones
labelColor = 'k';
markColor = [0.45 0.45 0.45];
if contains(basemapName, ["dark" "satellite"])
    labelColor = 'w';
    markColor = [0.78 0.78 0.78];
end
% Where labels fit (Sean's Q092 A: in demo 8 the end's name ran off the
% map's right edge, and the "1400 m" mark sat on it): the map's limits as
% shown, read once here; a place in the map's right half has its name on
% the left of its point; a distance mark closer to a place than a tenth of
% the map's width keeps its dot but not its label
[~, shownLongitudes] = geolimits(mapAxes);
middleLongitude = mean(shownLongitudes);
mapWidthMeters = diff(shownLongitudes)*111320*cosd(mean(allLatLon(:,1)));
placeLatLon = zeros(0,2);
if ~isempty(options.Places)
    placeLatLon = vertcat(options.Places.LatLon);
end
% Distance marks along the drive: light dots, each labelled "120 m", at
% the same distances as the panel's x ticks
if ~isempty(distanceMarks)
    [uniqueStations, uniqueRows] = unique(stationHistory);
    markLL = interp1(uniqueStations, driveLatLon(uniqueRows,:), distanceMarks(:), 'linear', NaN);
    geoplot(mapAxes, markLL(:,1), markLL(:,2), 'o', 'MarkerSize', 4, 'MarkerFaceColor', markColor, 'MarkerEdgeColor', 'none');
    labelled = distanceMarks(:)>0 | isempty(options.Places);   % at 0 m, the start's name is the label
    for ith_place = 1:size(placeLatLon,1)
        metersToPlace = hypot((markLL(:,1) - placeLatLon(ith_place,1))*111320, ...
            (markLL(:,2) - placeLatLon(ith_place,2))*111320*cosd(placeLatLon(ith_place,1)));
        labelled = labelled & ~(metersToPlace < 0.1*mapWidthMeters);
    end
    text(mapAxes, markLL(labelled,1), markLL(labelled,2), compose("    %g m", distanceMarks(labelled)'), ...
        'FontSize', 8, 'Color', markColor, 'VerticalAlignment', 'middle', 'Tag', 'distanceMark');
end
for ith_place = 1:numel(options.Places)
    placeName = string(options.Places(ith_place).Name);
    if placeLatLon(ith_place,2) > middleLongitude
        placeText = placeName + "     ";   % name on the left of the point
        placeAlignment = 'right';
    else
        placeText = "     " + placeName;   % name on the right of the point
        placeAlignment = 'left';
    end
    text(mapAxes, placeLatLon(ith_place,1), placeLatLon(ith_place,2), placeText, ...
        'FontWeight', 'bold', 'FontSize', 11, 'Color', labelColor, 'HorizontalAlignment', placeAlignment, 'Tag', 'placeName');
end
mapAxes.LatitudeAxis.TickLabelFormat = 'dd';
mapAxes.LongitudeAxis.TickLabelFormat = 'dd';
titleString = string(options.TitleString);
if strlength(titleString)==0
    titleString = sprintf('The drive: %.1f s', timeHistory(end) - timeHistory(1));
end
title(mapAxes, titleString, 'FontSize', 10 - layout.Compact);
if layout.Compact
    % Small space: smaller tick labels, no axis names (the degree signs
    % and N/W say what the numbers are)
    set(mapAxes, 'FontSize', 8);
    mapAxes.LatitudeAxis.Label.String = '';
    mapAxes.LongitudeAxis.Label.String = '';
end
scene.TimeText = text(mapAxes, 0.01, 0.97, '', 'Units', 'normalized', 'FontSize', 10, 'FontWeight', 'bold', ...
    'Color', labelColor, 'VerticalAlignment', 'top');
if layout.Shared
    set(scene.TimeText, 'Visible', 'off');   % the camera's line shows the time
end
scene.CreditBox = fcn_INTERNAL_credit(figHandle, options.CreditText, layout.Area);
% The dots no more than TrailPixels apart (closer still on this map when
% the camera's sets the scale)
scene.TraceRows = (1:options.TrailStep:numel(valueHistory))';
scene.FlagHasValue = flagHasValue;
scene.MapAxes = mapAxes;
end % Ends fcn_INTERNAL_routeScene

%% fcn_INTERNAL_followScene
function scene = fcn_INTERNAL_followScene(figHandle, driveLatLon, valueHistory, flagHasValue, options, basemapName, ...
    colorMap, valueRange, layout)
% The follow view: the camera window, the vehicle, its trail
mapPosition = layout.Follow;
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
    colorBar.Position = [mapPosition(1)+mapPosition(3)+0.02 mapPosition(2) min(0.035, 0.05*mapPosition(3)) mapPosition(4)];
else
    scene.Trail.CData = colorMap(round(end/2),:);
end
if layout.Compact
    % Small space: no axis names and no tick labels on the camera map (its
    % scale bar gives the size); they would run into the route map beside
    % it (W031 test panel, 2026-12-19)
    set(mapAxes, 'FontSize', 8);
    mapAxes.LatitudeAxis.Label.String = '';
    mapAxes.LongitudeAxis.Label.String = '';
end
scene.FlagTickLabels = ~layout.Compact;
mapAxes.InnerPosition = mapPosition;
scene.Body = geoplot(mapAxes, NaN, NaN, '-', 'Color', '#191919', 'LineWidth', 5);
scene.BodyFill = geoplot(mapAxes, NaN, NaN, '-', 'Color', '#f2a600', 'LineWidth', 3);
scene.Wheels = geoplot(mapAxes, NaN, NaN, '-', 'Color', '#191919', 'LineWidth', 6);
% Lined up on the left, so the title does not slide as its numbers change
scene.Info = annotation(figHandle, 'textbox', [mapPosition(1)-0.02 mapPosition(2)+mapPosition(4)+0.005 min(0.78, 1-mapPosition(1)) 0.05], ...
    'String', string(options.TitleString), 'EdgeColor', 'none', 'FontSize', 11 - 2*layout.Compact, 'FontWeight', 'bold', ...
    'HorizontalAlignment', 'left', 'VerticalAlignment', 'bottom');
scene.CreditBox = [];
if ~layout.Shared   % with "all", the route map has written the credit
    scene.CreditBox = fcn_INTERNAL_credit(figHandle, options.CreditText, layout.Area);
end
scene.TrailRows = (1:options.TrailStep:numel(valueHistory))';   % dots TrailPixels apart
scene.FlagHasValue = flagHasValue;
% With "all" the title is the route map's; this line always shows the time
scene.FlagOwnTitle = ~layout.Shared && strlength(string(options.TitleString))>0;
scene.MapAxes = mapAxes;
end % Ends fcn_INTERNAL_followScene

%% fcn_INTERNAL_panelScene
function scene = fcn_INTERNAL_panelScene(figHandle, valueHistory, flagHasValue, options, colorMap, valueRange, ...
    timeHistory, stationHistory, distanceMarks, layout)
% The panel under the map: the value against distance (or time), the
% reference curves behind it, and a marker at the vehicle
panelAxes = axes(figHandle, 'Position', layout.Panel);
hold(panelAxes, 'on'); grid(panelAxes, 'on'); box(panelAxes, 'on');
if isempty(stationHistory)
    panelX = timeHistory - timeHistory(1);
    xlabel(panelAxes, 'Time (s)');
else
    panelX = stationHistory;
    xlabel(panelAxes, 'Distance along the route (m)');
end
legendNames = {};
legendHandles = gobjects(0);
for ith_curve = 1:numel(options.ReferenceCurves)
    thisCurve = options.ReferenceCurves(ith_curve);
    curveStyle = '-';
    curveColor = [0.61 0.61 0.61];
    if isfield(thisCurve,'Style') && ~isempty(thisCurve.Style), curveStyle = thisCurve.Style; end
    if isfield(thisCurve,'Color') && ~isempty(thisCurve.Color), curveColor = thisCurve.Color; end
    curveX = thisCurve.X(:);
    curveY = thisCurve.Y(:);
    if isscalar(curveY)
        curveX = [min(panelX) max(panelX)];   % a level line across the panel
        curveY = curveY*[1 1];
    end
    legendHandles(end+1) = plot(panelAxes, curveX, curveY, curveStyle, 'Color', curveColor, 'LineWidth', 1.5); %#ok<AGROW>
    legendNames{end+1} = char(thisCurve.Name); %#ok<AGROW>
end
scene.Dots = scatter(panelAxes, panelX(1), valueHistory(1), 12, valueHistory(1), 'filled');
if ~flagHasValue
    scene.Dots.CData = colorMap(round(end/2),:);
end
% The legend shows a stand-in dot that never changes, not the growing dots
% themselves: a legend entry linked to the dots is redrawn every time their
% data change, which cost about 15 to 28 ms a frame in demo 8's replay
% (W034, measured hidden). The stand-in has no points, so only the legend
% shows it, in the color of the first value.
legendHandles(end+1) = scatter(panelAxes, NaN, NaN, 12, scene.Dots.CData(1,:), 'filled');
legendNames{end+1} = char(options.ValueLabel);
scene.Car = plot(panelAxes, panelX(1), valueHistory(1), 'o', 'MarkerSize', 10, 'MarkerFaceColor', '#f2a600', ...
    'MarkerEdgeColor', '#191919', 'LineWidth', 1.5);
colormap(panelAxes, colorMap);
clim(panelAxes, valueRange);
xlim(panelAxes, [min(panelX) max(max(panelX), min(panelX)+1)]);
ylim(panelAxes, [min(0, valueRange(1)) valueRange(1) + 1.3*diff(valueRange)]);   % room above the curve for the time
ylabel(panelAxes, char(options.ValueLabel));
if ~isempty(distanceMarks)
    xticks(panelAxes, distanceMarks);
end
panelLegend = legend(panelAxes, legendHandles, legendNames, 'Location', 'southoutside', 'Orientation', 'horizontal', 'AutoUpdate', 'off');
if layout.Compact
    % Small space: smaller text, so the panel keeps room for its curve
    set(panelAxes, 'FontSize', 8);
    set(panelLegend, 'FontSize', 7);
end
scene.TimeText = text(panelAxes, 0.01, 0.9, '', 'Units', 'normalized', 'FontSize', 10, 'FontWeight', 'bold', 'Color', '#191919');
if layout.Shared
    set(scene.TimeText, 'Visible', 'off');   % the camera's line shows the time
end
scene.PanelX = panelX;
scene.FlagHasValue = flagHasValue;
scene.Rows = (1:options.TrailStep:numel(valueHistory))';
end % Ends fcn_INTERNAL_panelScene

%% fcn_INTERNAL_distanceMarks
function distanceMarks = fcn_INTERNAL_distanceMarks(markStep, stationHistory)
% The distances to mark: every markStep meters, or a round step giving 5
% to 10 marks; none without stations, or with markStep 0
distanceMarks = [];
if isempty(stationHistory) || isequal(markStep, 0)
    return;
end
pathStart = min(stationHistory);
pathLength = max(stationHistory) - pathStart;
if pathLength<=0
    return;
end
if isempty(markStep)
    roundSteps = [1 2 5 10]*10^floor(log10(pathLength/10));
    markStep = roundSteps(find(roundSteps >= pathLength/10, 1));
end
distanceMarks = markStep*(ceil(pathStart/markStep):floor(max(stationHistory)/markStep));
end % Ends fcn_INTERNAL_distanceMarks

%% fcn_INTERNAL_play
function fcn_INTERNAL_play(figHandle, drawRow, timeHistory, playSpeed, frameRows, flagVisible, flagShowClock, drawArea)
% Plays the drive in the open figure. Shown: each frame moves the drive on
% by the time the clock has run (times playSpeed), but by no more than
% frameRows rows, so the map never jumps more than FramePixels; where the
% vehicle is fast, play slows instead. The short pause lets the map
% pictures arrive and lets a click on the window's close button through.
% Hidden (a test): 20 frames, no waiting. With flagShowClock, a large line
% at the top shows the drive's time, the wall clock's since play began,
% and their ratio, each frame (at the top of drawArea, the space drawn in)
clockText = [];
if flagShowClock
    clockPosition = [drawArea(1)+0.25*drawArea(3), drawArea(2)+0.94*drawArea(4), 0.5*drawArea(3), 0.06*drawArea(4)];
    clockText = annotation(figHandle, 'textbox', clockPosition, 'String', '', 'EdgeColor', 'none', ...
        'FontSize', 20, 'FontWeight', 'bold', 'HorizontalAlignment', 'center', 'Color', '#c00000', ...
        'BackgroundColor', 'w', 'Tag', 'playClock');
end
showClock = @(row, wallSeconds) fcn_INTERNAL_showPlayClock(clockText, timeHistory(row) - timeHistory(1), wallSeconds);
if flagVisible
    numberOfRows = numel(timeHistory);
    row = 1;
    driveTime = timeHistory(1);
    playClock = tic;
    frameClock = tic;
    while row < numberOfRows && isgraphics(figHandle)
        wallSeconds = toc(frameClock);
        frameClock = tic;
        farthestRow = min(row + frameRows, numberOfRows);
        driveTime = min(driveTime + playSpeed*wallSeconds, timeHistory(farthestRow));
        row = find(timeHistory <= driveTime, 1, 'last');
        drawRow(row);
        showClock(row, toc(playClock));
        drawnow; pause(0.03);
    end
    return;
end
for thisRow = round(linspace(1, numel(timeHistory), 20))
    drawRow(thisRow);
    showClock(thisRow, NaN);
end
end % Ends fcn_INTERNAL_play

%% fcn_INTERNAL_showPlayClock
function fcn_INTERNAL_showPlayClock(clockText, driveSeconds, wallSeconds)
% The play clock's line: drive time, wall time, and drive time per wall
% second. Nothing when there is no clock
if isempty(clockText) || ~isgraphics(clockText)
    return;
end
clockText.String = sprintf('drive %5.2f s   wall %5.2f s   ratio %4.2fx', driveSeconds, wallSeconds, driveSeconds/wallSeconds);
end % Ends fcn_INTERNAL_showPlayClock

%% fcn_INTERNAL_fillIn
function [fineDrive, fineValue, fineSteering, fineStation] = fcn_INTERNAL_fillIn(drive, valueHistory, ...
    steeringHistory, stationHistory, maxStepMeters)
% The drive with times added between its own, so no step is longer than
% maxStepMeters. Each step is cut into equal pieces, and every field is
% filled in linearly in time (the yaw unwrapped first, so it turns the
% short way). At most 20000 times: a longer drive gets longer steps
maxTimes = 20000;
times = drive.Time(:);
stepMeters = hypot(diff(drive.X(:)), diff(drive.Y(:)));
if sum(ceil(stepMeters/maxStepMeters)) > maxTimes
    maxStepMeters = sum(stepMeters)/maxTimes;
end
piecesPerStep = max(1, ceil(stepMeters/maxStepMeters));
fineTimes = zeros(sum(piecesPerStep)+1, 1);
fineTimes(1) = times(1);
lastRow = 1;
for ith_step = 1:numel(stepMeters)
    numberOfPieces = piecesPerStep(ith_step);
    fineTimes(lastRow+(1:numberOfPieces)) = times(ith_step) + (1:numberOfPieces)'/numberOfPieces*(times(ith_step+1) - times(ith_step));
    lastRow = lastRow + numberOfPieces;
end
fineDrive = drive;
fineDrive.Time = fineTimes;
fineDrive.X = interp1(times, drive.X(:), fineTimes);
fineDrive.Y = interp1(times, drive.Y(:), fineTimes);
fineDrive.Yaw = interp1(times, unwrap(drive.Yaw(:)), fineTimes);
for fieldName = ["Value" "SteeringAngle" "Station"]
    if isfield(drive, fieldName) && ~isempty(drive.(fieldName))
        fineDrive.(fieldName) = interp1(times, drive.(fieldName)(:), fineTimes);
    end
end
fineValue = interp1(times, valueHistory, fineTimes);
fineSteering = interp1(times, steeringHistory, fineTimes);
fineStation = stationHistory;
if ~isempty(stationHistory)
    fineStation = interp1(times, stationHistory, fineTimes);
end
end % Ends fcn_INTERNAL_fillIn

%% fcn_INTERNAL_recolor
function fcn_INTERNAL_recolor(figHandle, colorMap)
% The same values in other colors, in every map and panel of the figure
allAxes = [findall(figHandle, 'Type', 'geoaxes'); findall(figHandle, 'Type', 'axes')];
for ith_axes = 1:numel(allAxes)
    colormap(allAxes(ith_axes), colorMap);
end
end % Ends fcn_INTERNAL_recolor

%% fcn_INTERNAL_credit
function creditBox = fcn_INTERNAL_credit(figHandle, creditText, drawArea)
% A line of small text at the bottom of drawArea (the space drawn in,
% shares of the figure), if any; its handle ([] if none)
creditBox = [];
if strlength(string(creditText))>0
    creditPosition = [drawArea(1)+0.01*drawArea(3), drawArea(2), 0.98*drawArea(3), 0.03*drawArea(4)];
    creditBox = annotation(figHandle, 'textbox', creditPosition, 'String', char(creditText), 'EdgeColor', 'none', ...
        'FontSize', 8, 'HorizontalAlignment', 'left');
end
end % Ends fcn_INTERNAL_credit

%% fcn_INTERNAL_drawAtTime
function fcn_INTERNAL_drawAtTime(timeWanted, drawRow, timeHistory, sceneAxes, followAxes, preloadRows)
% plotInfo.DrawAtTime: the drive shown at the time nearest timeWanted
% (kept within the drive's times). Does nothing once the maps are gone
% (the figure closed, or a demo's navigator moved to another panel).
% With a camera map (followAxes), the first call that moves to a second,
% different time is the start of a replay: the camera's map tiles are
% loaded along the whole drive first (fcn_INTERNAL_preloadTiles, Sean's
% Q089 B), so the replay does not stop to load them
if isempty(sceneAxes) || ~all(isgraphics(sceneAxes))
    return;
end
timeWanted = min(max(timeWanted, timeHistory(1)), timeHistory(end));
row = interp1(timeHistory, (1:numel(timeHistory))', timeWanted, 'nearest');
if ~isempty(followAxes) && ~isappdata(followAxes, 'plotDriveOnMap_tilesLoaded')
    if isappdata(followAxes, 'plotDriveOnMap_firstRow') && getappdata(followAxes, 'plotDriveOnMap_firstRow')~=row
        fcn_INTERNAL_preloadTiles(drawRow, preloadRows, followAxes);
    else
        setappdata(followAxes, 'plotDriveOnMap_firstRow', row);
    end
end
drawRow(row);
end % Ends fcn_INTERNAL_drawAtTime

%% fcn_INTERNAL_preloadRows
function preloadRows = fcn_INTERNAL_preloadRows(driveLatLon, windowSize)
% The rows where the camera stops to load its map tiles ahead of a replay:
% one every half camera window of travel (windowSize/2 m), so the windows
% overlap and every tile the replay will show is loaded, plus the last row
metersPerDegreeLatitude = 111320;
metersPerDegreeLongitude = 111320*cosd(mean(driveLatLon(:,1)));
stepMeters = hypot(diff(driveLatLon(:,1))*metersPerDegreeLatitude, diff(driveLatLon(:,2))*metersPerDegreeLongitude);
travelled = [0; cumsum(stepMeters)];
spacing = windowSize/2;
[~, preloadRows] = unique(floor(travelled/spacing), 'first');
preloadRows = unique([preloadRows(:); numel(travelled)]);
end % Ends fcn_INTERNAL_preloadRows

%% fcn_INTERNAL_preloadTiles
function fcn_INTERNAL_preloadTiles(drawRow, preloadRows, followAxes)
% Loads the camera's map tiles along the drive before a replay (Sean's
% Q089 B: map tiles loaded on the fly made the replay jump; with them
% loaded first, no frame of demo 8's replay took over 200 ms, W034). The
% camera visits each preload row once. A waitbar says about how long it
% takes (0.1 s a stop, measured hidden); in a hidden run (no desktop, or
% a hidden figure) the waitbar is made hidden, as IVSG demos do.
setappdata(followAxes, 'plotDriveOnMap_tilesLoaded', true);
secondsGuess = ceil(0.1*numel(preloadRows));
figHandle = ancestor(followAxes, 'figure');
flagShowWaitbar = usejava('desktop') && ~batchStartupOptionUsed && strcmp(get(figHandle, 'Visible'), 'on');
waitbarHandle = waitbar(0, sprintf('Loading the camera''s map tiles along the drive (about %.0f s)...', secondsGuess), ...
    'Name', 'plotDriveOnMap', 'Visible', 'off');
if flagShowWaitbar
    set(waitbarHandle, 'Visible', 'on');
end
waitbarGuard = onCleanup(@() delete(waitbarHandle(isgraphics(waitbarHandle)))); %#ok<NASGU>  even if it errors
for ith_stop = 1:numel(preloadRows)
    if ~isgraphics(followAxes)
        return;   % the figure was closed meanwhile
    end
    drawRow(preloadRows(ith_stop));
    drawnow;
    if isgraphics(waitbarHandle) && mod(ith_stop, 5)==0
        waitbar(ith_stop/numel(preloadRows), waitbarHandle);
    end
end
end % Ends fcn_INTERNAL_preloadTiles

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
function fcn_INTERNAL_drawRow(allScenes, row, drive, driveLatLon, valueHistory, steeringHistory, timeHistory, options, referenceLLA)
% Moves every part of the drawing (route map, panel, camera) to one row of
% the drive
if ~isempty(allScenes.Route)
    fcn_INTERNAL_drawRouteRow(allScenes.Route, row, driveLatLon, valueHistory, timeHistory, options);
end
if ~isempty(allScenes.Panel)
    fcn_INTERNAL_drawPanelRow(allScenes.Panel, row, valueHistory, timeHistory, options);
end
if ~isempty(allScenes.Follow)
    fcn_INTERNAL_drawFollowRow(allScenes.Follow, row, drive, driveLatLon, valueHistory, steeringHistory, timeHistory, options, referenceLLA);
end
end % Ends fcn_INTERNAL_drawRow

%% fcn_INTERNAL_drawRouteRow
function fcn_INTERNAL_drawRouteRow(scene, row, driveLatLon, valueHistory, timeHistory, options)
% The whole route, up to one row of the drive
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
end % Ends fcn_INTERNAL_drawRouteRow

%% fcn_INTERNAL_drawPanelRow
function fcn_INTERNAL_drawPanelRow(scene, row, valueHistory, timeHistory, options)
% The panel, up to one row of the drive
shown = scene.Rows(scene.Rows <= row);
if scene.FlagHasValue
    set(scene.Dots, 'XData', scene.PanelX(shown), 'YData', valueHistory(shown), 'CData', valueHistory(shown));
else
    set(scene.Dots, 'XData', scene.PanelX(shown), 'YData', valueHistory(shown));
end
set(scene.Car, 'XData', scene.PanelX(row), 'YData', valueHistory(row));
set(scene.TimeText, 'String', sprintf('t = %.1f s, %s %.0f', timeHistory(row) - timeHistory(1), ...
    char(options.ValueLabel), valueHistory(row)));
end % Ends fcn_INTERNAL_drawPanelRow

%% fcn_INTERNAL_drawFollowRow
function fcn_INTERNAL_drawFollowRow(scene, row, drive, driveLatLon, valueHistory, steeringHistory, timeHistory, options, referenceLLA)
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
% The limits the map shows (it widens one direction to fit its shape),
% for the tick marks. Read back from the map only the first time: reading
% them makes MATLAB lay out the whole figure at once, which cost about 22
% ms of a 64 ms frame in demo 8's replay (W034, measured hidden). After
% that, the shown half-widths are kept on the map axes and used about the
% vehicle; the map's size does not change while it plays.
if isappdata(scene.MapAxes, 'plotDriveOnMap_shownHalfSpan')
    shownHalfSpan = getappdata(scene.MapAxes, 'plotDriveOnMap_shownHalfSpan');
    latitudeLimits = driveLatLon(row,1) + shownHalfSpan(1)*[-1 1];
    longitudeLimits = driveLatLon(row,2) + shownHalfSpan(2)*[-1 1];
else
    [latitudeLimits, longitudeLimits] = geolimits(scene.MapAxes);
    setappdata(scene.MapAxes, 'plotDriveOnMap_shownHalfSpan', [diff(latitudeLimits) diff(longitudeLimits)]/2);
end
fcn_INTERNAL_steadyTicks(scene.MapAxes.LatitudeAxis, latitudeLimits, 5, 'SN', scene.FlagTickLabels);
fcn_INTERNAL_steadyTicks(scene.MapAxes.LongitudeAxis, longitudeLimits, 2.5, 'WE', scene.FlagTickLabels);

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
end % Ends fcn_INTERNAL_drawFollowRow

%% fcn_INTERNAL_steadyTicks
function fcn_INTERNAL_steadyTicks(mapRuler, limits, aboutHowMany, hemispheres, flagLabels)
% Tick marks at a round spacing that depends only on the size of the
% window, every label with the same number of decimals ("77.8680" and
% "77.8682", never "77.868"), so labels slide with the map and the axis
% names beside them stay in place (VDClass bug B012). With flagLabels
% false (the compact layout), the marks and grid stay but the labels are
% blank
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
    if ~flagLabels
        tickLabels{ith_tick} = '';
    end
end
mapRuler.TickLabels = tickLabels;
end % Ends fcn_INTERNAL_steadyTicks
