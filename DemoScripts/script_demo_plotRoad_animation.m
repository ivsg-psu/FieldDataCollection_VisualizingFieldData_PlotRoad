%% script_demo_plotRoad_animation
% Demo: animating road data. A vehicle's path, recorded at the PSU Test
% Track, is replayed four ways: a growing trail (fcn_plotRoad_animatePlot),
% a car outline that follows the path (fcn_plotRoad_calcRectangleXYZ), a
% comet with a fading tail (fcn_plotRoad_animateHandlesDataSlide), and
% rings spreading from a roadside radio (fcn_plotRoad_animateHandlesOnOff).
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_animation
% To open it at a chosen panel (as its explanation file may ask), set
% demoStartPanel first:
%       demoStartPanel = 4; script_demo_plotRoad_animation
%
% It shows its work as panels in one figure, played by
% fcn_plotRoad_demoPanels: the text at the top narrates each panel, and
% the buttons along the bottom go back and forward, pause, and change
% speed. Each animation is one panel with one step per frame; the frames
% worth jumping to (the two ends of the track) are blue ticks on the
% progress bar. It prints nothing to the Command Window. It ends when the
% reader presses Close (or q, or Escape) or closes the figure. Each panel
% is explained in
% Documents/Documentation_PlotRoad_DemoExplanation_animation.md.
%
% Outside a demo, the plotRoad animate functions are called once per time
% step in the student's own loop, and each call moves or switches plot
% handles that already exist. Here the navigator owns time instead: each
% frame is drawn from scratch, so each frame makes its handles and then
% makes ONE call to the plotRoad function, for that frame's time step.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v2.0 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD6), from the animateHandlesOnOff,
%   % animateHandlesDataSlide, animatePlot and calcRectangleXYZ sections
%   % of script_demo_plotRoad
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Demo script v2.0 (template v1.6; PlotRoad W023, D018): the demo is a
%   % list of panels played by fcn_plotRoad_demoPanels. Results are
%   % computed first; each animation is one panel with one step per frame
%   % (template rule 10), drawn from scratch, with the two ends of the
%   % track as marks on the progress bar. A setup panel shows the start
%   % and the roadside radio; a still summary panel names each call. The
%   % helper functions openDemoFigure, setTitle, narrate, wrap and
%   % waitForUser are gone.
% - Each panel's narration starts with its panel number as the
%   % navigator counts it ("Panel 1 (goal):", "Panel 4:", "Panel 7
%   % (summary):"), in place of Goal / Setup / Step k / Summary, which
%   % did not match "Panel n of N" (Sean, T005; bug B004, D022)

% TO-DO:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


%% Settings for this demo
secondsPerStep = 3;         % how long each still panel shows while playing
% A frame takes about 40 to 60 ms to draw and the navigator about 35 ms
% more (measured 2026-12-17, hidden), so a frame cannot show for less
% than about 0.1 s; the path moves 15 points a frame to keep each
% animation near 7 s.
secondsPerFrame = 0.1;      % how long each frame of the trail, car and comet shows
secondsPerRingFrame = 0.15; % how long each frame of the rings shows
pointsPerFrame = 15;        % the path advances this many points each frame
carLengthWidth = [4.8 1.9]; % the car outline, in meters
followHalfHeight = 35;      % half the height of the view that follows the car, in meters
cometLength = 8;            % points in the comet (its head and fading tail)
numberOfRings = 24;         % rings drawn around the roadside radio
ringSpacingOn = 8;          % every 8th ring is on at once
ringRadius = 150;           % radius of the outer ring, in meters

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_plotRoad_animatePlot','file') || ~exist('fcn_plotRoad_demoPanels','file') || ~exist('GPS','class')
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
goalText = sprintf('%s: replay recorded road data in time order, one plotRoad call per frame', demoLabel);
if exist('demoStartPanel','var')
    startPanel = demoStartPanel;
    clear demoStartPanel
else
    startPanel = 1;
end

%% The work: every result the panels show, computed first
% The data: a vehicle's path at the Test Track, in meters East and North
% of the base station
dataFile = fullfile(pwd,'Data','SampleCV2XData.mat');
if ~exist(dataFile,'file')
    error('Run this demo from the PlotRoad repo root: the file %s was not found.', dataFile);
end
loadedData = load(dataFile,'XYdata');
recordedXY = loadedData.XYdata(:,1:2);
% Two clean-ups (Q021 A): rows of NaN (gaps in the recording) are dropped,
% so the path joins straight across each gap; then points repeated
% exactly are dropped, since a repeated point has no heading to the next
pathXY = recordedXY(all(~isnan(recordedXY),2), :);
pathXY = pathXY([true; any(diff(pathXY,1,1) ~= 0, 2)], :);
numPoints = size(pathXY,1);
distanceAlong = [0; cumsum(sqrt(sum(diff(pathXY,1,1).^2,2)))];
pathLength = distanceAlong(end);
% The heading at each point, for the car outline (radians from East)
pathHeadings = atan2(diff(pathXY(:,2)), diff(pathXY(:,1)));
pathHeadings = [pathHeadings; pathHeadings(end)];

% The frames: the point the vehicle has reached in each frame, every
% pointsPerFrame points, and the last point too
frameIndices = unique([1:pointsPerFrame:numPoints, numPoints]);
numFrames = numel(frameIndices);

% The marks: the frames where the vehicle is at the west and the east end
% of the track (its smallest and largest East value), the two curves.
% A click on the progress bar near one lands there.
[~, westPoint] = min(pathXY(:,1));
[~, eastPoint] = max(pathXY(:,1));
[~, westFrame] = min(abs(frameIndices - westPoint));
[~, eastFrame] = min(abs(frameIndices - eastPoint));
curveFrames = sort([westFrame eastFrame]);
curveNames = {'the west end of the track', 'the east end of the track'};
if westFrame > eastFrame
    curveNames = fliplr(curveNames);
end

% The roadside radio: placed at the Large Impact Pendulum, for
% illustration, converted to meters East and North with the GPS class
[baseLatitude, baseLongitude, baseAltitude] = fcn_INTERNAL_baseStation();
gpsObject = GPS(baseLatitude, baseLongitude, baseAltitude);
radioENU = gpsObject.WGSLLA2ENU(40.864488410607457, -77.830725795805066, baseAltitude);
radioXY = radioENU(1,1:2);

% The rings around the radio: one row of X and one of Y per ring, from
% the smallest ring to the largest
ringAngles = linspace(0, 2*pi, 91);
ringRadii = linspace(ringRadius/numberOfRings, ringRadius, numberOfRings)';
ringX = radioXY(1) + ringRadii*cos(ringAngles);
ringY = radioXY(2) + ringRadii*sin(ringAngles);
numRingFrames = 3*ringSpacingOn; % three times out from the radio

% The full view: the path and the rings, 10% larger. The view that follows
% the car has the same shape (width over height), so the plot box keeps
% one size in every panel.
allXY = [pathXY; radioXY + ringRadius*[-1 -1; 1 1]];
dataRange = [min(allXY,[],1); max(allXY,[],1)];
dataMargin = 0.1*diff(dataRange,1,1);
fullXLimits = dataRange(:,1)' + [-1 1]*dataMargin(1);
fullYLimits = dataRange(:,2)' + [-1 1]*dataMargin(2);
viewShape = diff(fullXLimits)/diff(fullYLimits);

% What the drawing function needs, in one structure
sceneData.PathXY = pathXY;
sceneData.NumPoints = numPoints;
sceneData.DistanceAlong = distanceAlong;
sceneData.PathHeadings = pathHeadings;
sceneData.FrameIndices = frameIndices;
sceneData.CurveFrames = curveFrames;
sceneData.CurveNames = curveNames;
sceneData.CarLengthWidth = carLengthWidth;
sceneData.FollowHalfSize = followHalfHeight*[viewShape 1];
sceneData.CometLength = cometLength;
sceneData.RadioXY = radioXY;
sceneData.RingX = ringX;
sceneData.RingY = ringY;
sceneData.RingSpacingOn = ringSpacingOn;
sceneData.NumRingFrames = numRingFrames;
sceneData.XLimits = fullXLimits;
sceneData.YLimits = fullYLimits;

%% The panels: one per step of the story
% Each panel's drawing function draws the scene at its stage, and an
% animation's at its frame (stepIndex), from scratch, so any frame can be
% shown again. The animations have no legend (template rule 10): the
% setup panel's legend names the path, the start and the radio.
drawStage = @(stage) @(demoAxes, stepIndex) fcn_INTERNAL_drawScene(demoAxes, sceneData, stage, stepIndex);
panels = [ ...
    fcn_INTERNAL_makePanel({'Panel 1 (goal): replay a recorded drive in time order, so it can be watched, not only seen as a line.'; ...
    'Each animation is a loop of plotRoad calls, one call per time step.'}, ...
    1, secondsPerStep, drawStage(1), []); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 2 (setup): one lap of a vehicle''s path at the Test Track, %.0f points over %.0f m, in meters East and North of the base station.', numPoints, pathLength); ...
    sprintf('Each frame moves %.0f points along it (%.0f frames). The roadside radio (star) is placed at the Large Impact Pendulum, for illustration.', pointsPerFrame, numFrames)}, ...
    1, secondsPerStep, drawStage(2), []); ...
    fcn_INTERNAL_makePanel({'Panel 3: fcn_plotRoad_animatePlot(''plotXY'', k, h, data, format, [], figNum) shows the first k points:'; ...
    'called for k = 1, 2, 3, ..., the trail grows as the vehicle drove. Blue ticks on the progress bar: the two ends of the track.'}, ...
    numFrames, secondsPerFrame, drawStage(3), curveFrames); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 4: fcn_plotRoad_calcRectangleXYZ(center, [%.1f %.1f], heading, [], -1) gives a car''s corners at point k;', carLengthWidth); ...
    'the outline turns with the heading, and the view follows the car.'}, ...
    numFrames, secondsPerFrame, drawStage(4), curveFrames); ...
    fcn_INTERNAL_makePanel({'Panel 5: fcn_plotRoad_animateHandlesDataSlide(k, handles, X, Y, color, figNum) slides the data'; ...
    sprintf('through %.0f styled handles: a comet with a fading tail, leaving light blue dots behind.', cometLength)}, ...
    numFrames, secondsPerFrame, drawStage(5), curveFrames); ...
    fcn_INTERNAL_makePanel({sprintf('Panel 6: fcn_plotRoad_animateHandlesOnOff(k, rings, X, Y, %.0f, figNum) shows every %.0fth of %.0f rings, one ring further out each call:', ringSpacingOn, ringSpacingOn, numberOfRings); ...
    'a signal seems to spread from the roadside radio.'}, ...
    numRingFrames, secondsPerRingFrame, drawStage(6), []); ...
    fcn_INTERNAL_makePanel({'Panel 7 (summary): animatePlot grows a trail; calcRectangleXYZ gives a car''s outline; animateHandlesDataSlide and animateHandlesOnOff move styled handles.'; ...
    'Notice: each call draws one time step, so the student''s loop sets the pace (here the demo''s buttons do).'; ...
    ['Press the ' char(215) ' button (or q) to end the demo; the arrow keys step back and forward through it.']}, ...
    1, secondsPerStep, drawStage(7), [])];

