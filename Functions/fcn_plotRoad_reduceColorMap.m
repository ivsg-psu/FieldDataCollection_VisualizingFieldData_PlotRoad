function reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, figNum, options)
%fcn_plotRoad_reduceColorMap    produces a reduced colorMap matrix
%
% This function creates a reduced-sized colorMap matrix from a given
% colorMap matrix and a user-input number of colors to keep. The method of
% reduction is to create an evenly divided list of numbers from 1:M, and
% divide it into Ncolors of numbers, then round to the nearest integer.
% This integer defines which color to use in the reduced colormap. The
% first color of the input colorMap is always preserved.
%
% NOTE: if the number of colors requested is larger than the original
% colormap, the colormap is streteched but NOT resampled so that the number
% of colors requested is always equal to the input Ncolors.
%
% FORMAT:
%
%      reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, FigNum=(figNum))
%
%      The older form, with figNum as the 3rd input, still works and gives
%      the same result:
%      reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%      colorMapMatrix: an [Mx3] matrix of colors defining a color map. Typically,
%      M is 256 in standard MATLAB colormaps.
%
%      Ncolors: an integer value of N denoting the number of colors to
%      keep.
%
%      (OPTIONAL INPUTS)
%
%      FigNum (Name=Value option; or figNum as the 3rd input, the older
%      form): a figure number to plot results. The figure is cleared and
%      shows the original and the reduced colormap side by side. If empty
%      ([], the default), nothing is plotted. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed. Give it in only one of the two forms:
%      giving both is an error.
%
% OUTPUTS:
%
%      reducedColorMap: the reduced colormap
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:reduceColorMap:badColorMapMatrix  colorMapMatrix is not
%                                                 an [Mx3] numeric matrix
%      plotRoad:reduceColorMap:figNumTwice        the figure number was
%                                                 given both as the 3rd
%                                                 input and as FigNum=
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       See the script:
%
%       script_test_fcn_plotRoad_reduceColorMap
%
%       for a full test suite.
%
% This function was written on 2024_08_19 by Sean Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
% 
% 2024_08_19 - Sean Brennan
% - Created function by copying out of load script in Geometry library
% 
% 2025_11_01 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
% 
% 2025_11_06 - Aneesh Batchu
% - Modified debug options to handle NaNs in the inputs
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added the "IVSG template: function v1.0" line, after a check of
%   % its layout against function template v1.0 (template v1.6 move,
%   % W012, D021)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025, D028, D029, D030):
%   % * Inputs are declared in an arguments block; FigNum= is a new
%   %   Name=Value option, and figNum as the 3rd input still works
%   % * Input checks use MATLAB's own functions, each error with its own
%   %   ID (plotRoad:reduceColorMap:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster
%   % * Every plotting call is given the figure or axes handle (gca and
%   %   the bare subplot calls are gone)
%   % * No change to the result or to what is plotted

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
arguments
    colorMapMatrix
    Ncolors
    figNum = []             % Older form of FigNum, kept for existing calls
    options.FigNum = []     % Figure to plot into; [] for no plot, -1 for fast mode
end

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:reduceColorMap:figNumTwice', ...
            'Give the figure number either as the 3rd input or as FigNum=, not both.');
    end
    figNum = options.FigNum;
end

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

        % Check the colorMapMatrix input: numbers in exactly 3 columns
        % (red, green, blue), at least one row. NaN is not refused, as
        % before. Ncolors is not checked, as before. The checks are
        % MATLAB's own, written out here: much faster than a general
        % checking function, and no library is needed (function template
        % v1.2)
        if ~isnumeric(colorMapMatrix) || ~ismatrix(colorMapMatrix) || size(colorMapMatrix,2)~=3 || size(colorMapMatrix,1)<1
            error('plotRoad:reduceColorMap:badColorMapMatrix', ...
                'colorMapMatrix must be an M x 3 numeric matrix of [R G B] colors, with M of at least 1.');
        end
    end
end


% Does user want to specify figNum?
flag_do_plots = 0;
if (0==flag_max_speed) && ~isempty(figNum)
    flag_do_plots = 1;
end

%% Solve for the Maxs and Mins
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

Mcolors = length(colorMapMatrix(:,1));
newIndicies = round(linspace(1,Mcolors,Ncolors));
reducedColorMap = colorMapMatrix(newIndicies,:);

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

    % Clear the figure, then make the two axes side by side. Every
    % plotting call below is given its axes handle, so nothing can land
    % in another figure. (The old code's "hold on" made a full-figure axes
    % that the first subplot then replaced, so it is left out.)
    figHandle = figure(figNum);
    clf(figHandle);

    leftAxes = subplot(1,2,1,'Parent',figHandle);
    surf(leftAxes,peaks)
    colormap(leftAxes, colorMapMatrix);
    colorbar(leftAxes)
    title(leftAxes,sprintf('Original colors, M = %.0f', Mcolors));

    rightAxes = subplot(1,2,2,'Parent',figHandle);
    surf(rightAxes,peaks)
    colormap(rightAxes, reducedColorMap);
    colorbar(rightAxes)
    title(rightAxes,sprintf('Reduced colors, N = %.0f', Ncolors));
    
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§



