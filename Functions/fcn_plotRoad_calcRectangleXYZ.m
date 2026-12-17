function cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, yawAngle, centerOffsetLWH, figNum, options)
%fcn_plotRoad_calcRectangleXYZ  finds the XY(Z) corners of a rectangle
%
% FORMAT:
%
%       cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), FigNum=(figNum))
%
%      The older form, with figNum as the 5th input, still works and gives
%      the same result:
%      cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%      centerPointXYZ: a [1X3] or a [1X2] vector containing the [X Y Z]
%      coordinate or the [X Y] coordinate of the center of the rectangle
%
%      LWH: a [1X3] or [1x2] vector containing the [Length Width Height] or
%      the [Length Width] of the rectangle
%
%      (OPTIONAL INPUTS)
%
%      yawAngle: the angle of the rectagle relative to the Z-axis (yaw),
%      measured in radians
%
%      centerOffsetLWH: the offset of the rectangle's centerPointXYZ
%      relative to the rectangle's exact geometric center, as measured in a
%      coordinate system attached to the LWH directions. In LWH
%      coordinates, if the centerPointXYZ is at the origin, then the
%      rectangle's geometric center will be at centerOffsetLWH.
%
%      FigNum (Name=Value option; or figNum as the 5th input, the older
%      form): a figure number to plot results. The rectangle is added to
%      what is already in that figure. If empty ([], the default), nothing
%      is plotted. If set to -1, skips any input checking or debugging, no
%      figures will be generated, and sets up code to maximize speed. Give
%      it in only one of the two forms: giving both is an error.
%
% OUTPUTS:
%
%       cornersXYZ: the XYZ coordinates of the corner points of the
%       rectangle. Note: in 2D, the points are traced counterclockwise with
%       the first point repeated, so that the plot of the points is closed.
%       In XYZ coordinates, the points are ordered to cover the XY, YZ, XZ
%       planes, and then the negative planes. Points are ordered such that
%       they are always clockwise relative to each face such that the
%       normal vector out of the rectangle points outward, e.g.
%       counter-clockwise when "looking" at the face.
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:calcRectangleXYZ:badCenterPointXYZ  centerPointXYZ is not a
%                                    [1x2] or [1x3] numeric vector with no NaN
%      plotRoad:calcRectangleXYZ:badLWH  LWH is not a [1x2] or [1x3]
%                                    numeric vector with no NaN
%      plotRoad:calcRectangleXYZ:figNumTwice  the figure number was given
%                                    both as the 5th input and as FigNum=
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       See the script:
%
%       script_test_fcn_plotRoad_calcRectangleXYZ.m 
% 
%       for a full test suite
%
% This function was written on 2024_08_13 by S. Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
% 
% 2023_08_13 by S. Brennan, sbrennan@psu.edu
% - Start writing function by heavily modifying version from PlotTestTrack
% 
% 2025_11_01 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added the "IVSG template: function v1.0" line, after a check of
%   % its layout against function template v1.0 (template v1.6 move,
%   % W012, D021)
% - Added the debug exit print ("ENDING function"), which template v1.0
%   % has and this function lacked
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025, D028, D029, D030):
%   % * Inputs are declared in an arguments block; FigNum= is a new
%   %   Name=Value option, and figNum as the 5th input still works
%   % * Input checks use MATLAB's own functions, each error with its own
%   %   ID (plotRoad:calcRectangleXYZ:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster
%   % * Every plotting call is given the figure or axes handle
%   % * No change to the result or to what is plotted

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
arguments
    centerPointXYZ
    LWH
    yawAngle = []           % Yaw in radians; [] for the default, 0
    centerOffsetLWH = []    % Offset of the center; [] for the default, none
    figNum = []             % Older form of FigNum, kept for existing calls
    options.FigNum = []     % Figure to plot into; [] for no plot, -1 for fast mode
end

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:calcRectangleXYZ:figNumTwice', ...
            'Give the figure number either as the 5th input or as FigNum=, not both.');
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

        % Check the centerPointXYZ and LWH inputs: each one row of 2 or 3
        % numbers, with no NaN. The checks are MATLAB's own, written out
        % here: much faster than a general checking function, and no
        % library is needed (function template v1.2)
        if ~isnumeric(centerPointXYZ) || ~ismatrix(centerPointXYZ) || size(centerPointXYZ,1)~=1 ...
                || ~any(size(centerPointXYZ,2)==[2 3]) || any(isnan(centerPointXYZ))
            error('plotRoad:calcRectangleXYZ:badCenterPointXYZ', ...
                'centerPointXYZ must be a 1 x 2 [X Y] or 1 x 3 [X Y Z] vector of numbers, with no NaN.');
        end
        if ~isnumeric(LWH) || ~ismatrix(LWH) || size(LWH,1)~=1 ...
                || ~any(size(LWH,2)==[2 3]) || any(isnan(LWH))
            error('plotRoad:calcRectangleXYZ:badLWH', ...
                'LWH must be a 1 x 2 [Length Width] or 1 x 3 [Length Width Height] vector of numbers, with no NaN.');
        end
    end
