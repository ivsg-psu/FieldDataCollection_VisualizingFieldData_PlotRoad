%% script_test_fcn_plotRoad_colorRamp
% This is a script to exercise the function:
% fcn_plotRoad_colorRamp
% This function was written on 2026_12_18 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_plotRoad_colorRamp
%   % * First write (W021, piece P5). Each section makes its own inputs,
%   %   so it passes when run alone.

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

%% DEMO case: the red-yellow-green ramp, shown in a figure

figNum = 10001;
titleString = sprintf('DEMO case: the red-yellow-green ramp, shown in a figure');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% "redYellowGreen": the ramp's name; FigNum=figNum: the figure to show it
% in ([] for no plot, -1 for fast mode)
colorRamp = fcn_plotRoad_colorRamp("redYellowGreen", FigNum=figNum);

% Check results: 256 colors, red first, green last, and a figure drawn
assert(isequal(size(colorRamp),[256 3]));
assert(colorRamp(1,1)>0.8 && colorRamp(1,2)<0.3);       % red
assert(colorRamp(end,2)>0.5 && colorRamp(end,1)<0.2);   % green
assert(~isempty(findall(groot,'Type','figure','Number',figNum)));

%% DEMO case: green to red, 8 colors, used to color points by a value

figNum = 10002;
titleString = sprintf('DEMO case: green to red, 8 colors, used to color points by a value');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% "redYellowGreen": the ramp's name; NColors=8: how many colors;
% Flip=true: reversed, so it runs green (low) to red (high)
greenToRed = fcn_plotRoad_colorRamp("redYellowGreen", NColors=8, Flip=true);

% Use it: 50 points colored by their distance from the origin
figHandle = figure(figNum);
axesHandle = axes('Parent',figHandle);
pointsXY = [cos(linspace(0,4*pi,50)') sin(linspace(0,4*pi,50)')].*linspace(1,5,50)';
scatter(axesHandle, pointsXY(:,1), pointsXY(:,2), 40, vecnorm(pointsXY,2,2), 'filled');
colormap(axesHandle, greenToRed);
colorbar(axesHandle);
axis(axesHandle, 'equal');
title(axesHandle, 'Distance from the origin, green (near) to red (far)');

% Check results: 8 colors, the same as the red-yellow-green ramp turned
% around
assert(isequal(size(greenToRed),[8 3]));
assert(max(abs(greenToRed - flipud(fcn_plotRoad_colorRamp("redYellowGreen", NColors=8))),[],'all') < 1E-12);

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

%% Test case: every ramp in the list works, and the header names each one

figNum = 20001;
titleString = sprintf('Test case: every ramp in the list works, and the header names each one');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

rampNames = fcn_plotRoad_colorRamp("list");
headerText = help('fcn_plotRoad_colorRamp');
assert(isstring(rampNames) && numel(rampNames)>=2);
for ith_ramp = 1:numel(rampNames)
    thisRamp = fcn_plotRoad_colorRamp(rampNames(ith_ramp));
    % 256 colors, each from 0 to 1
    assert(isequal(size(thisRamp),[256 3]));
    assert(all(thisRamp(:)>=0 & thisRamp(:)<=1));
    % The header lists this ramp (one list in one place: the code; the
    % header is checked against it)
    assert(contains(headerText, """" + rampNames(ith_ramp) + """"), 'The header does not list the ramp "%s"', rampNames(ith_ramp));
end

%% Test case: the name is not case sensitive, and the ends are the anchor colors

figNum = 20002;
titleString = sprintf('Test case: the name is not case sensitive, and the ends are the anchor colors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

assert(isequal(fcn_plotRoad_colorRamp("BLUE"), fcn_plotRoad_colorRamp('blue')));
blueRamp = fcn_plotRoad_colorRamp("blue", NColors=2);
% (0x17 is a whole number of class uint8 in MATLAB: double() makes it a
% plain number before dividing)
assert(max(abs(blueRamp(1,:) - double([0x17 0x57 0xac])/255)) < 1E-12);   % #1757ac
assert(max(abs(blueRamp(2,:) - double([0xcc 0xe3 0xfd])/255)) < 1E-12);   % #cce3fd

%% Test case: each bad input gives its own error ID

figNum = 20003;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {"purple"},                   'plotRoad:colorRamp:badRampName';   % not a ramp
    {3},                          'plotRoad:colorRamp:badRampName';   % not text
    {["blue" "blue"]},            'plotRoad:colorRamp:badRampName';   % two names
    {"blue", 'NColors', 1},       'plotRoad:colorRamp:badNColors';    % too few
    {"blue", 'NColors', 2.5},     'plotRoad:colorRamp:badNColors';    % not whole
    {"blue", 'NColors', [2 3]},   'plotRoad:colorRamp:badNColors';    % not one number
    {"blue", 'Flip', 2},          'plotRoad:colorRamp:badFlip';       % not true or false
    {"blue", 'Flip', "yes"},      'plotRoad:colorRamp:badFlip';       % text
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_colorRamp(badCases{ith_case,1}{:}, 'FigNum', figNum);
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

normalRamp = fcn_plotRoad_colorRamp("redYellowGreen", NColors=16, FigNum=[]);
fastRamp = fcn_plotRoad_colorRamp("redYellowGreen", NColors=16, FigNum=-1);

% The same colors, and no figure opened
assert(isequal(normalRamp, fastRamp));
assert(isempty(findall(groot,'Type','figure')));

%% Compare speeds of normal mode and fast mode

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum); close(figNum);

Niterations = 100;
tic;
for ith_test = 1:Niterations
    fcn_plotRoad_colorRamp("blue", FigNum=[]);
end
slow_method = toc;
tic;
for ith_test = 1:Niterations
    fcn_plotRoad_colorRamp("blue", FigNum=-1);
end
fast_method = toc;
fprintf(1,'   per call: normal %.3f ms, fast %.3f ms\n', slow_method*1000/Niterations, fast_method*1000/Niterations);

% Make sure plot did NOT open up
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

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

    %% A ramp that does not exist
    fcn_plotRoad_colorRamp("purple");

    %% Too few colors
    fcn_plotRoad_colorRamp("blue", NColors=1);

end
