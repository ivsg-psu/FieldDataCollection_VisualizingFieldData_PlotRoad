function [leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, varargin)
%fcn_plotRoad_calcLaneBoundaries  calculates left and right lane
%boundaries by projecting a fixed distance from XYdata
%
% FORMAT:
%
%      [leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), (figNum))
%
% INPUTS:
%
%
%      XYdata: the lane center data as an [Nx2] vector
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
%      figNum: a figure number to plot results. If set to -1, skips any
%      input checking or debugging, no figures will be generated, and sets
%      up code to maximize speed.
%
% OUTPUTS:
%
%      leftLaneBoundary_XY, rightLaneBoundary_XY: [Nx2] vectors of the
%      left and right boundaries where each row contains [X Y] data.
%
% DEPENDENCIES:
%
%      fcn_DebugTools_checkInputsToFunctions
%      fcn_plotRoad_plotTraceXY
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_plotRoad_calcLaneBoundaries
%
% This function was written on 2024_08_16 by S. Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.0 (2026-11-29)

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

% TO-DO:
% 
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figNum variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
MAX_NARGIN = 3; % The largest Number of argument inputs to the function
flag_max_speed = 0;
if (nargin==MAX_NARGIN && isequal(varargin{end},-1))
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
        % Are there the right number of inputs?
        narginchk(1,MAX_NARGIN);

        % Check the XYdata input
        fcn_DebugTools_checkInputsToFunctions(...
            XYdata, '2column_of_mixed');

    end
end


% Does user want to specify projectionDistance?
projectionDistance = (12/2)/3.281; % 12 feet is standard lane width, and there are 3.281 feet in a meter
if (2 <= nargin)
    temp = varargin{1};
    if ~isempty(temp)
        projectionDistance = temp;
    end
end

% Does user want to specify figNum?
flag_do_plots = 0;
figNum = []; % Initialize the figure number to be empty
if (0==flag_max_speed) && (3 <= nargin)
    temp = varargin{end};
    if ~isempty(temp)
        figNum = temp;
        flag_do_plots = 1;
    end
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

    figure(figNum);
    clf;
    hold on;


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



