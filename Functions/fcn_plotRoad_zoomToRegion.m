function fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, zoomLevel, figNum, options)
%% fcn_plotRoad_zoomToRegion
%
% Zooms an existing geoaxes (current axes) to a predefined region (e.g.,
% Pendulum) for a given scenario (e.g., Test Track)
%
% FORMAT:
%
%      fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), FigNum=(figNum))
%
%      The older form, with figNum as the 4th input, still works and gives
%      the same result: fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%      zoomScenario: The scenario collection name, as a character array
%      (case and spaces are ignored).
%         Options include:
%            'TestTrack'
%
%      zoomRegion:   The specific region within the scenario, as a
%      character array (case and spaces are ignored):
%         Options include:
%           'bridge' - Bridge region at the test track
%           'pendulum' -  Large Impact Pendulum
%           'vegetationsiteone' - a location with lots of vegetation near side of road
%           'vegetationsitetwo' - another location with lots of vegetation near side of road
%           'nominalsite' - a very 'average' part of the track, a plain road area with no special features
%           'vehicledurabilitycourse' - northern durability course area
%           'crashtestcourse' - location near crash testing facilities
%           'vehiclehandlingarea' - the vehicle handling area%
%
% (OPTIONAL INPUTS)
%
%      zoomLevel:   (scalar) Map zoom level to apply to the target region.
%                    Defaults to 21 if omitted or [].
%
%      FigNum (Name=Value option; or figNum as the 4th input, the older
%                    form): (scalar) Figure number to target for plotting.
%                    If provided, the function will use the current axes
%                    from this figure and perform the zoom operation. If
%                    empty ([], the default), nothing is done. If set to
%                    -1, the function runs in "max speed" mode: input
%                    checks and debugging are disabled and no plots are
%                    produced. Give it in only one of the two forms:
%                    giving both is an error.
%
% OUTPUTS:
%
%      (none)
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:zoomToRegion:badZoomScenario  zoomScenario is not a
%                                             character array, or (when a
%                                             figure is given) not a known
%                                             scenario
%      plotRoad:zoomToRegion:badZoomRegion    zoomRegion is not a character
%                                             array, or (when a figure is
%                                             given) not a known region
%      plotRoad:zoomToRegion:figNumTwice      the figure number was given
%                                             both as the 4th input and as
%                                             FigNum=
%
% DEPENDENCIES:
%
%      (none)
%
%
% EXAMPLES:
% 
%   See script_test_fcn_plotRoad_zoomToRegion.m
%   for a full test suite.
% 
% This function was written on 2025_10_31 by Aneesh Batchu
% Questions or comments? abb6486@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2025_10_31 - Aneesh Batchu
% - Wrote this code originally
% 
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu
% - Listed out the string input options explicitly in header
% - Changed variable naming for consistency
%    % * figNum to figNum
%    % * zoom_level to zoomLevel
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added the "IVSG template: function v1.0" line, after a check of
%   % its layout against function template v1.0 (template v1.6 move,
%   % W012, D021)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025, D028, D029, D030):
%   % * Inputs are declared in an arguments block; FigNum= is a new
%   %   Name=Value option, and figNum as the 4th input still works
%   % * Input checks use MATLAB's own functions, each error with its own
%   %   ID (plotRoad:zoomToRegion:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster
%   % * The figure's current axes are used by handle (was gca)
%   % * An unknown scenario's error message names the scenario (it named
%   %   the region); unknown scenario and region errors now have IDs
%   % * No change to the zoom

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
% zoomScenario and zoomRegion are required, so MATLAB never reads them as
% option names; FigNum is the only Name=Value option.
arguments
    zoomScenario            % Scenario name, e.g. 'TestTrack'
    zoomRegion              % Region name, e.g. 'pendulum'
    zoomLevel = []          % Map zoom level; [] for the default, 21
    figNum = []             % Older form of FigNum, kept for existing calls
    options.FigNum = []     % Figure to zoom; [] for nothing, -1 for fast mode
end

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:zoomToRegion:figNumTwice', ...
            'Give the figure number either as the 4th input or as FigNum=, not both.');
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

        % Check the zoomScenario and zoomRegion inputs: character arrays
        % (a string such as "TestTrack" is not accepted, as before). The
        % checks are MATLAB's own, written out here (function template
        % v1.2)
        if ~ischar(zoomScenario)
            error('plotRoad:zoomToRegion:badZoomScenario', ...
                'zoomScenario must be a character array, such as ''TestTrack''.');
        end
        if ~ischar(zoomRegion)
            error('plotRoad:zoomToRegion:badZoomRegion', ...
                'zoomRegion must be a character array, such as ''pendulum''.');
        end
    end
end

% Does user want to specify zoomLevel?
if isempty(zoomLevel)
    zoomLevel = 21;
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
%
% Clean up the inputs: Lower case and Remove spaces
zoomScenario = lower(strrep(zoomScenario, ' ', ''));
zoomRegion   = lower(strrep(zoomRegion, ' ', ''));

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

    % The figure's current axes, by handle (was gca). If the figure has
    % no axes, ordinary axes are made, as gca did (setting a map center on
    % them then stops with MATLAB's error, as before)
    figHandle = figure(figNum);
    h_axis = get(figHandle,'CurrentAxes');
    if isempty(h_axis)
        h_axis = axes('Parent',figHandle);
    end


    switch zoomScenario % Scenario

        case{'testtrack'} % Scenario - Test Track

            switch zoomRegion

                case {'bridge'} % Bridge region at the test track

                    % Bridge
                    set(h_axis, 'MapCenter', [40.864162844376345 -77.837295866787045], 'ZoomLevel', zoomLevel);

                case {'pendulum'} 

                    % Large Impact Pendulum
                    set(h_axis, 'MapCenter', [40.864488410607457 -77.830725795805066], 'ZoomLevel', zoomLevel);

                case {'vegetationsiteone'}

                    % Vegetation Site One
                    set(h_axis, 'MapCenter', [40.865764389475238 -77.832054078189856], 'ZoomLevel', zoomLevel);


                case {'vegetationsitetwo'}

                    % Vegetation Site Two
                    set(h_axis, 'MapCenter', [40.864106290029248 -77.831221734372292], 'ZoomLevel', zoomLevel);

                case {'nominalsite'}

                    %  Nominal Site
                    set(h_axis, 'MapCenter', [40.865456805931245 -77.833832458903515], 'ZoomLevel', zoomLevel);

                case {'vehicledurabilitycourse'}
              

                    % Vehicle Durablity Course
                    set(h_axis, 'MapCenter', [40.865182810643333 -77.834382791104034], 'ZoomLevel', zoomLevel);


                case {'crashtestcourse'}
                    
                    % Crash Test Course
                    set(h_axis, 'MapCenter', [40.863280121802759 -77.832867343010662], 'ZoomLevel', zoomLevel);


                case {'vehiclehandlingarea'}

                    % Vehicle Handling Area
                    set(h_axis, 'MapCenter', [40.862841391967955 -77.834655820934302], 'ZoomLevel', zoomLevel);

                otherwise
                    error('plotRoad:zoomToRegion:badZoomRegion', ...
                        'Unrecognized test track region: %s',zoomRegion);

            end

        otherwise
            error('plotRoad:zoomToRegion:badZoomScenario', ...
                'Unrecognized scenario: %s',zoomScenario);
    end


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
