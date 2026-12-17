function [leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, projectionDistance, figNum, options)
%fcn_plotRoad_calcLaneBoundaries  calculates left and right lane
%boundaries by projecting a fixed distance from XYdata
%
% FORMAT:
%
%      [leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), FigNum=(figNum))
%
%      The older form, with figNum as the 3rd input, still works and gives
%      the same result:
%      [leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%
%      XYdata: the lane center data as an [Nx2] vector. NaN values are
%      allowed.
%
%      (OPTIONAL INPUTS)
%
%      projectionDistance: [1x1] scalar representing the distance in meters
%      to project to the left and right. If set as a [1x2] input, then
%      projects to the left and right as:
%
%         [leftProjectionDistance  rightProjectionDistance]
%
%      Note: right projection distances are typically negative, keeping
%      with positive transverse distances being to the left, to follow the
%      right-hand-rule of cross products. If left empty, a distance is used
%      in meters that is equivalent to producing a standard 12-foot lane,
%      e.g. 6 ft to either side.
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
%      leftLaneBoundary_XY, rightLaneBoundary_XY: [Nx2] vectors of the
%      left and right boundaries where each row contains [X Y] data.
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:calcLaneBoundaries:badXYdata    XYdata is not an [Nx2]
%                                     numeric matrix
%      plotRoad:calcLaneBoundaries:figNumTwice  the figure number was given
%                                     both as the 3rd input and as FigNum=
%
% DEPENDENCIES:
%
%      fcn_plotRoad_plotTraceXY (only when a figure is plotted)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_plotRoad_calcLaneBoundaries
%
% This function was written on 2024_08_16 by S. Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
% 
% 2024_08_16 S. Brennan
% - Started writing function from fcn_PlotTestTrack similar function
% 
% 2025_07_15 by S. Brennan
% - Removed call to geometry library to calculate ortho vectors
% 
% 2025_11_01 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
% 
% 2025_11_06 - Aneesh Batchu
% - Modified debug options to handle NaNs in the inputs
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Header: DEPENDENCIES no longer lists fcn_geometry_calcOrthogonalVector
%   (not called since 2025_07_15); it lists the input checker (W011, H2)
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
%   %   ID (plotRoad:calcLaneBoundaries:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster
%   % * Every plotting call is given the figure or axes handle
%   % * No change to the results or to what is plotted

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
arguments
    XYdata
    projectionDistance = [] % [] for a standard 12-foot lane
    figNum = []             % Older form of FigNum, kept for existing calls
    options.FigNum = []     % Figure to plot into; [] for no plot, -1 for fast mode
end

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:calcLaneBoundaries:figNumTwice', ...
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

        % Check the XYdata input: numbers in exactly 2 columns, at least
        % one row. NaN is allowed. The checks are MATLAB's own, written out
        % here: much faster than a general checking function, and no
        % library is needed (function template v1.2)
        if ~isnumeric(XYdata) || ~ismatrix(XYdata) || size(XYdata,2)~=2 || size(XYdata,1)<1
            error('plotRoad:calcLaneBoundaries:badXYdata', ...
                'XYdata must be an N x 2 numeric matrix of [X Y] points, with N of at least 1.');
        end

    end
end


% Does user want to specify projectionDistance?
if isempty(projectionDistance)
    projectionDistance = (12/2)/3.281; % 12 feet is standard lane width, and there are 3.281 feet in a meter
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

% Calculate lane locations of left and right side lanes
% Method: calculate perpendicular vector, project positive and negative
% distances
tangential_vectors = diff(XYdata,1,1);

% Repeat the last vector to make tangential vectors same length as input
% data
tangential_vectors = [tangential_vectors; tangential_vectors(end,:)];
magTangentialVectors = sum(tangential_vectors.^2,2).^0.5;
unitTangentialVectors = tangential_vectors./magTangentialVectors;

% Find the normal vectors
unit_orthogonal_vectors = unitTangentialVectors*[0 1; -1 0];

% Find the left and right lanes. Left is positive in the orthogonal
% direction.
if length(projectionDistance)==1
    projectionDistance(1,2) = -1*projectionDistance(1,1);
end
leftLaneBoundary_XY  = XYdata + unit_orthogonal_vectors*projectionDistance(1,1);
rightLaneBoundary_XY = XYdata + unit_orthogonal_vectors*projectionDistance(1,2);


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

    % Clear the figure and make its axes. The plots below go in by the
    % figure number to PlotRoad's own plot function, which plots into these
    % axes (the figure's current ones), so nothing can land in another
    % figure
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



