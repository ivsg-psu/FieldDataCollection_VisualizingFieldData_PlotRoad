function gifColors = fcn_plotRoad_writeGifFrame(figHandle, gifFile, frameNumber, options)
%fcn_plotRoad_writeGifFrame    adds the picture in a figure, as one frame, to an animated GIF file
%
% Captures what a figure shows now and writes it as frame frameNumber of
% an animated GIF. Frame 1 starts a new file; every later frame is added
% to the end. Call it once per frame, after drawing that frame:
%
%      gifColors = [];
%      for ith_frame = 1:numberOfFrames
%          ... move the plot to this frame ...
%          gifColors = fcn_plotRoad_writeGifFrame(figHandle, gifFile, ith_frame, ...
%              ColorMap=gifColors, IsLastFrame=(ith_frame==numberOfFrames));
%      end
%
% A GIF holds at most 256 colors. The colors are chosen once, from frame 1,
% and every frame (frame 1 too) is matched to those same colors, so the
% colors do not flicker from frame to frame. Pass the colors returned by
% one call into the next (ColorMap=).
%
% The figure may be hidden (Visible 'off', or a matlab -batch run with
% -noFigureWindows): the picture is taken with print -RGBImage, which works
% in both.
%
% FORMAT:
%
%      gifColors = fcn_plotRoad_writeGifFrame(figHandle, gifFile, frameNumber, ...
%          (ColorMap=...), (NColors=...), (DelayTime=...), (FirstDelayTime=...), ...
%          (IsLastFrame=...), (LastDelayTime=...), (FirstWait=...), (TileWait=...), ...
%          (FigNum=...))
%
% INPUTS:
%
%      figHandle: the figure to capture (a figure handle, not a number).
%
%      gifFile: the GIF file to write (text). Frame 1 replaces any file of
%      that name.
%
%      frameNumber: 1 for the first frame (a new file), 2, 3, ... after.
%
%      (OPTIONAL INPUTS, Name=Value)
%
%      ColorMap: the GIF's colors, as returned by the call for frame 1.
%      Default []: frame 1 chooses them (needed for every later frame).
%
%      NColors: how many colors frame 1 chooses, at most 256. Default 192.
%
%      DelayTime: seconds each frame is shown. Default 0.1.
%
%      FirstDelayTime: seconds frame 1 is shown. Default 0.8.
%
%      IsLastFrame: true for the last frame, which is shown LastDelayTime
%      seconds before the GIF starts again. Default false.
%
%      LastDelayTime: seconds the last frame is shown. Default 3.
%
%      FirstWait: seconds to wait before capturing frame 1, so map tiles
%      that come over the internet can arrive. Default 3.
%
%      TileWait: seconds to wait before capturing each later frame (for a
%      map that moves). Default 0.
%
%      FigNum: a figure number to show the frame just written, as the GIF
%      will show it. The figure is cleared first; it must not be figHandle's
%      own number. If empty ([], the default), nothing is plotted. If set to
%      -1, skips any input checking or debugging, no figures will be
%      generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      gifColors: the GIF's colors (an M x 3 matrix, M at most 256), to
%      pass to the next call as ColorMap=.
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:writeGifFrame:badFigHandle    figHandle is not an open figure
%      plotRoad:writeGifFrame:badGifFile      gifFile is not text
%      plotRoad:writeGifFrame:badFrameNumber  frameNumber is not a whole
%                                             number of at least 1
%      plotRoad:writeGifFrame:noColorMap      a frame after the first was
%                                             given no ColorMap
%      plotRoad:writeGifFrame:badNColors      NColors is not a whole number
%                                             from 2 to 256
%      plotRoad:writeGifFrame:sameFigure      FigNum is figHandle's own
%                                             number
%
% DEPENDENCIES:
%
%      (none; rgb2ind is part of MATLAB)
%
% EXAMPLES:
%
%      See the script:
%
%      script_test_fcn_plotRoad_writeGifFrame
%
%      for a full test suite.
%
% This function was written on 2026_12_18 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_plotRoad_writeGifFrame
%   % * First write (W021, piece P13b of
%   %   Documents/Documentation_PlotRoad_DriveOnMap.md): from
%   %   fcn_INTERNAL_writeFrame in VDClass's fcn_VD_plotDriveOnMap, which
%   %   found that matching frame 1 to its own colors (rgb2ind's first
%   %   image) made the colors shift after frame 1

