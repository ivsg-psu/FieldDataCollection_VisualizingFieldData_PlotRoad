function boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, figNum, options)
%fcn_plotRoad_calcLaneBoundingBox  generates polyshape bounding box of lane
%
% The polyshape bounding box is created by using the right boundary and
% left boundary to enclose a polyshape region. The enclosure is created
% such that it starts on the right boundary, proceeds forward, and then is
% reversed in the negative left boundary direction. Thus, the normal
% projection in the z-direction is positive.
%
% FORMAT:
%
%      boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, FigNum=(figNum))
%
%      The older form, with figNum as the 3rd input, still works and gives
%      the same result:
%      boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%
%      leftLaneBoundary_XY: [Nx2] vectors of the left boundary where each
%      row contains [X Y] data. No NaN values.
%
%      rightLaneBoundary_XY: [Nx2] vectors of the right boundary where each
%      row contains [X Y] data. No NaN values.
%
%      (OPTIONAL INPUTS)
%
%      FigNum (Name=Value option; or figNum as the 3rd input, the older
%      form): a figure number to plot results. If empty ([], the default),
%      nothing is plotted. If set to -1, skips any input checking or
%      debugging, no figures will be generated, and sets up code to
%      maximize speed. Give it in only one of the two forms: giving both is
%      an error.
%
% OUTPUTS:
%
%      boundingBoxPolyshape: the polyshape bounding box result
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:calcLaneBoundingBox:badLeftLaneBoundary   leftLaneBoundary_XY
%                                     is not an [Nx2] numeric matrix without NaN
%      plotRoad:calcLaneBoundingBox:badRightLaneBoundary  rightLaneBoundary_XY
%                                     is not an [Nx2] numeric matrix without NaN
%      plotRoad:calcLaneBoundingBox:figNumTwice  the figure number was
%                                     given both as the 3rd input and as FigNum=
%
% DEPENDENCIES:
%
%      fcn_plotRoad_plotTraceXY (only when a figure is plotted)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_plotRoad_calcLaneBoundingBox
%
% This function was written on 2024_08_16 by S. Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
% 
% 2024_08_16 S. Brennan
% - Started writing function from fcn_PlotTestTrack similar function
% 
% 2025_10_31 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
%
% 2026_12_09 - S. Brennan, drafted with Claude
% - Removed a leftover "projectionDistance" input that read the first
%   optional input; a call with only the two required inputs errored (A1)
% - Input-count check now needs both boundaries: narginchk(2,...) (A2)
% - Header: output is named boundingBoxPolyshape, as in the code; the
%   dependency list names the functions actually called (H1)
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
%   %   ID (plotRoad:calcLaneBoundingBox:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster. A call with
%   %   one input now stops with MATLAB's "Not enough input arguments"
%   %   (from the arguments block) instead of narginchk's error
%   % * Every plotting call is given the figure or axes handle
%   % * No change to the result or to what is plotted

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
arguments
    leftLaneBoundary_XY
    rightLaneBoundary_XY
    figNum = []             % Older form of FigNum, kept for existing calls
    options.FigNum = []     % Figure to plot into; [] for no plot, -1 for fast mode
end

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:calcLaneBoundingBox:figNumTwice', ...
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
    debug_figNum = 999978;
else
    debug_figNum = [];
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

if 0 == flag_max_speed
    if flag_check_inputs == 1
        % The number of inputs is checked by the arguments block above

        % Check each boundary: numbers in exactly 2 columns, at least one
        % row, no NaN. The checks are MATLAB's own, written out here: much
        % faster than a general checking function, and no library is
        % needed (function template v1.2)
        if ~isnumeric(leftLaneBoundary_XY) || ~ismatrix(leftLaneBoundary_XY) || size(leftLaneBoundary_XY,2)~=2 ...
                || size(leftLaneBoundary_XY,1)<1 || any(isnan(leftLaneBoundary_XY),'all')
            error('plotRoad:calcLaneBoundingBox:badLeftLaneBoundary', ...
                'leftLaneBoundary_XY must be an N x 2 numeric matrix of [X Y] points, with N of at least 1 and no NaN.');
        end
        if ~isnumeric(rightLaneBoundary_XY) || ~ismatrix(rightLaneBoundary_XY) || size(rightLaneBoundary_XY,2)~=2 ...
                || size(rightLaneBoundary_XY,1)<1 || any(isnan(rightLaneBoundary_XY),'all')
            error('plotRoad:calcLaneBoundingBox:badRightLaneBoundary', ...
                'rightLaneBoundary_XY must be an N x 2 numeric matrix of [X Y] points, with N of at least 1 and no NaN.');
        end

    end
end


% Does user want to specify figNum?
flag_do_plots = 0;
if (0==flag_max_speed) && ~isempty(figNum)
    flag_do_plots = 1;
end

% Setup figures if there is debugging
if flag_do_debug
    fig_debug = 9999;
else
    fig_debug = []; %#ok<*NASGU>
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

boundaryXY = [rightLaneBoundary_XY; flipud(leftLaneBoundary_XY)]; %  ; ENU_rightSide(1,:)];
boundaryXY_noRepeats = unique(boundaryXY,'rows','stable');

% Create the polyshape, and turn on warning tracking in case this throws
% errors - as it often does
warning('on','backtrace');
boundingBoxPolyshape = polyshape(boundaryXY_noRepeats(:,1),boundaryXY_noRepeats(:,2),'Simplify',false,'KeepCollinearPoints',true);


%% Any debugging?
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

if flag_do_plots == 1

    % Clear the figure and make its axes. Every plotting call below is
    % given this handle (or the figure number, for PlotRoad's own plot
    % functions, which then plot into these axes, the figure's current
    % ones), so nothing can land in another figure
    figHandle = figure(figNum);
    clf(figHandle);
    axesHandle = axes('Parent',figHandle);
    hold(axesHandle,'on');


    clear plotFormat
    plotFormat.Marker = '.';
    plotFormat.MarkerSize = 10;
    plotFormat.LineStyle = 'none';
    plotFormat.LineWidth = 5;

    flag_plot_headers_and_tailers = 0;

    % Create an empty plot in ENU format
    plotFormat.Color = [1 0 0];
    fcn_plotRoad_plotTraceXY([nan nan], (plotFormat), (flag_plot_headers_and_tailers), (figNum));

    % Bounding box in green
    plot(axesHandle,boundingBoxPolyshape,'FaceColor',[0 1 0],'EdgeColor',[0 1 0],'Linewidth',3);

    % Right is red
    plotFormat.Color = [1 0 0];
    fcn_plotRoad_plotTraceXY(rightLaneBoundary_XY, (plotFormat), (flag_plot_headers_and_tailers), (figNum));

    % Left is blue
    plotFormat.Color = [0 0 1];
    fcn_plotRoad_plotTraceXY(leftLaneBoundary_XY, (plotFormat), (flag_plot_headers_and_tailers), (figNum));

end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end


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



