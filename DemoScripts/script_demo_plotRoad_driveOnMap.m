%% script_demo_plotRoad_driveOnMap
% Demo: a drive on a map. A simulated drive on Penn State's campus roads,
% from the Reber Building (where the team's engineers work) to the Berkey
% Creamery (ice cream), saved in Data/DriveOnMap_ReberToCreamery.mat, is
% drawn with fcn_plotRoad_plotDriveOnMap in each of its views: the whole
% route colored by speed, the route with speed against distance under it,
% a camera that follows the car drawn to scale, and all three together.
% The last is replayed in time, and the navigator's speed buttons (0.25x
% to 4x) set how fast: at 1.0x the replay runs in real time. Between one
% replay step and the next, the navigator draws frames by the clock
% (the panel's FrameFcn), so the car moves smoothly at every speed. The
% drive is VDClass's 7-degree-of-freedom model driving as fast as its
% tires allow (91 mph at the top), a simulation only: the posted limit is
% 15 mph, and the speed panel shows it.
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_driveOnMap
% To open it at a chosen panel (as its explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 4; script_demo_plotRoad_driveOnMap
% The street and satellite maps come from the internet; without a
% connection the maps are blank, but the drive still plots.
%
% It shows its work as panels in one figure, played by
% fcn_plotRoad_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. Each panel draws into the navigator's own figure, in the space
% between the text and the buttons, through plotDriveOnMap's Parent= and
% Position= options; the replay builds its maps once and then moves the
% car with plotInfo.DrawAtTime(t) at each step and each frame between
% steps. The figure opens larger
% than the other demos' (Sean's Q080 C), so the three views have room. It
% prints nothing to the Command Window. It ends when the reader presses
% Close (or q, or Escape) or closes the figure. Each panel is explained in
% Documents/Documentation_PlotRoad_DemoExplanation_driveOnMap.md.
%
% This script was written on 2026_12_19 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.0 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_19 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W031, menu demo 8; Sean, 2026-12-18 23:40: "because the
%   % speed parameter is exposed, it would be possible for a user to
%   % select this in, for example, a replay speed setting on one of the
%   % demo menus"). The drive is the made-up one of plotDriveOnMap's test
%   % (Q077 A); the replay shows all three views (Q078 A); plotDriveOnMap
%   % draws into the navigator's figure (Q079 A) in a larger window with
%   % its compact layout (Q080 C)
% - After Sean's on-screen test T008 (2026-12-19 22:54): the drive is now
%   % VDClass's simulated drive on campus roads, Reber Building to the
%   % Berkey Creamery, saved in Data/ (Sean: the made-up drive went
%   % "through" buildings; Q081 B, Q083 B, Q084 A); the replay draws
%   % frames by the clock between its steps (the navigator's FrameFcn), so
%   % it is smooth at every speed (Sean: 0.25x was "a 2 out of 10"; Q082 A)
%
% 2026_12_20 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The replay shows the end first, so plotDriveOnMap loads the camera's
%   % map tiles along the route while panel 4's first step is drawn (with
%   % a waitbar), not in the middle of the replay (W034, Sean's Q089 B)

% TO-DO:
%
% 2026_12_19 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 4;        % how long each still panel shows while playing
replayStep = 1;            % the replay: seconds of the drive per step; shown for the same time at 1.0x (real time).
                           % Long steps, because a step's full drawing (about 0.18 s, measured hidden) costs more
                           % than a frame between steps (about 0.12 s): at 4x a 1 s step still leaves room for frames

resampleStep = 0.02;       % s: the drive resampled this finely, so each frame between steps shows a new moment
windowSize = [1100 900];   % the demo's window, pixels (smaller if the screen is)
driveFile = fullfile('Data', 'DriveOnMap_ReberToCreamery.mat');   % from the repo root

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_plotRoad_plotDriveOnMap','file') || ~exist('fcn_plotRoad_demoPanels','file') || ~exist('fcn_GPS_enu2lla','file')
    error('Run script_demo_plotRoad first, from the repo root: it puts this repo''s folders and libraries on the path.');
end
if ~isfile(driveFile)
    error('The saved drive %s was not found: run this demo from the repo root.', driveFile);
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
goalText = sprintf('%s: a drive on a map, replayed at the speed you choose', demoLabel);
if exist('demoStartPanel','var')
    startPanel = demoStartPanel;
    clear demoStartPanel
else
    startPanel = 1;
end

%% The work: the drive, and everything the panels show
% The saved drive (Data/README_DATA.md says where it came from): a
% simulated 2013 Toyota Prius on campus roads from the Reber Building to
% the Berkey Creamery, every 0.05 s, in meters East (X) and North (Y) of
% referenceLLA. VDClass's dt7dof model drove it as fast as the tires allow
% (a simulation only; the posted limit is 15 mph). It holds drive,
% referenceLLA, routeLatLon (the road route from OpenStreetMap), places,
% speedLimitMph and speedPlanMph ([station mph] rows), vehicleParameters
% and source.
saved = load(driveFile);
referenceLLA = saved.referenceLLA;
% Resampled finely, so that each frame drawn between the replay's steps
% (frames by the clock) shows a new moment, even at 0.25x: a frame then
% moves the drive on only about 0.03 s, less than the saved 0.05 s. The
% yaw is unwrapped first, so no turn is averaged across -pi and pi.
times = (saved.drive.Time(1):resampleStep:saved.drive.Time(end))';
drive.Time = times;
drive.X = interp1(saved.drive.Time, saved.drive.X, times);
drive.Y = interp1(saved.drive.Time, saved.drive.Y, times);
drive.Yaw = interp1(saved.drive.Time, unwrap(saved.drive.Yaw), times);
drive.Value = interp1(saved.drive.Time, saved.drive.Value, times);                 % mph, the color
drive.SteeringAngle = interp1(saved.drive.Time, saved.drive.SteeringAngle, times); % rad, the front wheels
drive.Station = interp1(saved.drive.Time, saved.drive.Station, times);             % m along the route
% The car's sizes (m), from the saved vehicle's parameters: center of
% gravity to front axle A and rear axle B, track width, tire radius (from
% its P195/65R15 tires: half of 15 inches plus 65% of 195 mm)
vehicle = saved.vehicleParameters;
carSize = struct('A', vehicle.DistancesWheelbase - vehicle.DistancesCGFromRearAxle, ...
    'B', vehicle.DistancesCGFromRearAxle, 'TrackWidth', vehicle.DistancesFrontTrack, ...
    'TireRadius', (15*0.0254/2 + 0.65*0.195), ...
    'FrontOverhang', vehicle.DistancesFrontOverhang, 'RearOverhang', vehicle.DistancesRearOverhang, ...
    'BodyWidth', vehicle.DistancesWidth);
% Curves behind the speed on the panel: the model's plan, and the posted limit
speedLimit = max(saved.speedLimitMph(:,2));         % mph (15 everywhere on this route)
referenceCurves = struct('Name', {'planned (fastest the tires allow)', 'posted limit'}, ...
    'X', {saved.speedPlanMph(:,1), saved.speedLimitMph(:,1)}, ...
    'Y', {saved.speedPlanMph(:,2), saved.speedLimitMph(:,2)}, 'Style', {'-', '--'});
creditText = ['Map data ' char(169) ' OpenStreetMap contributors (ODbL)'];

% The options each panel passes to plotDriveOnMap
commonOptions = {'VehicleSize', carSize, 'ValueLabel', "Speed (mph)", 'SteeringDrawGain', 4, ...
    'RouteLatLon', saved.routeLatLon, 'Places', saved.places, 'CreditText', creditText};
viewOptions = { ...
    {'View', "route"}; ...                                                              % panel 1
    {'View', "route", 'ShowPanel', true, 'ReferenceCurves', referenceCurves, 'DistanceMarkStep', 200}; ...  % panel 2
    {'View', "follow"}; ...                                                             % panel 3
    {'View', "all", 'ReferenceCurves', referenceCurves, 'DistanceMarkStep', 200}};      % panels 4 and 5

% The replay's steps: the drive's time at each, replayStep apart
replayTimes = (times(1):replayStep:times(end))';
numberOfReplaySteps = numel(replayTimes);
% Marks on the progress bar (a click near one lands there): the moment of
% the most steering, and the top speed
[~, mostSteeringRow] = max(abs(drive.SteeringAngle));
[topSpeed, topSpeedRow] = max(drive.Value);
[~, steeringStep] = min(abs(replayTimes - times(mostSteeringRow)));
[~, topSpeedStep] = min(abs(replayTimes - times(topSpeedRow)));
replayMarks = unique([steeringStep topSpeedStep]);

% What the drawing function needs, in one structure
sceneData.Drive = drive;
sceneData.ReferenceLLA = referenceLLA;
sceneData.CommonOptions = commonOptions;
sceneData.ViewOptions = viewOptions;
sceneData.StillTimes = [times(end) times(end) times(mostSteeringRow)];   % panels 1, 2, 3
sceneData.ReplayTimes = replayTimes;
sceneData.ReplayStep = replayStep;
sceneData.SpeedLimit = speedLimit;

%% The panels: one per view
% Each panel's drawing function builds its view the first time it is
% shown, and the replay moves it at each step; between the replay's
% steps, its frame function moves the car to the moment the clock has
% reached (frames by the clock).
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
drawReplayFrame = @(demoAxes, stepIndex, fraction) fcn_INTERNAL_drawFrame(demoAxes, sceneData, stepIndex, fraction);
panels = [ ...
    fcn_INTERNAL_makePanel({'Panel 1 (goal): draw one drive on a map, in each of fcn_plotRoad_plotDriveOnMap''s views, then replay it at a speed you choose.'; ...
    sprintf('View="route": a simulated drive on campus roads from the Reber Building to the Berkey Creamery (%.0f s), each position colored by speed. Places= names them; RouteLatLon= draws the road route.', times(end))}, ...
    1, secondsPerStep, drawStage(1), [], []); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 2: ShowPanel=true adds speed against distance under the map. ReferenceCurves= draws the model''s plan (the fastest its tires allow) and the posted %.0f mph limit behind it.', speedLimit); ...
    sprintf('A simulation only: the model reaches %.0f mph. DistanceMarkStep=200 puts a mark every 200 m along the route, matched by the panel''s ticks.', topSpeed)}, ...
    1, secondsPerStep, drawStage(2), [], []); ...
    fcn_INTERNAL_makePanel({'Panel 3: View="follow": a camera follows the car, drawn to scale from VehicleSize (the Prius''s own sizes), over a satellite map.'; ...
    'SteeringDrawGain=4 draws the front wheels at 4 times their angle, so the small steering can be seen. Shown: the moment of the most steering.'}, ...
    1, secondsPerStep, drawStage(3), [], []); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 4: View="all", replayed. Each step is %.1f s of the drive; between steps the navigator keeps drawing the moment its clock has reached (the panel''s FrameFcn), with plotInfo.DrawAtTime(t). The maps are made only once, and the camera''s map tiles are loaded along the route first (a waitbar shows it, about 5 to 10 s).', replayStep); ...
    'At 1.0x the replay runs in real time; the slower and faster buttons under Play change its speed (0.25x to 4x) while it plays. The blue ticks mark the most steering and the top speed.'}, ...
    numberOfReplaySteps, replayStep, drawStage(4), replayMarks, drawReplayFrame); ...
    fcn_INTERNAL_makePanel({'Panel 5 (summary): one call, fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View=...), draws a drive as a route, a camera on the car, or both with a speed panel.'; ...
    'Notice: Parent= and Position= put the drawing inside another window (here, the demo''s), and DrawAtTime, called from the navigator''s FrameFcn, replays it smoothly at any speed.'; ...
    ['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
    1, secondsPerStep, drawStage(5), [], [])];

%% The window: larger than the other demos', so the three views have room
% fcn_plotRoad_demoPanels reuses an open figure with this demo's Tag, so
% the window is made here first, at windowSize (or the screen's size, if
% smaller), and keeps its size if the reader changes it
figureTag = 'script_demo_plotRoad_driveOnMap';
if isempty(findobj(groot, 'Type', 'figure', 'Tag', figureTag))
    screenSize = get(groot, 'ScreenSize');
    figureSize = min(windowSize, screenSize(3:4) - [40 100]);
    figure('Tag', figureTag, 'Position', [max(screenSize(1:2) + (screenSize(3:4) - figureSize)/2, 1) figureSize]);
end

%% Play the panels
fcn_plotRoad_demoPanels(panels, Goal=goalText, FigureTag=figureTag, StartPanel=startPanel);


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
function panel = fcn_INTERNAL_makePanel(lines, numSteps, secondsPerStep, drawFunction, markSteps, frameFunction)
% One panel, with the fields fcn_plotRoad_demoPanels reads. markSteps
% lists the steps worth jumping to ([] for none); frameFunction draws the
% frames between steps while playing ([] for none: each step is one still
% picture).
panel.Lines = lines;
panel.Nsteps = numSteps;
panel.Seconds = secondsPerStep;
panel.DrawFcn = drawFunction;
panel.Marks = markSteps;
panel.FrameFcn = frameFunction;
end % Ends fcn_INTERNAL_makePanel

%% fcn_INTERNAL_drawScene
function stepLines = fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex)
% Draws one panel's view at one step. The view is built once per visit to
% the panel, by plotDriveOnMap drawing into the demo's figure (Parent) in
% the space of the demo's axes (Position); its maps, panel and text boxes
% are tagged 'demoPanels_panelTile', so the navigator keeps the maps for
% all the panel's steps and deletes them when the panel changes. Each step
% then only moves the car (plotInfo.DrawAtTime): nothing is made or
% deleted and no figure() is called, as the navigator needs (card #2).
% Stages: 1 route, 2 route with the speed panel, 3 follow, 4 all three
% replayed (frames between its steps: fcn_INTERNAL_drawFrame), 5 all
% three at the end (the summary).
demoFigure = ancestor(demoAxes, 'figure');
set(demoAxes, 'Visible', 'off');
tileTag = 'demoPanels_panelTile';
viewIndex = min(stage, 4);
built = [];
if isappdata(demoFigure, 'driveOnMapScene')
    built = getappdata(demoFigure, 'driveOnMapScene');
end
tilesKept = ~isempty(findall(demoFigure, 'Type', 'geoaxes', 'Tag', tileTag));
if isempty(built) || built.Stage~=stage || ~tilesKept
    % Build: first remove what an earlier panel left (the navigator
    % deletes tagged axes, but text boxes are this demo's to remove)
    delete(findall(demoFigure, 'Tag', tileTag));
    % The space: the demo's axes, stretched down to just above the
    % navigator's button strip (the band under the axes, kept for a
    % legend, is not needed: plotDriveOnMap places its own)
    figurePixels = getpixelposition(demoFigure);
    axesPixels = getpixelposition(demoAxes);
    spaceBottom = axesPixels(2);
    buttonStrip = findobj(demoFigure, 'Tag', 'demoPanels_strip');
    if isscalar(buttonStrip)
        stripPixels = getpixelposition(buttonStrip);
        spaceBottom = min(spaceBottom, stripPixels(2) + stripPixels(4) + 8);
    end
    spaceTop = axesPixels(2) + axesPixels(4);
    drawSpace = [axesPixels(1)/figurePixels(3), spaceBottom/figurePixels(4), ...
        axesPixels(3)/figurePixels(3), (spaceTop - spaceBottom)/figurePixels(4)];
    drawSpace = max(min(drawSpace, 1), 0);   % kept inside the figure
    plotInfo = fcn_plotRoad_plotDriveOnMap(sceneData.Drive, sceneData.ReferenceLLA, ...
        sceneData.ViewOptions{viewIndex}{:}, sceneData.CommonOptions{:}, ...
        'Parent', demoFigure, 'Position', drawSpace, 'AxesTag', tileTag);
    built = struct('Stage', stage, 'DrawAtTime', plotInfo.DrawAtTime);
    setappdata(demoFigure, 'driveOnMapScene', built);
    if stage==4
        % The replay: show the end first, so that the move to the step's
        % time below is DrawAtTime's second, different time, which loads
        % the camera's map tiles along the whole drive now (a waitbar says
        % about how long), while the step is drawn, rather than in the
        % middle of the first frames (Sean's Q089 B)
        built.DrawAtTime(sceneData.Drive.Time(end));
    end
end

% The moment shown: the replay's step, or the panel's still moment
if stage==4
    timeShown = sceneData.ReplayTimes(stepIndex);
elseif stage==5
    timeShown = sceneData.Drive.Time(end);
else
    timeShown = sceneData.StillTimes(stage);
end
built.DrawAtTime(timeShown);

% The step's narration line: the replay's time and speed
stepLines = {};
if stage==4
    stepLines = fcn_INTERNAL_replayLine(sceneData, timeShown);
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_drawFrame
function frameLines = fcn_INTERNAL_drawFrame(demoAxes, sceneData, stepIndex, fraction)
% One frame between the replay's steps (frames by the clock, called by the
% navigator while it plays): moves the car to the moment the clock has
% reached, fraction of the way from this step's time to the next, with the
% DrawAtTime the step's drawing stored. Nothing is made or deleted. If the
% scene is gone (the panel changed), it draws nothing.
frameLines = {};
demoFigure = ancestor(demoAxes, 'figure');
if ~isappdata(demoFigure, 'driveOnMapScene')
    return
end
built = getappdata(demoFigure, 'driveOnMapScene');
if built.Stage~=4
    return
end
timeShown = min(sceneData.ReplayTimes(stepIndex) + fraction*sceneData.ReplayStep, sceneData.Drive.Time(end));
built.DrawAtTime(timeShown);
frameLines = fcn_INTERNAL_replayLine(sceneData, timeShown);
end % Ends fcn_INTERNAL_drawFrame

%% fcn_INTERNAL_replayLine
function lines = fcn_INTERNAL_replayLine(sceneData, timeShown)
% The replay's narration line: the time, and the speed against the limit
speedNow = interp1(sceneData.Drive.Time, sceneData.Drive.Value, timeShown);
lines = {sprintf('t = %.1f s of %.0f s: %.0f mph (posted limit %.0f mph)', timeShown, sceneData.Drive.Time(end), speedNow, sceneData.SpeedLimit)};
end % Ends fcn_INTERNAL_replayLine