% TO-DO:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu
% - (none)


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
arguments
    figHandle
    gifFile
    frameNumber
    options.ColorMap = []           % The GIF's colors, from frame 1
    options.NColors = 192           % Colors frame 1 chooses, at most 256
    options.DelayTime = 0.1         % Seconds each frame is shown
    options.FirstDelayTime = 0.8    % Seconds frame 1 is shown
    options.IsLastFrame = false     % true: the last frame
    options.LastDelayTime = 3       % Seconds the last frame is shown
    options.FirstWait = 3           % Seconds to wait before frame 1
    options.TileWait = 0            % Seconds to wait before each later frame
    options.FigNum = []             % Figure to plot into; [] for no plot, -1 for fast mode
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

if 0==flag_max_speed
    if flag_check_inputs == 1
        % The number of inputs is checked by the arguments block above

        % figHandle: one open figure (a handle, not a figure number)
        if ~isscalar(figHandle) || ~isgraphics(figHandle,'figure')
            error('plotRoad:writeGifFrame:badFigHandle', ...
                'figHandle must be the handle of an open figure.');
        end

        % gifFile: one piece of text
        if ~((ischar(gifFile) && isrow(gifFile)) || (isstring(gifFile) && isscalar(gifFile) && strlength(gifFile)>0))
            error('plotRoad:writeGifFrame:badGifFile', ...
                'gifFile must be the name of the GIF file to write (text).');
        end

        % frameNumber: a whole number, at least 1
        if ~isnumeric(frameNumber) || ~isscalar(frameNumber) || ~isreal(frameNumber) || isnan(frameNumber) ...
                || frameNumber<1 || frameNumber~=round(frameNumber) || isinf(frameNumber)
            error('plotRoad:writeGifFrame:badFrameNumber', ...
                'frameNumber must be a whole number of at least 1.');
        end

        % A later frame needs the colors chosen by frame 1
        if frameNumber>1 && isempty(options.ColorMap)
            error('plotRoad:writeGifFrame:noColorMap', ...
                'Frame %.0f needs ColorMap=, the colors returned by the call for frame 1.', frameNumber);
        end

        % NColors: a whole number from 2 to 256
        if ~isnumeric(options.NColors) || ~isscalar(options.NColors) || isnan(options.NColors) ...
                || options.NColors<2 || options.NColors>256 || options.NColors~=round(options.NColors)
            error('plotRoad:writeGifFrame:badNColors', ...
                'NColors must be a whole number from 2 to 256.');
        end

        % FigNum: not the figure being captured (clearing it would erase
        % the picture)
        if ~isempty(figNum) && isequal(figNum, figHandle.Number)
            error('plotRoad:writeGifFrame:sameFigure', ...
                'FigNum must not be the number of the figure being captured.');
        end
    end
end


% Does user want to specify figNum?
flag_do_plots = 0;
if (0==flag_max_speed) && ~isempty(figNum)
    flag_do_plots = 1;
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

% Let MATLAB finish drawing; wait for map tiles if asked
drawnow;
if frameNumber==1
    waitSeconds = options.FirstWait;
else
    waitSeconds = options.TileWait;
end
if waitSeconds>0
    pause(waitSeconds);
    drawnow;
end

% The picture, as the figure shows it. print -RGBImage works in a hidden
% figure and in matlab -batch, unlike getframe
frameImage = print(figHandle, '-RGBImage', '-r0');

% Frame 1 chooses the colors. Every frame, frame 1 too, is then matched to
% those same colors (matching frame 1 to rgb2ind's own first image made
% the colors shift after frame 1, VDClass 2026-12-11)
gifColors = options.ColorMap;
if frameNumber==1
    [~, gifColors] = rgb2ind(frameImage, options.NColors, 'nodither');
end
indexedImage = rgb2ind(frameImage, gifColors, 'nodither');

% Write: a new file for frame 1, added to the end after
if frameNumber==1
    imwrite(indexedImage, gifColors, gifFile, 'gif', 'LoopCount', inf, 'DelayTime', options.FirstDelayTime);
else
    delaySeconds = options.DelayTime;
    if options.IsLastFrame
        delaySeconds = options.LastDelayTime;
    end
    imwrite(indexedImage, gifColors, gifFile, 'gif', 'WriteMode', 'append', 'DelayTime', delaySeconds);
end

%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____/ \___|_.__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if flag_do_plots

    % The frame just written, in the GIF's own colors. Every plotting call
    % is given its handle
    plotFigure = figure(figNum);
    clf(plotFigure);
    axesHandle = axes('Parent',plotFigure);
    image(axesHandle, ind2rgb(indexedImage, gifColors));
    axis(axesHandle, 'image', 'off');
    title(axesHandle, sprintf('Frame %.0f of %s (%.0f colors)', frameNumber, gifFile, size(gifColors,1)), 'Interpreter', 'none');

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

% (none)
