%% script_test_fcn_plotRoad_plotObjectLL
% This is a script to exercise the function:
% fcn_plotRoad_plotObjectLL
% This function was written on 2026_12_18 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_plotRoad_plotObjectLL
%   % * First write (W021, piece P3). Zooming is done with geolimits then
%   %   drawnow, which redraws the map as a mouse zoom would. Each section
%   %   makes its own inputs, so it passes when run alone.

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

%% DEMO case: a car drawn to scale; zoomed out, it becomes a dot you can still see

figNum = 10001;
titleString = sprintf('DEMO case: a car drawn to scale; zoomed out, it becomes a marker');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% The car's outline in its own frame (meters, x forward, y left), placed
% on the map facing northeast
carXY = [3.6 0.9; -0.9 0.9; -0.9 -0.9; 3.6 -0.9; 3.6 0.9];
carLL = fcn_plotRoad_calcObjectLL(carXY, [40.8637 -77.8359], pi/4);

% carLL: the outline in [latitude longitude]; 'b-': a blue line;
% FigNum=figNum: the figure (a new map). ZoomedOut is left at "marker":
% when the car is under 8 pixels across, a dot is drawn instead
h_object = fcn_plotRoad_plotObjectLL(carLL, 'b-', FigNum=figNum);

% Zoom in: the outline shows
mapAxes = h_object(1).Parent;
geolimits(mapAxes, 40.8637 + [-1 1]*1E-4, -77.8359 + [-1 1]*1.3E-4); drawnow;
assert(strcmp(h_object(1).Visible,'on') && strcmp(h_object(2).Visible,'off'));

% Zoom far out (about 10 km across): the marker shows instead
geolimits(mapAxes, 40.8637 + [-1 1]*0.05, -77.8359 + [-1 1]*0.065); drawnow;
assert(strcmp(h_object(1).Visible,'off') && strcmp(h_object(2).Visible,'on'));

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

%% Test case: ZoomedOut "hide" and "none", ZoomedOutPixels, and zooming back in

figNum = 20001;
titleString = sprintf('Test case: ZoomedOut "hide" and "none", ZoomedOutPixels, and zooming back in');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

carXY = [3.6 0.9; -0.9 0.9; -0.9 -0.9; 3.6 -0.9; 3.6 0.9];
figHandle = figure(figNum);
mapAxes = geoaxes('Parent', figHandle);
geobasemap(mapAxes, 'none');
hideLL = fcn_plotRoad_calcObjectLL(carXY, [40.8637 -77.8359], 0);
noneLL = fcn_plotRoad_calcObjectLL(carXY, [40.8638 -77.8359], 0);
h_hide = fcn_plotRoad_plotObjectLL(hideLL, 'r-', ZoomedOut="hide", Axes=mapAxes);
h_none = fcn_plotRoad_plotObjectLL(noneLL, 'g-', ZoomedOut="none", Axes=mapAxes);

zoomOut = @() geolimits(mapAxes, 40.8637 + [-1 1]*0.05, -77.8359 + [-1 1]*0.065);
zoomIn = @() geolimits(mapAxes, 40.8637 + [-1 1]*1E-4, -77.8359 + [-1 1]*1.3E-4);

zoomOut(); drawnow;
assert(strcmp(h_hide(1).Visible,'off') && strcmp(h_hide(2).Visible,'off'));   % hidden
assert(strcmp(h_none(1).Visible,'on') && strcmp(h_none(2).Visible,'off'));    % stays
zoomIn(); drawnow;
assert(strcmp(h_hide(1).Visible,'on'));                                        % back again

% ZoomedOutPixels=0: never counts as zoomed out
h_never = fcn_plotRoad_plotObjectLL(hideLL, 'b-', ZoomedOutPixels=0, Axes=mapAxes);
zoomOut(); drawnow;
assert(strcmp(h_never(1).Visible,'on'));

% A deleted outline leaves no listener behind: redraws give no error
delete(h_hide);
zoomIn(); drawnow; zoomOut(); drawnow;

%% Test case: each bad input gives its own error ID

figNum = 20002;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

goodLL = [40.8637 -77.8359; 40.8638 -77.8358];
% Each row: the inputs, then the error ID expected
badCases = {
    {[1 2 3]},                                   'plotRoad:plotObjectLL:badObjectLL';         % three columns
    {[NaN NaN; NaN NaN]},                        'plotRoad:plotObjectLL:badObjectLL';         % no real point
    {goodLL, 'b-', 'ZoomedOut', "shrink"},       'plotRoad:plotObjectLL:badZoomedOut';        % not a choice
    {goodLL, 'b-', 'ZoomedOutPixels', -1},       'plotRoad:plotObjectLL:badZoomedOutPixels';  % negative
    {goodLL, 'b-', 'ZoomedOutPixels', [1 2]},    'plotRoad:plotObjectLL:badZoomedOutPixels';  % two numbers
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_plotObjectLL(badCases{ith_case,1}{:}, 'FigNum', figNum);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end

% Nothing was plotted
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

%% Basic example - NO FIGURE, empty FigNum and FigNum=-1

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty FigNum and FigNum=-1\n',figNum);
figure(figNum); close(figNum);

goodLL = [40.8637 -77.8359; 40.8638 -77.8358];
h_normal = fcn_plotRoad_plotObjectLL(goodLL, 'b-', FigNum=[]);
h_fast = fcn_plotRoad_plotObjectLL(goodLL, 'b-', FigNum=-1);
assert(isempty(h_normal) && isempty(h_fast));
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

% (none yet)

%% Fail conditions
if 1==0

    %% Not a choice
    fcn_plotRoad_plotObjectLL([40.86 -77.83; 40.87 -77.84], 'b-', ZoomedOut="shrink", FigNum=1);

end
