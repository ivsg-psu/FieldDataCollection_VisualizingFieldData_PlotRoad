%% script_demo_plotRoad_driveOnMap
% Demo: a drive on a map. One 10 s drive (made up, so every value is
% known: a car speeding up through a curve, steering a little) is drawn
% with fcn_plotRoad_plotDriveOnMap in each of its views: the whole route
% colored by speed, the route with speed against distance under it, a
% camera that follows the car drawn to scale, and all three together. The
% last is replayed in time, and the navigator's speed buttons (0.25x to
% 4x) set how fast: at 1.0x the replay runs in real time.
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
% car with plotInfo.DrawAtTime(t) at each step. The figure opens larger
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

% TO-DO:
%
% 2026_12_19 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 4;        % how long each still panel shows while playing
replayStep = 0.25;         % the replay: seconds of the drive per step; shown for the same time at 1.0x (real time)
windowSize = [1100 900];   % the demo's window, pixels (smaller if the screen is)

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_plotRoad_plotDriveOnMap','file') || ~exist('fcn_plotRoad_demoPanels','file') || ~exist('fcn_GPS_enu2lla','file')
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
goalText = sprintf('%s: a drive on a map, replayed at the speed you choose', demoLabel);
if exist('demoStartPanel','var')
    startPanel = demoStartPanel;
    clear demoStartPanel
else
    startPanel = 1;
end

%% The work: the drive, and everything the panels show
% A made-up 10 s drive near the Reber Building at Penn State, in meters
% East (X) and North (Y) of a reference point: the car heads north-east,
% speeding up from about 12 to 78 mph through a gentle curve
times = (0:0.05:10)';                               % s
speeds = hypot(2, 3*times+5);                       % m/s
drive = struct('Time', times, 'X', 2*times, 'Y', 1.5*times.^2 + 5*times, ...
    'Yaw', atan2(3*times+5, 2), ...                 % rad, the way the nose points
    'Value', speeds/0.44704, ...                    % mph, the color
    'SteeringAngle', 0.1*sin(times), ...            % rad, the front wheels
    'Station', cumtrapz(times, speeds));            % m, distance along the route
referenceLLA = [40.793427 -77.864420];              % the point X = 0, Y = 0
% The car's sizes (m): center of gravity to front axle A and rear axle B,
% track width, tire radius (a 2013 Toyota Prius, roughly)
carSize = struct('A', 1.07, 'B', 1.63, 'TrackWidth', 1.53, 'TireRadius', 0.31);
% Curves behind the speed on the panel: a plan, and a limit
speedLimit = 50;                                    % mph
referenceCurves = struct('Name', {'speed plan', 'speed limit'}, ...
    'X', {[0 drive.Station(end)], []}, 'Y', {[10 70], speedLimit}, 'Style', {'-', '--'});

% The options each panel passes to plotDriveOnMap
commonOptions = {'VehicleSize', carSize, 'ValueLabel', "Speed (mph)", 'SteeringDrawGain', 4};
viewOptions = { ...
    {'View', "route"}; ...                                                              % panel 1
    {'View', "route", 'ShowPanel', true, 'ReferenceCurves', referenceCurves, 'DistanceMarkStep', 50}; ...   % panel 2
    {'View', "follow"}; ...                                                             % panel 3
    {'View', "all", 'ReferenceCurves', referenceCurves, 'DistanceMarkStep', 50}};       % panels 4 and 5

% The replay's steps: the drive's time at each, replayStep apart
replayTimes = (times(1):replayStep:times(end))';
numberOfReplaySteps = numel(replayTimes);
% A mark on the progress bar: the step where the car first passes the
% speed limit. A click near it lands there.
overLimitStep = find(interp1(times, drive.Value, replayTimes) > speedLimit, 1, 'first');
% The moment of the largest steering, for the follow view's still picture
[~, mostSteeringRow] = max(abs(drive.SteeringAngle));

% What the drawing function needs, in one structure
sceneData.Drive = drive;
sceneData.ReferenceLLA = referenceLLA;
sceneData.CommonOptions = commonOptions;
sceneData.ViewOptions = viewOptions;
sceneData.StillTimes = [times(end) times(end) times(mostSteeringRow)];   % panels 1, 2, 3
sceneData.ReplayTimes = replayTimes;
sceneData.SpeedLimit = speedLimit;

%% The panels: one per view
% Each panel's drawing function builds its view the first time it is
% shown, and the replay moves it at each step.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
    fcn_INTERNAL_makePanel({'Panel 1 (goal): draw one drive on a map, in each of fcn_plotRoad_plotDriveOnMap''s views, then replay it at a speed you choose.'; ...
    'View="route": the whole route on a street map, each position colored by the car''s speed; the orange circle is the car at the end.'}, ...
    1, secondsPerStep, drawStage(1), []); ...
    fcn_INTERNAL_makePanel({'Panel 2: ShowPanel=true adds speed against distance under the map, with ReferenceCurves (a speed plan and a 50 mph limit) behind it.'; ...
    'DistanceMarkStep=50: a mark every 50 m along the route on the map, matched by the panel''s ticks.'}, ...
    1, secondsPerStep, drawStage(2), []); ...
    fcn_INTERNAL_makePanel({'Panel 3: View="follow": a camera follows the car, drawn to scale from VehicleSize, over a satellite map.'; ...
    'SteeringDrawGain=4 draws the front wheels at 4 times their angle, so the small steering can be seen. Shown: the moment of the most steering.'}, ...
    1, secondsPerStep, drawStage(3), []); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 4: View="all", replayed: each step moves the car %.2f s on with plotInfo.DrawAtTime(t); the maps are made only once.', replayStep); ...
    'At 1.0x the replay runs in real time; the slower and faster buttons under Play change its speed (0.25x to 4x) while it plays. The blue tick marks where the car passes 50 mph.'}, ...
    numberOfReplaySteps, replayStep, drawStage(4), overLimitStep); ...
    fcn_INTERNAL_makePanel({'Panel 5 (summary): one call, fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View=...), draws a drive as a route, a camera on the car, or both with a speed panel.'; ...
    'Notice: Parent= and Position= put the drawing inside another window (here, the demo''s), and DrawAtTime replays it step by step.'; ...
    ['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
    1, secondsPerStep, drawStage(5), [])];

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
% Draws one panel's view at one step. The view is built once per visit to
% the panel, by plotDriveOnMap drawing into the demo's figure (Parent) in
% the space of the demo's axes (Position); its maps, panel and text boxes
% are tagged 'demoPanels_panelTile', so the navigator keeps the maps for
% all the panel's steps and deletes them when the panel changes. Each step
% then only moves the car (plotInfo.DrawAtTime): nothing is made or
% deleted and no figure() is called, as the navigator needs (card #2).
% Stages: 1 route, 2 route with the speed panel, 3 follow, 4 all three
% replayed, 5 all three at the end (the summary).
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
    speedNow = interp1(sceneData.Drive.Time, sceneData.Drive.Value, timeShown);
    stepLines = {sprintf('t = %.2f s of %.0f s: %.0f mph%s', timeShown, sceneData.Drive.Time(end), speedNow, ...
        repmat(' (over the limit)', 1, speedNow > sceneData.SpeedLimit))};
end
end % Ends fcn_INTERNAL_drawScene
