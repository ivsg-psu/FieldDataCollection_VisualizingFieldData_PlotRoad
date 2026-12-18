%% script_test_fcn_plotRoad_writeGifFrame
% This is a script to exercise the function:
% fcn_plotRoad_writeGifFrame
% This function was written on 2026_12_18 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_plotRoad_writeGifFrame
%   % * First write (W021, piece P13b). Each section makes its own inputs,
%   %   so it passes when run alone. GIF files go to tempdir.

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

%% DEMO case: a dot moving around a circle, written as a 12-frame GIF

figNum = 10001;
titleString = sprintf('DEMO case: a dot moving around a circle, written as a 12-frame GIF');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% The plot to animate: a circle, and a dot that moves along it
figHandle = figure(figNum);
axesHandle = axes('Parent',figHandle);
angles = linspace(0, 2*pi, 100);
plot(axesHandle, cos(angles), sin(angles), 'k-');
hold(axesHandle, 'on');
axis(axesHandle, 'equal');
dotHandle = plot(axesHandle, 1, 0, 'o', 'MarkerSize', 12, 'MarkerFaceColor', 'r');

gifFile = fullfile(tempdir, 'script_test_fcn_plotRoad_writeGifFrame_demo.gif');   % (tempdir: for automatic testing only)
numberOfFrames = 12;
gifColors = [];
for ith_frame = 1:numberOfFrames
    % Move the dot to this frame
    set(dotHandle, 'XData', cos(2*pi*ith_frame/numberOfFrames), 'YData', sin(2*pi*ith_frame/numberOfFrames));
    % figHandle: the figure to capture; gifFile: the file; ith_frame: which
    % frame; ColorMap=gifColors: the colors frame 1 chose (empty for
    % frame 1); IsLastFrame: holds the last frame 3 s; FirstWait=0: no
    % map tiles to wait for
    gifColors = fcn_plotRoad_writeGifFrame(figHandle, gifFile, ith_frame, ColorMap=gifColors, ...
        IsLastFrame=(ith_frame==numberOfFrames), FirstWait=0);
end

% Check results: 12 frames in the file, and the colors returned
gifInfo = imfinfo(gifFile);
assert(numel(gifInfo)==numberOfFrames);
assert(size(gifColors,2)==3 && size(gifColors,1)<=256);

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

%% Test case: a hidden figure is captured; delays; the colors stay fixed; FigNum shows the frame

figNum = 20001;
titleString = sprintf('Test case: a hidden figure, the delays, fixed colors, and FigNum showing the frame');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum); figure(figNum+1); close(figNum+1);

% A hidden figure: a colored bar that grows
figHandle = figure('Visible','off','IntegerHandle','off','Name','writeGifFrame test');
axesHandle = axes('Parent',figHandle);
barHandle = patch(axesHandle, [0 0 0 0], [0 0 1 1], [0.2 0.6 0.9]);
xlim(axesHandle, [0 5]); ylim(axesHandle, [0 1]);
gifFile = fullfile(tempdir, 'script_test_fcn_plotRoad_writeGifFrame_test.gif');
gifColors = [];
for ith_frame = 1:5
    set(barHandle, 'XData', [0 ith_frame ith_frame 0]);
    gifColors = fcn_plotRoad_writeGifFrame(figHandle, gifFile, ith_frame, ColorMap=gifColors, ...
        IsLastFrame=(ith_frame==5), FirstWait=0, DelayTime=0.2, FirstDelayTime=1, LastDelayTime=4, ...
        FigNum=figNum);
end
close(figHandle);

% Five frames; delays in the ratio first : middle : last = 1 : 0.2 : 4
% (imfinfo gives them in its own unit, so only ratios are checked)
gifInfo = imfinfo(gifFile);
assert(numel(gifInfo)==5);
delays = [gifInfo.DelayTime];
fprintf(1,'   delays as imfinfo gives them: %s\n', mat2str(delays));
assert(abs(delays(2)/delays(1) - 0.2) < 0.02);
assert(abs(delays(5)/delays(1) - 4) < 0.02);

% Every frame uses the colors frame 1 chose
[frames, fileColors] = imread(gifFile, 'Frames', 'all');
assert(size(frames,4)==5);
assert(max(abs(fileColors(1:size(gifColors,1),:) - gifColors),[],'all') < 1/255 + 1E-9);

% The bar grew: more of the bar's color in the last frame than in the first
barColor = [0.2 0.6 0.9];
firstRGB = ind2rgb(frames(:,:,1,1), fileColors);
lastRGB = ind2rgb(frames(:,:,1,5), fileColors);
isBar = @(rgb) sum(max(abs(rgb - reshape(barColor,1,1,3)),[],3) < 0.05, 'all');
assert(isBar(lastRGB) > 3*isBar(firstRGB));

% FigNum showed the last frame written
assert(~isempty(findall(findall(groot,'Type','figure','Number',figNum),'Type','image')));

%% Test case: each bad input gives its own error ID

figNum = 20002;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

goodFigure = figure('Visible','off','IntegerHandle','off');
goodFile = fullfile(tempdir, 'script_test_fcn_plotRoad_writeGifFrame_bad.gif');
% Each row: the inputs, then the error ID expected
badCases = {
    {7, goodFile, 1},                           'plotRoad:writeGifFrame:badFigHandle';    % a number, not a handle
    {goodFigure, 42, 1},                        'plotRoad:writeGifFrame:badGifFile';      % not text
    {goodFigure, goodFile, 0},                  'plotRoad:writeGifFrame:badFrameNumber';  % zero
    {goodFigure, goodFile, 1.5},                'plotRoad:writeGifFrame:badFrameNumber';  % not whole
    {goodFigure, goodFile, 2},                  'plotRoad:writeGifFrame:noColorMap';      % frame 2, no colors
    {goodFigure, goodFile, 1, 'NColors', 300},  'plotRoad:writeGifFrame:badNColors';      % too many
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_writeGifFrame(badCases{ith_case,1}{:}, 'FirstWait', 0);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end

% FigNum may not be the captured figure's own number
numberedFigure = figure(figNum);
set(numberedFigure, 'Visible', 'off');
errorID = '';
try
    fcn_plotRoad_writeGifFrame(numberedFigure, goodFile, 1, FirstWait=0, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:writeGifFrame:sameFigure'));
close(goodFigure); close(numberedFigure);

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

%% Basic example - NO FIGURE, empty FigNum and FigNum=-1 write the same file

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty FigNum and FigNum=-1\n',figNum);
figure(figNum); close(figNum);

figHandle = figure('Visible','off','IntegerHandle','off');
axesHandle = axes('Parent',figHandle);
plot(axesHandle, 1:10, (1:10).^2, 'b-');
normalFile = fullfile(tempdir, 'script_test_fcn_plotRoad_writeGifFrame_normal.gif');
fastFile = fullfile(tempdir, 'script_test_fcn_plotRoad_writeGifFrame_fast.gif');
normalColors = fcn_plotRoad_writeGifFrame(figHandle, normalFile, 1, FirstWait=0, FigNum=[]);
fastColors = fcn_plotRoad_writeGifFrame(figHandle, fastFile, 1, FirstWait=0, FigNum=-1);
close(figHandle);

% The same picture and colors, and no numbered figure opened
assert(isequal(normalColors, fastColors));
assert(isequal(imread(normalFile), imread(fastFile)));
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

    %% A later frame with no colors
    figHandle = figure;
    fcn_plotRoad_writeGifFrame(figHandle, fullfile(tempdir,'x.gif'), 2);

end