%% Play the panels
fcn_plotRoad_demoPanels(panels, Goal=goalText, FigureTag='script_demo_plotRoad_animation', StartPanel=startPanel);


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
% Draws one panel into cleared axes: 1 the goal (the path in grey), 2 the
% setup (the start and the radio), 3 the trail at frame stepIndex
% (animatePlot), 4 the car outline at that frame (calcRectangleXYZ), 5 the
% comet at that frame (animateHandlesDataSlide), 6 the rings at that frame
% (animateHandlesOnOff), 7 the summary.
stepLines = {};
demoFigure = ancestor(demoAxes, 'figure');
% The plotRoad functions take a figure number and draw into that figure's
% current axes, so the demo's figure and axes are made current first
set(groot, 'CurrentFigure', demoFigure);
set(demoFigure, 'CurrentAxes', demoAxes);
figNum = demoFigure.Number;
pathXY = sceneData.PathXY;
xLimits = sceneData.XLimits;
yLimits = sceneData.YLimits;
legendHandles = [];

% The whole path in light grey, under everything else, in every panel
h_path = plot(demoAxes, pathXY(:,1), pathXY(:,2), '-', 'Color', [0.85 0.85 0.85], 'LineWidth', 3, ...
    'DisplayName', 'The recorded path');

% In the animations, the point the vehicle has reached at this frame
if any(stage == [3 4 5])
    pointIndex = sceneData.FrameIndices(stepIndex);
    stepLines = {sprintf('Frame %d of %d: point k = %d of %d, %.0f m of %.0f m driven.', stepIndex, numel(sceneData.FrameIndices), ...
        pointIndex, sceneData.NumPoints, sceneData.DistanceAlong(pointIndex), sceneData.DistanceAlong(end))};
    isCurve = (stepIndex == sceneData.CurveFrames);
    if any(isCurve)
        stepLines{end+1} = sprintf('Here the vehicle is at %s (a blue tick on the progress bar).', sceneData.CurveNames{isCurve});
    end
