function colorRamp = fcn_plotRoad_colorRamp(rampName, options)
%fcn_plotRoad_colorRamp    gives a named colormap (color ramp) for coloring data by value
%
% Gives an N x 3 colormap from a short list of named ramps, smoothly
% interpolated between a few anchor colors. Use it with colormap(), or
% with fcn_plotRoad_plotLLI and fcn_plotRoad_plotXYI, to color points by a
% value such as speed. The ramps are listed in one place (the EDIT HERE
% block in fcn_INTERNAL_rampAnchors), so a new one is added there only.
%
% FORMAT:
%
%      colorRamp = fcn_plotRoad_colorRamp(rampName, (NColors=...), (Flip=...), (FigNum=...))
%
% INPUTS:
%
%      rampName: the ramp's name (text, upper or lower case):
%          "redYellowGreen": red (low) through yellow to green (high),
%                            after ColorBrewer RdYlGn. Red against green
%                            is hard to tell apart for red-green
%                            colorblind viewers: give the numbers too
%                            (a colorbar).
%          "blue":           one blue hue, dark (low) to light (high).
%      Give "list" to get the names of all the ramps instead, as a string
%      array.
%
%      (OPTIONAL INPUTS, Name=Value)
%
%      NColors: how many colors (rows) to give. Default 256.
%
%      Flip: true to reverse the ramp, so the first color becomes the
%      last (for example "redYellowGreen" with Flip=true runs green to
%      red). Default false.
%
%      FigNum: a figure number to show the ramp in (a strip of colors with
%      a colorbar). The figure is cleared first. If empty ([], the
%      default), nothing is plotted. If set to -1, skips any input
%      checking or debugging, no figures will be generated, and sets up
%      code to maximize speed.
%
% OUTPUTS:
%
%      colorRamp: an NColors x 3 matrix of [R G B] colors, each from 0 to
%      1, lowest value first. (With rampName "list": a string array of the
%      ramp names.)
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:colorRamp:badRampName  rampName is not text, or not the
%                                      name of a ramp
%      plotRoad:colorRamp:badNColors   NColors is not a whole number of at
%                                      least 2
%      plotRoad:colorRamp:badFlip      Flip is not true or false
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%      colormap(fcn_plotRoad_colorRamp("redYellowGreen"));
%      greenToRed = fcn_plotRoad_colorRamp("redYellowGreen", Flip=true, NColors=64);
%
%      See the script:
%
%      script_test_fcn_plotRoad_colorRamp
%
%      for a full test suite.
%
% This function was written on 2026_12_18 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_plotRoad_colorRamp
%   % * First write (W021, piece P5 of
%   %   Documents/Documentation_PlotRoad_DriveOnMap.md): the speed colors
%   %   of VDClass's fcn_VD_plotDriveOnMap, made general; Flip gives the
%   %   green-to-red direction (Sean, 2026-12-18 00:34)

% TO-DO:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu
% - (none)


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
arguments
    rampName
    options.NColors = 256       % Number of colors to give
    options.Flip = false        % true: last color first
    options.FigNum = []         % Figure to plot into; [] for no plot, -1 for fast mode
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

% The anchor colors of every ramp, from the one list
rampAnchors = fcn_INTERNAL_rampAnchors;
rampNames = string(fieldnames(rampAnchors))';

if 0==flag_max_speed
    if flag_check_inputs == 1
        % The number of inputs is checked by the arguments block above

        % rampName: one piece of text, "list" or the name of a ramp (any
        % upper or lower case)
        if ~((ischar(rampName) && (isrow(rampName) || isempty(rampName))) || (isstring(rampName) && isscalar(rampName))) ...
                || ~any(strcmpi(string(rampName), ["list" rampNames]))
            error('plotRoad:colorRamp:badRampName', ...
                'rampName must be "list" or one of: %s.', strjoin(rampNames, ', '));
        end

        % NColors: a whole number, at least 2
        if ~isnumeric(options.NColors) || ~isscalar(options.NColors) || ~isreal(options.NColors) ...
                || isnan(options.NColors) || options.NColors<2 || options.NColors~=round(options.NColors) || isinf(options.NColors)
            error('plotRoad:colorRamp:badNColors', ...
                'NColors must be a whole number of at least 2.');
        end

        % Flip: true or false (1 or 0)
        if ~isscalar(options.Flip) || ~(islogical(options.Flip) || (isnumeric(options.Flip) && any(options.Flip==[0 1])))
            error('plotRoad:colorRamp:badFlip', ...
                'Flip must be true or false.');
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

if strcmpi(string(rampName), "list")
    % Only the names were asked for
    colorRamp = rampNames;
    flag_do_plots = 0;
else
    % The ramp's anchor colors (hex text, lowest value first), turned into
    % numbers from 0 to 1, then interpolated to NColors evenly spaced
    % colors
    thisName = rampNames(strcmpi(rampNames, string(rampName)));
    anchorHex = rampAnchors.(thisName);
    anchorRGB = zeros(numel(anchorHex),3);
    for ith_anchor = 1:numel(anchorHex)
        anchorRGB(ith_anchor,:) = sscanf(anchorHex{ith_anchor}(2:end), '%2x%2x%2x')'/255;
    end
    colorRamp = interp1(linspace(0,1,numel(anchorHex)), anchorRGB, linspace(0,1,options.NColors));

    if options.Flip
        colorRamp = flipud(colorRamp);
    end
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

    % A strip of the colors, lowest on the left, with a colorbar. Every
    % plotting call is given its handle
    figHandle = figure(figNum);
    clf(figHandle);
    axesHandle = axes('Parent',figHandle);
    image(axesHandle, reshape(colorRamp, 1, [], 3));
    set(axesHandle, 'YTick', [], 'XTick', [1 size(colorRamp,1)], 'XTickLabel', {'low','high'});
    colormap(axesHandle, colorRamp);
    colorbar(axesHandle, 'southoutside');
    flipText = '';
    if options.Flip
        flipText = ', flipped';
    end
    title(axesHandle, sprintf('Color ramp "%s"%s, %.0f colors', thisName, flipText, size(colorRamp,1)));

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

%% fcn_INTERNAL_rampAnchors
function rampAnchors = fcn_INTERNAL_rampAnchors
% EDIT HERE: the ramps, one field each, anchor colors as hex text, lowest
% value first. A new ramp is one new line here; the header's list of
% names is updated to match (the test checks the two agree).
rampAnchors = struct;
% Red-yellow-green, after ColorBrewer RdYlGn (the yellow made a little
% darker, so it shows on a white page)
rampAnchors.redYellowGreen = {'#d73027','#f46d43','#fdae61','#e6c229','#a6d96a','#66bd63','#1a9850'};
% One blue hue, dark to light (the steps of the dataviz reference palette)
rampAnchors.blue = {'#1757ac','#2370cd','#338ced','#6aabf1','#9dc8f7','#cce3fd'};
end % Ends fcn_INTERNAL_rampAnchors
