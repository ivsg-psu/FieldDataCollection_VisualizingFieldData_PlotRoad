%% script_demo_plotRoad_pointsXY
% Demo: plotting XY points. The centerline of the PSU Test Track is drawn
% with fcn_plotRoad_plotXY, colored by an intensity with
% fcn_plotRoad_plotXYI, then shown with fewer colors using
% fcn_plotRoad_reduceColorMap.
%
% How to run: first run script_demo_plotRoad from the repo root (it puts
% this repo's folders on the path), then either choose this demo from its
% menu, or type:
%       script_demo_plotRoad_pointsXY
%
% It shows its work in one figure, told in assertion-evidence style: each
% step's title is one claim, in a full sentence, and the figure shows the
% evidence for it. The subtitle, the data used, stays the same throughout.
% It prints nothing to the Command Window. The last step waits for a key
% press or a click in the figure, then closes the figure (or for the
% figure to be closed). Each step is explained, with its picture, in
% Documents/Documentation_PlotRoad_DemoPointsXY.md.
%
% This script was written on 2026_12_10 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: demo script v1.0 (2026-12-06)

% REVISION HISTORY:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - First write (W017, menu demo MD1), from the plotXY, plotXYI and
%   % reduceColorMap sections of script_demo_plotRoad, in the
%   % assertion-evidence style of VDClass's demos
%   % * A key press or a click at the end closes the figure (B002, Sean's
%   %   % Q016 A, 2026-12-10); with no one at the keyboard it stays open

% TO-DO:
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu
% - Maybe a last step showing the same data in latitude-longitude, once
%   % the other demos are built (Sean's T001 note, 2026-12-10 15:47)


%% Settings for this demo
% Seconds each step stays on screen (at least 2, so each can be read). Set
% secondsPerStep before running this script to change it for one run.
if ~exist('secondsPerStep','var')
    secondsPerStep = 2;
end
numberOfBands = 5; % colors kept by fcn_plotRoad_reduceColorMap in step 5

%% Check that this repo is set up
% Demo scripts use the repo's functions, so the path must be set first.
if ~exist('fcn_plotRoad_plotXY','file')
    error('Run script_demo_plotRoad first, from the repo root: it puts this repo''s folders on the path.');
end

%% The data: the Test Track centerline, in meters East and North
% ENU coordinates: meters East (X) and North (Y) of the Test Track base
% station. Rows of NaN, if any, separate pieces of the line.
centerlineFile = fullfile(pwd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if ~exist(centerlineFile,'file')
    error('Run this demo from the PlotRoad repo root: the file %s was not found.', centerlineFile);
end
loadedData = load(centerlineFile,'XY_data');
centerlineXY = loadedData.XY_data(:,1:2);
numPoints = sum(all(~isnan(centerlineXY),2));

% The intensity used in steps 4 and 5: each point's distance from the base
% station, which is the ENU origin (computed here, not measured)
distanceFromBase = sqrt(sum(centerlineXY.^2,2));

%% The figure, named with the menu option
% The menu sets demoMenuChoice just before it runs this script, so the
% figure carries the option's number.
if exist('demoMenuChoice','var')
    demoLabel = sprintf('Demo %s', demoMenuChoice);
    clear demoMenuChoice
else
    demoLabel = 'Demo';
end
goalText = 'Plotting XY points: ';
setupText = sprintf('Data: the Test Track centerline, %.0f points, in meters East and North of the base station', numPoints);

demoFigure = fcn_INTERNAL_openDemoFigure('script_demo_plotRoad_pointsXY', sprintf('%s: plotting XY points', demoLabel));
% The plotRoad functions take a figure number, and draw into its axes
figNum = demoFigure.Number;
demoAxes = axes(demoFigure);
hold(demoAxes,'on');
grid(demoAxes,'on');
axis(demoAxes,'equal');
% Limits fixed from the data, 10% larger, so every step has the same view
dataRange = [min(centerlineXY,[],1); max(centerlineXY,[],1)];
dataMargin = 0.1*diff(dataRange,1,1);
xlim(demoAxes, dataRange(:,1)' + [-1 1]*dataMargin(1));
ylim(demoAxes, dataRange(:,2)' + [-1 1]*dataMargin(2));

%% Step 1: the goal
fcn_INTERNAL_narrate(demoAxes, [goalText 'plotRoad draws road data, in meters, ' ...
    'with one call per data set'], setupText, secondsPerStep);

%% Step 2: one call draws every point
% The second input is the format, here a string, as in plot()
h_points = fcn_plotRoad_plotXY(centerlineXY, 'k.', figNum);
set(h_points, 'DisplayName', 'fcn\_plotRoad\_plotXY(XY, ''k.'', figNum)');
legend(demoAxes, h_points, 'Location', 'northwest');
fcn_INTERNAL_narrate(demoAxes, [goalText 'one call, fcn_plotRoad_plotXY(XY, ''k.'', figNum), ' ...
    'draws every point of the centerline'], setupText, secondsPerStep);

%% Step 3: the format can be a structure of any line property
% Here, a thick green line over the first quarter of the points
clear plotFormat
plotFormat.Color = [0 0.7 0];
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 4;
plotFormat.Marker = 'none';
firstQuarter = 1:round(size(centerlineXY,1)/4);
h_stretch = fcn_plotRoad_plotXY(centerlineXY(firstQuarter,:), plotFormat, figNum);
set(h_stretch, 'DisplayName', 'the same call with a structure: Color, LineStyle, LineWidth, Marker');
legend(demoAxes, [h_points h_stretch], 'Location', 'northwest');
fcn_INTERNAL_narrate(demoAxes, [goalText 'the format can also be a color [R G B], or a ' ...
    'structure of any line property: here, a thick green line on one stretch'], setupText, secondsPerStep);

%% Step 4: a third column, intensity, colors each point
% fcn_plotRoad_plotXYI takes [X Y I]: each point is colored by I, scaled
% from its smallest value (first color) to its largest (last color)
set([h_points h_stretch], 'Visible', 'off');
legend(demoAxes, 'off');
clear pointFormat
pointFormat.Marker = '.';
pointFormat.MarkerSize = 10;
pointFormat.LineStyle = 'none';
fullColorMap = turbo(256);
h_intensity = fcn_plotRoad_plotXYI([centerlineXY distanceFromBase], pointFormat, fullColorMap, figNum);
fcn_INTERNAL_showColorScale(demoAxes, fullColorMap, distanceFromBase);
fcn_INTERNAL_narrate(demoAxes, [goalText 'fcn_plotRoad_plotXYI([X Y I], format, colormap, figNum) ' ...
    'colors each point by a third column: here, its distance from the base station'], setupText, secondsPerStep);

%% Step 5: fewer colors make bands that can be read at a glance
% fcn_plotRoad_reduceColorMap keeps a few evenly spaced colors of a
% colormap (the last input, -1, means: no plot of its own, fast mode)
reducedColorMap = fcn_plotRoad_reduceColorMap(fullColorMap, numberOfBands, -1);
validHandles = h_intensity(~isnan(h_intensity));
set(validHandles, 'Visible', 'off');
h_bands = fcn_plotRoad_plotXYI([centerlineXY distanceFromBase], pointFormat, reducedColorMap, figNum);
fcn_INTERNAL_showColorScale(demoAxes, reducedColorMap, distanceFromBase);
fcn_INTERNAL_narrate(demoAxes, [goalText sprintf(['fcn_plotRoad_reduceColorMap(colormap, %.0f) keeps %.0f ' ...
    'colors, so each band of distance can be read at a glance'], numberOfBands, numberOfBands)], setupText, secondsPerStep);

%% Step 6: the summary, then wait for the user
fcn_INTERNAL_narrate(demoAxes, [goalText 'plotXY sets the format, plotXYI adds a color per point, ' ...
    'and reduceColorMap sets how many colors; each returns its plot handles, to change later'], ...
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

%% fcn_INTERNAL_narrate
function fcn_INTERNAL_narrate(demoAxes, assertionText, subtitleText, secondsToShow)
% The step's claim (the assertion) is the title; the subtitle stays the
% same. The plotRoad functions set their own title and axis labels each
% time they plot, so this puts all three back after every step. Then a
% pause, so the step can be read before the next one changes the figure.
title(demoAxes, fcn_INTERNAL_wrap(assertionText, 90), 'Interpreter', 'none');
subtitle(demoAxes, subtitleText, 'Interpreter', 'none');
xlabel(demoAxes, 'East of the base station [m]');
ylabel(demoAxes, 'North of the base station [m]');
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
function fcn_INTERNAL_showColorScale(demoAxes, colorMapMatrix, intensityValues)
% A color bar that matches the colors plotXYI used, from the smallest
% intensity to the largest. plotXYI rounds each point to the NEAREST
% color, so the first and last colors cover half-width bands at the ends:
% the bar shows them half as wide, by listing every middle color twice.
numColors = size(colorMapMatrix,1);
bandIndices = [1, repelem(2:numColors-1, 2), numColors];
set(demoAxes, 'Colormap', colorMapMatrix(bandIndices,:));
clim(demoAxes, [min(intensityValues) max(intensityValues)]);
colorBar = colorbar(demoAxes);
colorBar.Label.String = 'Distance from the base station [m]';
end % Ends fcn_INTERNAL_showColorScale

%% fcn_INTERNAL_waitForUser
function fcn_INTERNAL_waitForUser(demoFigure)
% Keeps the result on screen until a key press in the figure or a click,
% then closes the figure (B002, Sean's Q016 A, 2026-12-10: the Templates
% version left it open, which read as the key press not working). Closing
% the figure also ends the wait. With no one to press a key (matlab
% -batch, or a hidden figure), waits 5 s instead and leaves the figure
% open, so a test can check it.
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