end

switch stage
    case 1
        % The goal: only the path
        legendHandles = [];

    case 2
        % The setup: where the drive starts, and the radio
        h_start = plot(demoAxes, pathXY(1,1), pathXY(1,2), 'o', 'MarkerSize', 10, 'LineWidth', 2, ...
            'MarkerFaceColor', [0 0.7 0], 'MarkerEdgeColor', 'k', 'DisplayName', 'Where the drive starts');
        h_radio = fcn_INTERNAL_drawRadio(demoAxes, sceneData.RadioXY);
        legendHandles = [h_path h_start h_radio];

    case 3
        % The trail. Outside a demo, animatePlot is called once with k = 0
        % (it draws the plot and returns its handle), then once per time
        % step with k = 1, 2, 3, ... Drawn from scratch here: the k = 0
        % call, then the one call for this frame's k. The data need three
        % columns (the third, an intensity, is used only by 'plotXYI'),
        % so a column of zeros is added.
        trailFormat = struct('Color', [0 0 0], 'LineWidth', 2);
        trailData = [pathXY zeros(size(pathXY,1),1)];
        h_trail = fcn_plotRoad_animatePlot('plotXY', 0, [], trailData, trailFormat, [], figNum);
        fcn_plotRoad_animatePlot('plotXY', pointIndex, h_trail, trailData, trailFormat, [], figNum);
        % The vehicle itself, a red dot at the head of the trail
        plot(demoAxes, pathXY(pointIndex,1), pathXY(pointIndex,2), 'o', 'MarkerSize', 7, ...
            'MarkerFaceColor', [0.85 0.1 0.1], 'MarkerEdgeColor', 'k');

    case 4
        % The car outline at this point and heading (figNum = -1: corners
        % only, no plot of its own), filled red; the view follows the car
        carCorners = fcn_plotRoad_calcRectangleXYZ(pathXY(pointIndex,:), sceneData.CarLengthWidth, ...
            sceneData.PathHeadings(pointIndex), [], -1);
        fill(demoAxes, carCorners(:,1), carCorners(:,2), [0.85 0.1 0.1], 'EdgeColor', 'k', 'LineWidth', 1.5);
        carCenter = pathXY(pointIndex,:);
        xLimits = carCenter(1) + [-1 1]*sceneData.FollowHalfSize(1);
        yLimits = carCenter(2) + [-1 1]*sceneData.FollowHalfSize(2);
        stepLines{end+1} = sprintf('Heading %.0f degrees from East; the view is %.0f m by %.0f m.', ...
            sceneData.PathHeadings(pointIndex)*180/pi, 2*sceneData.FollowHalfSize);

    case 5
        % The comet at this frame: the frame number is its time step
        fcn_INTERNAL_drawComet(demoAxes, sceneData, stepIndex, figNum);

    case 6
        % The rings at this frame
        fcn_INTERNAL_drawRings(demoAxes, sceneData, stepIndex, figNum);
        fcn_INTERNAL_drawRadio(demoAxes, sceneData.RadioXY);
        ringsOn = find(mod((1:size(sceneData.RingX,1))', sceneData.RingSpacingOn) == mod(stepIndex, sceneData.RingSpacingOn));
        stepLines = {sprintf('Frame %d of %d: rings %s of %d are on.', stepIndex, sceneData.NumRingFrames, ...
            strjoin(arrayfun(@num2str, ringsOn', 'UniformOutput', false), ', '), size(sceneData.RingX,1))};

    case 7
        % The summary: the comet and the rings at their last frames, the
        % radio, and the path (which is also the trail at its end)
        set(h_path, 'Color', [0.4 0.4 0.4], 'LineWidth', 2, 'DisplayName', 'The trail at its end (animatePlot)');
        [h_cometHead, h_dots] = fcn_INTERNAL_drawComet(demoAxes, sceneData, numel(sceneData.FrameIndices), figNum);
        h_rings = fcn_INTERNAL_drawRings(demoAxes, sceneData, sceneData.NumRingFrames, figNum);
        h_radio = fcn_INTERNAL_drawRadio(demoAxes, sceneData.RadioXY);
        ringsShown = h_rings(~isnan(arrayfun(@(h) h.XData(1), h_rings)));
        set(ringsShown(1), 'DisplayName', 'Rings (animateHandlesOnOff)');
        legendHandles = [h_path h_cometHead h_dots ringsShown(1) h_radio];
end

% The same view and labels in every frame (the plotRoad functions set
% their own title, labels and axis limits each time they plot)
title(demoAxes, '');
grid(demoAxes, 'on');
axis(demoAxes, 'equal');
xlim(demoAxes, xLimits);
ylim(demoAxes, yLimits);
xlabel(demoAxes, 'East of the base station [m]');
ylabel(demoAxes, 'North of the base station [m]');
if ~isempty(legendHandles)
    legend(demoAxes, legendHandles); % fcn_plotRoad_demoPanels places it under the plot, centered
end
end % Ends fcn_INTERNAL_drawScene

%% fcn_INTERNAL_drawComet
function [h_cometHead, h_dots] = fcn_INTERNAL_drawComet(demoAxes, sceneData, frameIndex, figNum)
% The comet at one frame. Outside a demo, the handles are made once and
% animateHandlesDataSlide is called once per time step; each call also
% leaves one light blue dot, at the point that just left the tail. Drawn
% from scratch here: the handles (empty), the dots left by the earlier
% calls, then the one call for this frame.
cometLength = sceneData.CometLength;
dotColor = [0.6 0.8 1];
cometData = sceneData.PathXY(sceneData.FrameIndices,:);

% The dots left behind by the calls before this one (each call k leaves
% the point k - cometLength - 1 ... the call itself adds k - cometLength)
earlierDots = 1:(frameIndex - cometLength - 1);
h_dots = plot(demoAxes, cometData(earlierDots,1), cometData(earlierDots,2), '.', 'Color', dotColor, ...
    'MarkerSize', 10, 'DisplayName', 'Dots left behind by the comet');

% The comet's handles, with no data yet: from small and pale (the tail)
% to large and dark (the head), made in one plot call
cometColors = [linspace(0.8,0,cometLength)' linspace(0.8,0,cometLength)' ones(cometLength,1)];
h_comet = plot(demoAxes, NaN(2,cometLength), NaN(2,cometLength), '.');
set(h_comet, {'Color'}, num2cell(cometColors,2), {'MarkerSize'}, num2cell(10 + 30*(1:cometLength)'/cometLength));
h_cometHead = h_comet(end);
set(h_cometHead, 'DisplayName', 'The comet (animateHandlesDataSlide)');

% The one call for this frame. It takes the handles as numbers, so
% double() converts them.
fcn_plotRoad_animateHandlesDataSlide(frameIndex, double(h_comet), cometData(:,1), cometData(:,2), dotColor, figNum);
end % Ends fcn_INTERNAL_drawComet

%% fcn_INTERNAL_drawRings
function h_rings = fcn_INTERNAL_drawRings(demoAxes, sceneData, frameIndex, figNum)
% The rings at one frame. Outside a demo, all the rings are drawn once,
% hidden (no data), and animateHandlesOnOff is called once per time step:
% it turns on every ringSpacingOn-th ring and turns off the ones the call
% before turned on. Drawn from scratch here: the rings (all off), then the
% one call for this frame.
numberOfRings = size(sceneData.RingX,1);
ringColors = flipud(autumn(numberOfRings));
h_rings = plot(demoAxes, NaN(2,numberOfRings), NaN(2,numberOfRings), '-', 'LineWidth', 2);
set(h_rings, {'Color'}, num2cell(ringColors,2));
fcn_plotRoad_animateHandlesOnOff(frameIndex, double(h_rings), sceneData.RingX, sceneData.RingY, sceneData.RingSpacingOn, figNum);
end % Ends fcn_INTERNAL_drawRings

%% fcn_INTERNAL_drawRadio
function h_radio = fcn_INTERNAL_drawRadio(demoAxes, radioXY)
% The roadside radio, a yellow star
h_radio = plot(demoAxes, radioXY(1), radioXY(2), 'p', 'MarkerSize', 16, 'MarkerFaceColor', [1 0.8 0], ...
    'MarkerEdgeColor', 'k', 'DisplayName', 'The roadside radio (for illustration)');
end % Ends fcn_INTERNAL_drawRadio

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