end

% Check to see if user specifies yawAngle?
if isempty(yawAngle)
    yawAngle = 0; % default
end

% Check to see if user specifies centerOffsetLWH?
if isempty(centerOffsetLWH)
    centerOffsetLWH = 0*centerPointXYZ; % default
end

% Check to see if user specifies figNum?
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

%% Write main code for plotting
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if 2==length(centerPointXYZ(1,:))
    initial_square = [0 0; 1 0; 1 1; 0 1; 0 0];
    shifted_initial_square = initial_square - 1/2*ones(length(initial_square(:,1)),2); 
    initial_rectangle = shifted_initial_square*diag(LWH);
    rotated_rectangle = (initial_rectangle + centerOffsetLWH)*[cos(yawAngle) sin(yawAngle); -sin(yawAngle) cos(yawAngle)];
    cornersXYZ =  centerPointXYZ + rotated_rectangle;
elseif 3==length(centerPointXYZ(1,:))
    % Construct the plane rotation point sequences in each of the planes
    XY0_plane = [0 0 0; 0 1 0; 1 1 0; 1 0 0; 0 0 0];
    YZ0_plane = [0 0 0; 0 0 1; 0 1 1; 0 1 0; 0 0 0];
    XZ0_plane = [0 0 0; 1 0 0; 1 0 1; 0 0 1; 0 0 0];
    XY1_plane = [0 0 1; 1 0 1; 1 1 1; 0 1 1; 0 0 1];
    YZ1_plane = [1 0 1; 1 0 0; 1 1 0; 1 1 1; 1 0 1];
    XZ1_plane = [1 1 1; 0 1 1; 0 1 0; 1 1 0; 1 1 1];

    % Create the initial square
    initial_square = [...
        XY0_plane; 
        YZ0_plane; 
        XZ0_plane; 
        XY1_plane; 
        YZ1_plane; 
        XZ1_plane]; 
    shifted_initial_square = initial_square - 1/2*ones(length(initial_square(:,1)),3); 
    initial_rectangle = shifted_initial_square*diag(LWH);
    rotated_rectangle = (initial_rectangle + centerOffsetLWH)*[cos(yawAngle) sin(yawAngle) 0; -sin(yawAngle) cos(yawAngle) 0; 0 0 1];
    cornersXYZ =  centerPointXYZ + rotated_rectangle;
else
    % Reached only in fast mode (FigNum=-1), where the input checks above
    % are skipped
    error('plotRoad:calcRectangleXYZ:badCenterPointXYZ', ...
        'Unknown centerPointXYZ dimension. Expecting a 1x2 or 1x3 vector.');
end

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

% Plot rectangle in LLA
if flag_do_plots == 1
    % check whether the figure already has data
    figHandle = figure(figNum);
    flag_rescale_axis = 0;
    if isempty(get(figHandle,'Children'))
        flag_rescale_axis = 1;
    end

    % Plot into the figure's current axes (so the plot adds to what is
    % there, as before), or make axes if it has none. Every plotting call
    % below is given this handle, so nothing can land in another figure
    axesHandle = get(figHandle,'CurrentAxes');
    if isempty(axesHandle)
        axesHandle = axes('Parent',figHandle);
    end

    hold(axesHandle,'on');
    grid(axesHandle,'on');
    axis(axesHandle,'equal');

    xlabel(axesHandle,'X [m]');
    ylabel(axesHandle,'Y [m]');

    % Do plot
    if 2==length(centerPointXYZ(1,:))
        plot(axesHandle,cornersXYZ(:,1), cornersXYZ(:,2),'b.-');

    elseif 3==length(centerPointXYZ(1,:))
        plot3(axesHandle,cornersXYZ(:,1), cornersXYZ(:,2), cornersXYZ(:,3), 'b.-');
        zlabel(axesHandle,'Z [m]');
        view(axesHandle,3);
    end


    % Make axis slightly larger?
    if flag_rescale_axis
        temp = axis(axesHandle);
        %     temp = [min(points(:,1)) max(points(:,1)) min(points(:,2)) max(points(:,2))];
        axis_range_x = temp(2)-temp(1);
        axis_range_y = temp(4)-temp(3);
        percent_larger = 0.3;
        axis(axesHandle,[temp(1)-percent_larger*axis_range_x, temp(2)+percent_larger*axis_range_x,  temp(3)-percent_larger*axis_range_y, temp(4)+percent_larger*axis_range_y]);
    end

end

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



