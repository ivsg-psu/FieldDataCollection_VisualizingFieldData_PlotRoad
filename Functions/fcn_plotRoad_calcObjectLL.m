function objectLL = fcn_plotRoad_calcObjectLL(objectXY, anchorLL, heading, options)
%fcn_plotRoad_calcObjectLL    places an outline measured in an object's own frame onto latitude and longitude
%
% Objects such as a vehicle or a building are easy to measure in their own
% frame (meters, from a corner or a center), but their true latitude and
% longitude are hard to know. Given one known point of the object (its
% anchor) and the direction it faces, this function turns the measured
% outline into latitude and longitude, ready for a map (geoplot,
% fcn_plotRoad_plotLL, fcn_plotRoad_plotObjectLL).
%
% How: the outline is turned by the heading, then converted to latitude
% and longitude about the object's OWN anchor (GPSClass, fcn_GPS_enu2lla).
% Because the flat frame used is the one touching the Earth at the object
% itself, the error depends only on the object's size, not on how far it is
% from any other reference point (sub-millimeter for a car; see the test
% script, TEST case 20002).
%
% FORMAT:
%
%      objectLL = fcn_plotRoad_calcObjectLL(objectXY, anchorLL, (heading), (FigNum=...))
%
% INPUTS:
%
%      objectXY: an [Mx2] list of [x y] points of the outline, in meters,
%      in the object's own frame: x forward, y to the left, the anchor at
%      [0 0]. Separate parts (a body and its wheels, a building and its
%      wings) are separated by a row of NaN; to close a part, repeat its
%      first point.
%
%      anchorLL: [latitude longitude] or [latitude longitude altitude] of
%      the object's [0 0] point, degrees (altitude in meters, default 0).
%
%      (OPTIONAL INPUTS)
%
%      heading: the direction the object's x axis faces, in radians,
%      counterclockwise from East (the usual ENU yaw: 0 faces East, pi/2
%      faces North). Default 0.
%
%      FigNum (Name=Value option): a figure number to plot the result on a
%      map. If empty ([], the default), nothing is plotted. If set to -1,
%      skips any input checking or debugging, no figures will be
%      generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      objectLL: an [Mx2] list of [latitude longitude], one row per row of
%      objectXY, NaN rows kept in place.
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:calcObjectLL:badObjectXY  objectXY is not an [Mx2] numeric
%                                         list
%      plotRoad:calcObjectLL:badAnchorLL  anchorLL is not [lat lon] or
%                                         [lat lon alt] with no NaN
%      plotRoad:calcObjectLL:badHeading   heading is not one number
%
% DEPENDENCIES:
%
%      fcn_GPS_enu2lla (GPSClass)
%      fcn_plotRoad_plotLL (only when plotting)
%
% EXAMPLES:
%
%      % A 4.5 m by 1.8 m box, its anchor at its center, facing North
%      boxXY = [2.25 0.9; -2.25 0.9; -2.25 -0.9; 2.25 -0.9; 2.25 0.9];
%      boxLL = fcn_plotRoad_calcObjectLL(boxXY, [40.8637 -77.8359], pi/2);
%
%      See the script:
%
%      script_test_fcn_plotRoad_calcObjectLL
%
%      for a full test suite.
%
% This function was written on 2026_12_18 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_plotRoad_calcObjectLL
%   % * First write (W021, piece P3 of
%   %   Documents/Documentation_PlotRoad_DriveOnMap.md, section 9): Sean,
%   %   2026-12-18 00:34, "It's fairly easy to get engineering measurements
%   %   of objects ... But it'll be virtually impossible to figure out what
%   %   the true latitude and longitude values are"

% TO-DO:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu
% - (none)


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
arguments
    objectXY
    anchorLL
    heading = 0                 % Radians, counterclockwise from East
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

if 0==flag_max_speed
    if flag_check_inputs == 1
        % The number of inputs is checked by the arguments block above

        % objectXY: numbers in exactly 2 columns, at least one row (NaN rows
        % allowed: they separate parts)
        if ~isnumeric(objectXY) || ~ismatrix(objectXY) || size(objectXY,2)~=2 || size(objectXY,1)<1
            error('plotRoad:calcObjectLL:badObjectXY', ...
                'objectXY must be an M x 2 numeric list of [x y] points in meters.');
        end

        % anchorLL: 2 or 3 numbers, none NaN
        if ~isnumeric(anchorLL) || ~any(numel(anchorLL)==[2 3]) || any(~isfinite(anchorLL))
            error('plotRoad:calcObjectLL:badAnchorLL', ...
                'anchorLL must be [latitude longitude] or [latitude longitude altitude], with no NaN.');
        end

        % heading: one number
        if ~isnumeric(heading) || ~isscalar(heading) || ~isfinite(heading)
            error('plotRoad:calcObjectLL:badHeading', ...
                'heading must be one number, in radians counterclockwise from East.');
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

% The anchor as [lat lon alt], altitude 0 if not given
referenceLLA = [reshape(anchorLL(1:2),1,2) 0];
if numel(anchorLL)==3
    referenceLLA(3) = anchorLL(3);
end

% Turn the outline by the heading: x forward, y left becomes East, North
rotation = [cos(heading) -sin(heading); sin(heading) cos(heading)];
objectEN = (rotation*objectXY')';

% Convert about the object's own anchor. GPSClass takes no NaN rows, so
% only the real points are converted and the NaN rows put back after
objectLL = nan(size(objectXY,1),2);
realRows = all(~isnan(objectEN),2);
if any(realRows)
    objectLLA = fcn_GPS_enu2lla([objectEN(realRows,:) zeros(sum(realRows),1)], referenceLLA);
    objectLL(realRows,:) = objectLLA(:,1:2);
end

%% Plot the results (for debugging)?
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   _____       _
%  |  __ \     | |
%  | |  | | ___| |__  _   _  __ _
%  | |  | |/ _ \ '_ \| | | |/ _` |
%  | |__| |  __/ |_) | |_| | (_| |
%  |_____|_| |_| .__/ \__,_|\__, |
%                            __/ |
%                           |___/
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

if flag_do_plots

    % The outline on a map, the anchor as a dot. plotLL sets the figure up
    % as a map; the map axes are then named in every call
    h_outline = fcn_plotRoad_plotLL(objectLL, [0 0 1], FigNum=figNum);
    mapAxes = h_outline.Parent;
    h_outline.LineWidth = 2;
    geoplot(mapAxes, referenceLLA(1), referenceLLA(2), 'r.', 'MarkerSize', 20);
    padMeters = max(5, 0.3*max(max(objectXY,[],1) - min(objectXY,[],1)));   % (not range(): that needs a toolbox)
    padLat = padMeters/111320;
    padLon = padMeters/(111320*cosd(referenceLLA(1)));
    geolimits(mapAxes, [min(objectLL(:,1))-padLat max(objectLL(:,1))+padLat], [min(objectLL(:,2))-padLon max(objectLL(:,2))+padLon]);
    title(mapAxes, sprintf('Object placed at its anchor (red), heading %.1f deg from East', heading*180/pi));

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
