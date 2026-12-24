function [LLA_trace, ENU_trace, STH_trace]  = fcn_plotRoad_plotTraces(...
    Trace_coordinates, input_coordinates_type, plotFormat, reference_unit_tangent_vector, ...
    flag_plot_headers_and_tailers, LLA_figNum, ENU_figNum, STH_figNum)
%fcn_plotRoad_plotTraces   plots traces in LLA, ENU, and/or STH coords given one of three formats,
% returning all formats
%
% FORMAT:
%
%       [LLA_trace, ENU_trace, STH_trace]  = fcn_plotRoad_plotTraces(...
%          Trace_coordinates, input_coordinates_type,...
%          (plotFormat),...
%          (reference_unit_tangent_vector),...
%          (flag_plot_headers_and_tailers),...
%          (LLA_figNum), (ENU_figNum), (STH_figNum));
%
% INPUTS:
%
%       Trace_coordinates: a matrix of Nx2 or Nx3 containing the LLA or ENU
%       or STH coordinates of the trace that is to be plotted
%
%       input_coordinates_type: a string stating the type of
%       Trace_coordinates that have been the input. String can be "LLA" or
%       "ENU" or "STH".
%
%      (OPTIONAL INPUTS)
%
%      plotFormat: one of the following:
%      
%          * a format string, e.g. 'b-', that dictates the plot style
%          * a [1x3] color vector specifying the RGB ratios from 0 to 1
%          * a structure whose subfields for the plot properties to change, for example:
%            plotFormat.LineWideth = 3;
%            plotFormat.MarkerSize = 10;
%            plotFormat.Color = [1 0.5 0.5];
%            A full list of properties can be found by examining the plot
%            handle, for example: h_plot = plot(1:10); get(h_plot)
%
%       reference_unit_tangent_vector: the reference vector for the STH
%       coordinate frame to use for STH plotting
%
%       flag_plot_headers_and_tailers: set to 1 to plot the head/tail of
%       the trace (default), and 0 to just plot the entire trace alone
%
%       LLA_figNum: a figure number for the LLA plot
%
%       ENU_figNum: a figure number for the ENU plot
%
%       STH_figNum: a figure number for the STH plot. If set to -1 (with
%       all 8 inputs given), skips any input checking or debugging,
%       nothing is plotted, and only the outputs are computed (fast mode).
%
%       Only the plots given a figure number are made. If LLA_figNum,
%       ENU_figNum and STH_figNum are all empty or left out, nothing is
%       plotted, and only the outputs are computed.
%
%       This function has no FigNum= option: it takes three figure
%       numbers, one per plot, so a single FigNum would not say which plot
%       it means (W025). All inputs stay positional, as before.
%
% OUTPUTS:
%
%       LLA_trace: an Nx2 or Nx3 output of the LLA values
%       ENU_trace: an Nx2 or Nx3 output of the ENU values
%       STH_trace: an Nx2 or Nx3 output of the STH values
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:plotTraces:badTraceCoordinates     Trace_coordinates is not
%                                                  an [Nx2] or [Nx3]
%                                                  numeric matrix
%      plotRoad:plotTraces:badInputCoordinatesType input_coordinates_type
%                                                  is not "LLA", "ENU" or
%                                                  "STH" (was
%                                                  fcn_plotRoad_plotTraces:unknownCoordinateType
%                                                  before 2026_12_17)
%
% DEPENDENCIES:
%
%      fcn_DebugTools_breakArrayByNans
%      GPS class (GPSClass library): WGSLLA2ENU, ENU2WGSLLA
%      fcn_plotRoad_plotTraceLL
%      fcn_plotRoad_plotTraceXY
%
% EXAMPLES:
%
%       See the script:
%
%       script_test_fcn_plotRoad_plotTraces
%
%       test suite.
%
% This function was written on 2024_03_23 by V. Wagh
% Questions or comments? vbw5054@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
% 
% 2024_03_23 by V. Wagh
% - Start writing function from fcn_LoadWZ_plotTrace
% 
% 2024_03_28 by V.Wagh
% - Added warning to ask user for unit vector for STH coordinates
% - Changed the name of the function and the script
% 
% 2024_08_14 by Sean Brennan, sbrennan@psu.edu
% - Changed the argument input to allow variable plot styles
% - Fixed the argument listing in the header comments (wrong order?!)
% - Fixed where reference_unit_tangent_vector was not set correctly
% - Fixed bug where figure number inputs are set wrong
% - Fixed dependencies on plotTraceLL and plotTraceXY
% - Fixed bug where STH unit vectors never plotting
% 
% 2025_11_01 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
% 
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu
% - Deprecated fcn_plotRoad_breakArrayByNans
%    % * changed to fcn_DebugTools_breakArrayByNans
% 
% 2025_11_06 - Aneesh Batchu
% - Modified debug options to handle NaNs in the inputs
%
% 2026_02_22 by Sean Brennan, sbrennan@psu.edu
% - In fcn_plotRoad_plotTraces
%   % * Fixed header formatting
%   % * Fixed incorrect output listing
%   % * Fixed bug where LLA data output trace is a cell type, not matrix,
%   %   % for ENU inputs
%   % * Fixed bug where STH data output is missing height column
%
% 2026_02_23 by Sean Brennan, sbrennan@psu.edu
% - In fcn_plotRoad_plotTraces
%   % * Fixed bug where NaN separated values are not passed out correctly
%
% 2026_12_09 by S. Brennan, drafted with Claude
% - In fcn_plotRoad_plotTraces
%   % * input_coordinates_type may be given in any case ('enu'); an unknown
%   %   % type now gives a clear error. Before, it stopped with
%   %   % "Unrecognized ... LLA_positions_cell_array" (A5)
%   % * Fast mode (last input = -1) no longer plots; before, it passed -1
%   %   % on as a figure number and stopped with an error (A6, fast part)
%   % * Internal convertSTtoXY and convertENUtoSTH: input checks run in
%   %   % normal mode, not only in fast mode; one figure-number block
%   %   % instead of two; fast mode tests nargin==3, not 12 (A7, A8)
%   % * Comments: [1 0 1] is magenta (H8); function name case (H9)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added the "IVSG template: function v1.0" line, after a check of
%   % its layout against function template v1.0 (template v1.6 move,
%   % W012, D021)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025, D028, D029, D030):
%   % * Inputs are declared in an arguments block, all positional as
%   %   before; no FigNum= option, as the function takes three figure
%   %   numbers (one per plot)
%   % * Input checks use MATLAB's own functions, each error with its own
%   %   ID (plotRoad:plotTraces:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster
%   % * The unknown-coordinate-type error ID is now
%   %   plotRoad:plotTraces:badInputCoordinatesType (was
%   %   fcn_plotRoad_plotTraces:unknownCoordinateType); same message
%   % * The plot titles, and the internal functions' plots, are given
%   %   their axes handles
%   % * No change to the outputs or to what is plotted
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - With no figure number given, nothing is plotted, as in every other
%   % function and in the IVSG template; before, the LLA trace was plotted
%   % into figure 678532, which the caller had not named (W039, Q099 A;
%   % review A6). The outputs are unchanged

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
% All inputs stay positional; an empty input means "use the default", as
% before.
arguments
    Trace_coordinates
    input_coordinates_type
    plotFormat = []                     % Plot style; [] for the default, magenta
    reference_unit_tangent_vector = []  % STH reference direction; [] for the default
    flag_plot_headers_and_tailers = []  % 1 to mark head and tail; [] for the default, 1
    LLA_figNum = []                     % Figure for the LLA plot
    ENU_figNum = []                     % Figure for the ENU plot
    STH_figNum = []                     % Figure for the STH plot; -1 for fast mode
end

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the last figure number is
% given as -1, which is not a valid figure number.
flag_max_speed = 0;
if isequal(STH_figNum,-1)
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

        % Check the Trace_coordinates input: numbers in 2 or 3 columns;
        % NaN is allowed (it separates pieces of a trace). The checks are
        % MATLAB's own, written out here: much faster than a general
        % checking function (function template v1.2)
        if ~isnumeric(Trace_coordinates) || ~ismatrix(Trace_coordinates) || ~any(size(Trace_coordinates,2)==[2 3])
            error('plotRoad:plotTraces:badTraceCoordinates', ...
                'Trace_coordinates must be an N x 2 or N x 3 numeric matrix of points.');
        end
    end
end

% Does user want to specify plotFormat? If not, use the defaults
if isempty(plotFormat)
    plotFormat = struct;
    plotFormat.Color = [1 0 1]; % Default is magenta
    plotFormat.Marker = '.';
    plotFormat.MarkerSize = 10;
    plotFormat.LineStyle = '-';
    plotFormat.LineWidth = 3;
end

hard_coded_reference_unit_tangent_vector_outer_lanes   = [0.793033249943519   0.609178351949592];
hard_coded_reference_unit_tangent_vector_LC_south_lane = [0.794630317120972   0.607093616431785];

% Does user want to specify reference_unit_tangent_vector?
if isempty(reference_unit_tangent_vector)
    reference_unit_tangent_vector = hard_coded_reference_unit_tangent_vector_LC_south_lane; % Initialize the reference vector
end

% Does user want to specify flag_plot_headers_and_tailers?
if isempty(flag_plot_headers_and_tailers)
    flag_plot_headers_and_tailers   = 1;
end

% Does user want plots? LLA_figNum, ENU_figNum and STH_figNum are used as
% given: empty means "do not plot this one", so with all three empty, or in
% fast mode (last input = -1), only the outputs are computed.
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed) && (~isempty(LLA_figNum) || ~isempty(ENU_figNum) || ~isempty(STH_figNum))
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

% Check Trace_coordinates input. If only 2 columns, add zero 3rd column
if size(Trace_coordinates,2)==2
	Trace_coordinates = [Trace_coordinates 0*Trace_coordinates(:,1)];
end

% steps
% 1. if given trace coordinates are in LLA, convert to ENU and STH
%    if given trace coordinates are in ENU, convert to LLA and STH
%    if given trace coordinates are in STH, convert to ENU and LLA

% initializing empty arrays
LLA_trace = [];
ENU_trace =[];
STH_trace = [];

% The coordinate type may be given in any case ('enu', "ENU"); compare it
% as an upper-case string
input_coordinates_type = upper(string(input_coordinates_type));

% if given trace_coordinates are LLA coordinates
if input_coordinates_type == "LLA"

    LLA_trace = Trace_coordinates;

    % get ENU
    ENU_data_with_nan = [];
    [ENU_positions_cell_array, LLA_positions_cell_array] = ...
        fcn_INTERNAL_prepDataForOutput(ENU_data_with_nan,Trace_coordinates);
	ENU_trace = fcn_INTERNAL_collapseCellToVector(ENU_positions_cell_array', 1);

	% get STH
	STH_positions_cell_array = cell(length(ENU_positions_cell_array),1);
	for ith_array = 1:length(ENU_positions_cell_array)
		if ~isempty(ENU_positions_cell_array{ith_array})
			STH_positions_cell_array{ith_array,1} = fcn_INTERNAL_convertENUtoSTH(ENU_positions_cell_array{ith_array}(:,1:2),reference_unit_tangent_vector);
		end
	end
	STH_trace = fcn_INTERNAL_collapseCellToVector(STH_positions_cell_array, 1); 

elseif input_coordinates_type == "ENU"

    ENU_trace = Trace_coordinates;

    % get LLA
    LLA_data_with_nan = [];
    [ENU_positions_cell_array, LLA_positions_cell_array] = ...
        fcn_INTERNAL_prepDataForOutput(Trace_coordinates,LLA_data_with_nan);
    LLA_trace = fcn_INTERNAL_collapseCellToVector(LLA_positions_cell_array', 1);


	% get STH
	STH_positions_cell_array = cell(length(ENU_positions_cell_array),1);
	for ith_array = 1:length(ENU_positions_cell_array)
		if ~isempty(ENU_positions_cell_array{ith_array})
			STH_positions_cell_array{ith_array,1} = fcn_INTERNAL_convertENUtoSTH(ENU_positions_cell_array{ith_array}(:,1:2),reference_unit_tangent_vector);
		end
	end
	STH_trace = fcn_INTERNAL_collapseCellToVector(STH_positions_cell_array, 1); 

elseif input_coordinates_type == "STH"

    STH_trace = Trace_coordinates;

    % find ENU coordinates from ST coordiantes
    ENU_trace = fcn_INTERNAL_convertSTtoXY(STH_trace(:,1:2),reference_unit_tangent_vector);

	% find LLA
	if size(ENU_trace,2)==2
		ENU_trace_3_cols = [ENU_trace ENU_trace(:,1)*0];
	else
		ENU_trace_3_cols = ENU_trace(:,1:3);
	end
    LLA_data_with_nan = [];
    [ENU_positions_cell_array, LLA_positions_cell_array] = ...
        fcn_INTERNAL_prepDataForOutput(ENU_trace_3_cols,LLA_data_with_nan);
    LLA_trace = fcn_INTERNAL_collapseCellToVector(LLA_positions_cell_array', 1);

else
    error('plotRoad:plotTraces:badInputCoordinatesType', ...
        'input_coordinates_type must be "LLA", "ENU" or "STH"; got "%s".', input_coordinates_type);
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
% % Plot the inputs?

if flag_do_plots == 1

    % call a function to plot the traces
    fcn_INTERNAL_plotSingleTrace(plotFormat, ...
        LLA_positions_cell_array, ENU_positions_cell_array, ...
        LLA_figNum, ENU_figNum, STH_figNum, reference_unit_tangent_vector, flag_plot_headers_and_tailers);
end

if flag_do_debug
    fprintf(1,'ENDING function: %s, in file: %s\n\n',st(1).name,st(1).file);
end

end % Ends main function for fcn_plotRoad_plotTraces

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

%% fcn_INTERNAL_collapseCellToVector
function outputVector = fcn_INTERNAL_collapseCellToVector(cellArrayWithManyColumns, columnToCollapse)
% Takes a cell array input and merges outputs of a given column, col, with
% values separated by nan, into an output vector
% Inputs:
%  cellArrayWithManyColumns - cell array
%  columnToCollapse - column to merge

if nargin<2, columnToCollapse = 1; end
colData = cellArrayWithManyColumns(:,columnToCollapse);

% Build concatenation with NaNs between non-empty rows
n = numel(colData);
seps = repmat({[nan nan nan]}, n-1, 1);
parts = cell(2*n-1,1);
parts(1:2:end,1) = colData;
parts(2:2:end,1) = seps;
% remove trailing empty parts and possible leading/trailing NaNs
parts = parts(~cellfun(@isempty, parts));
outputVector = vertcat(parts{:});
% optionally remove NaN at ends if any
if ~isempty(outputVector) && isnan(outputVector(1)), outputVector(1)=[]; end
if ~isempty(outputVector) && isnan(outputVector(end)), outputVector(end)=[]; end
end % fcn_INTERNAL_collapseCellToVector


%% fcn_INTERNAL_plotSingleTrace
function fcn_INTERNAL_plotSingleTrace(plotFormat, ...
    LLA_positions_cell_array, ENU_positions_cell_array, ...
    LLA_figNum, ENU_figNum, STH_figNum, reference_unit_tangent_vector, flag_plot_headers_and_tailers)

% LLA plot?
if exist('LLA_figNum','var') && ~isempty(LLA_figNum)
    if iscell(LLA_positions_cell_array)
        if ~isempty(LLA_positions_cell_array{1})
            fcn_plotRoad_plotTraceLL(LLA_positions_cell_array, (plotFormat), (flag_plot_headers_and_tailers), (LLA_figNum));

            fcn_INTERNAL_titleFigure(LLA_figNum, sprintf('LLA Trace geometry'));
        end
    else
        error('Expecting a cell array for LLA data')
    end
end

% ENU plot?
if exist('ENU_figNum','var') && ~isempty(ENU_figNum)
    if iscell(ENU_positions_cell_array)
        if ~isempty(ENU_positions_cell_array{1})
            fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, (plotFormat), (flag_plot_headers_and_tailers), (ENU_figNum));
            fcn_INTERNAL_titleFigure(ENU_figNum, sprintf('ENU Trace geometry'));
        end
    else
        error('Expecting a cell array for ENU data')
    end
end

% STH plot?

% tell the user that if they do not enter a reference_unit_tangent_vector
% then the default will be used
if exist('STH_figNum','var') && ~isempty(STH_figNum) && isempty(reference_unit_tangent_vector)
    warning(['Missing the unit vector for plotting the STH coordinates, ' ...
        'so the default unit_vector is used.' ...
        'The default unit vector is for the ' ...
        'hard_coded_reference_unit_tangent_vector_LC_south_lane ' ...
        '= [0.794630317120972   0.607093616431785];'])
end

if exist('STH_figNum','var') && ~isempty(STH_figNum) && exist('reference_unit_tangent_vector','var') && ~isempty(reference_unit_tangent_vector)
    for ith_array = 1:length(ENU_positions_cell_array)
        if ~isempty(ENU_positions_cell_array{ith_array})
            ST_positions = fcn_INTERNAL_convertENUtoSTH(ENU_positions_cell_array{ith_array}(:,1:2),reference_unit_tangent_vector);
            fcn_plotRoad_plotTraceXY(ST_positions, (plotFormat), (flag_plot_headers_and_tailers), (STH_figNum));
            fcn_INTERNAL_titleFigure(STH_figNum, sprintf('STH Trace geometry'));
        end
    end
end

end % Ends fcn_INTERNAL_plotSingleTrace

%% fcn_INTERNAL_titleFigure
function fcn_INTERNAL_titleFigure(figNum, titleText)
% Puts a title on the current axes of the figure with this number, found by
% its handle (never gca or gcf, which in hidden runs can point at another
% figure). Does nothing if that figure does not exist (for example, a
% figure number of -1 plots nothing).
figHandle = findall(groot,'Type','figure','Number',figNum);
if ~isempty(figHandle)
    axesHandle = get(figHandle(1),'CurrentAxes');
    if ~isempty(axesHandle)
        title(axesHandle, titleText);
    end
end
end % Ends fcn_INTERNAL_titleFigure

%% fcn_INTERNAL_prepDataForOutput
function [ENU_positions_cell_array, LLA_positions_cell_array] = ...
    fcn_INTERNAL_prepDataForOutput(ENU_data_with_nan,LLA_data_with_nan)
% This function breaks data into sub-arrays if separated by NaN, and as
% well fills in ENU data if this is empty via LLA data, or vice versa

% Prep for GPS conversions
% The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
reference_latitude = 40.86368573;
reference_longitude = -77.83592832;
reference_altitude = 344.189;
MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE = getenv("MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE");
MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE = getenv("MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE");
MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE = getenv("MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE");
if ~isempty(MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE) && ~isempty(MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE) && ~isempty(MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE)
    reference_latitude  = str2double(MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE);
    reference_longitude = str2double(MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE);
    reference_altitude  = str2double(MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE);
end
gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class


if isempty(ENU_data_with_nan) && isempty(LLA_data_with_nan)
    error('At least one of the ENU or LLA data arrays must be filled.');
elseif isempty(ENU_data_with_nan)
    ENU_data_with_nan  = (gps_object.WGSLLA2ENU(LLA_data_with_nan(:,1), LLA_data_with_nan(:,2), LLA_data_with_nan(:,3)));
elseif isempty(LLA_data_with_nan)
    LLA_data_with_nan =  (gps_object.ENU2WGSLLA(ENU_data_with_nan'));
end


% The data passed in may be separated into sections, separated by NaN
% values. Here, we break them into sub-arrays

indicies_cell_array = fcn_DebugTools_breakArrayByNans(ENU_data_with_nan);
ENU_positions_cell_array{length(indicies_cell_array)} = {};
LLA_positions_cell_array{length(indicies_cell_array)} = {};
for ith_array = 1:length(indicies_cell_array)
    current_indicies = indicies_cell_array{ith_array};
    ENU_positions_cell_array{ith_array} = ENU_data_with_nan(current_indicies,:);
    LLA_positions_cell_array{ith_array} = LLA_data_with_nan(current_indicies,:);
end
end % Ends fcn_INTERNAL_prepDataForOutput


function ENU_points = fcn_INTERNAL_convertSTtoXY(ST_points,v_unit,varargin)
%% %% fcn_INTERNAL_convertSTtoXY
% Takes ST_points that are [station, transverse] in ENU coordinates and uses them as an
% input to give the  xEast and yNorth points 
%
% FORMAT:
%
%      ENU_points = fcn_INTERNAL_convertSTtoXY(ST_points,v_unit,varargin)
%
% INPUTS:
%
%      ST_points : [station, transverse] ENU coordinates in [Nx2] format
% 
%      v_unit: unit vector in direction of travel 
%
%      (OPTIONAL INPUTS)
%     
%      figNum: a figure number to plot result
%
% OUTPUTS:
%
%      ENU_points : [xEast, yNorth] X and Y ENU coordinates in [Nx2] format
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_INTERNAL_convertSTtoXY.m for a full
%       test suite.
%
% This function was written on 2023_07_11 by V. Wagh
% Questions or comments? vbw5054@psu.ed


% REVISION HISTORY:
% 2023_07_11 by V. Wagh
% - Start writing function

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figNum variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
flag_max_speed = 0;
if (nargin==3 && isequal(varargin{end},-1))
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
        narginchk(2,3);
    end
end

% Does user want to specify figNum?
flag_do_plots = 0;
figNum = []; % Initialize the figure number to be empty
if (0==flag_max_speed) && (3<= nargin)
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

rotation_matrix = [0 -1; 1 0];
v_orthogonal = (rotation_matrix *v_unit')';

% define the origin : origin of ENU coordinates

% what is the vector to roate the points?
Transform_point = [1  0]; % 90 degree line segment
v_unit2 = fcn_INTERNAL_convertENUtoSTH(Transform_point,v_unit,figNum);

station = ST_points(:,1);
transverse = ST_points(:,2);
% get the ENU_points
ENU_points = fcn_INTERNAL_convertENUtoSTH(ST_points,v_unit2,figNum);


xEast = ENU_points(:,1);
yNorth = ENU_points(:,2); 

% plot result
if flag_do_plots == 1
    station_vector = station * v_unit;
    transverse_vector = transverse* v_orthogonal;
    new_points_transverse = ENU_points + transverse_vector;
    new_points_station = ENU_points + station_vector;

    % Every plotting call is given the axes handle (W025). Note: X_recalc
    % and Y_recalc are not defined in this function, so this plot block
    % stops with an error if it ever runs; nothing in PlotRoad calls this
    % function with a figure number (left as found, W025 report)
    figHandle = figure(figNum);
    axesHandle = get(figHandle,'CurrentAxes');
    if isempty(axesHandle)
        axesHandle = axes('Parent',figHandle);
    end
    hold(axesHandle,'on');
    grid(axesHandle,'on');
    xlabel(axesHandle,'xEast [m]');
    ylabel(axesHandle,'yNorth [m]');
    axis(axesHandle,'equal');
    plot(axesHandle,X_recalc, Y_recalc,'y.','MarkerSize',20);
    quiver(axesHandle,0,0,X_recalc,Y_recalc,'Color','k','LineWidth',5);
    quiver(axesHandle,0,0,v_orthogonal(:,1),v_orthogonal(:,2),'Color','k','LineWidth',5);

    % Loop through each point, plotting their results
    for ith_point = 1:length(station)
        quiver(axesHandle,0,0,xEast(ith_point,1),yNorth(ith_point,1),'Color','g','LineWidth',3);
        quiver(axesHandle,0,0,station_vector(ith_point,1),station_vector(ith_point,2),'Color','b');
        quiver(axesHandle,station_vector(ith_point,1),station_vector(ith_point,2),transverse_vector(ith_point,1),transverse_vector(ith_point,2),'Color','r');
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


function STH_points = fcn_INTERNAL_convertENUtoSTH(ENU_points,v_unit,varargin)
%% fcn_INTERNAL_convertENUtoSTH
% Takes xEast and yNorth points in the ENU coordinates and used them as an
% input to give the station ( distance from origin in the direction of
% travel) and transvers (distance from origin in the orthogonal direction) 
%
% FORMAT:
%
%       STH_points = fcn_INTERNAL_convertENUtoSTH(ENU_points, v_unit,figNum)
%
% INPUTS:
%      
%      ENU_points : [xEast, yNorth, (zUp)] X and Y and Z ENU
%      coordinates in [Nx2] or [Nx3] formats
% 
%      v_unit: unit vector in direction of travel 
%
%      (OPTIONAL INPUTS)
%     
%      figNum: a figure number to plot result
%
% OUTPUTS:
%
%      STH_points : [station, transverse, height] ENU coordinates in [Nx3] format
%
% DEPENDENCIES:
%
%      (none)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_INTERNAL_convertXYtoST.m for a full
%       test suite.
%
% This function was written on 2023_07_10 by V. Wagh
% Questions or comments? vbw5054@psu.ed


% REVISION HISTORY:
% 2023_07_11 by V. Wagh
% - Start writing function

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figNum variable input
% argument (varargin) is given a number of -1, which is not a valid figure
% number.
flag_max_speed = 0;
if (nargin==3 && isequal(varargin{end},-1))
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
        narginchk(2,3);
    end
end

% Does user want to specify figNum?
flag_do_plots = 0;
figNum = []; % Initialize the figure number to be empty
if (0==flag_max_speed) && (3<= nargin)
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

rotation_matrix = [0 -1; 1 0];

if size(v_unit,2)>2
	v_unit = v_unit(:,1:2);
end

v_orthogonal = (rotation_matrix *v_unit')';

% define the origin : origin of ENU coordinates
xEast = ENU_points(:,1);
yNorth = ENU_points(:,2);

if size(ENU_points,2)==2
	zUp = 0*xEast;
else
	zUp = ENU_points(:,3);
end

% if flag_make_new_plot == 1
%     % plot xEast and yNorth
%     figure(figNum);
%     hold on;
%     grid on;
%     xlabel('xEast [m]')
%     ylabel('yNorth [m]');
%     axis equal
%     plot(xEast,yNorth,'r.','MarkerSize',20);
%     text(xEast,yNorth,'old points', 'Color','r');
% end

ones_vector = ones(length(ENU_points(:,1)),1);  
transverse = sum(ENU_points.*(ones_vector*v_orthogonal),2);
station = sum(ENU_points.*(ones_vector*v_unit),2);

% Push to the output
STH_points = [station, transverse, zUp];

% plot results?
if flag_do_plots == 1
    station_vector = station * v_unit;
    transverse_vector = transverse* v_orthogonal;
    new_points_transverse = ENU_points + transverse_vector;
    new_points_station = ENU_points + station_vector;

    % Every plotting call is given the axes handle (W025)
    figHandle = figure(figNum);
    axesHandle = get(figHandle,'CurrentAxes');
    if isempty(axesHandle)
        axesHandle = axes('Parent',figHandle);
    end
    hold(axesHandle,'on');
    grid(axesHandle,'on');
    xlabel(axesHandle,'xEast [m]');
    ylabel(axesHandle,'yNorth [m]');
    axis(axesHandle,'equal');
    plot(axesHandle,xEast, yNorth,'g.','MarkerSize',20);
    quiver(axesHandle,0,0,v_unit(:,1),v_unit(:,2),'Color','k','LineWidth',5);
    quiver(axesHandle,0,0,v_orthogonal(:,1),v_orthogonal(:,2),'Color','k','LineWidth',5);

    % Loop through each point, plotting their results
    for ith_point = 1:length(station)
        quiver(axesHandle,0,0,xEast(ith_point,1),yNorth(ith_point,1),'Color','g','LineWidth',3);
        quiver(axesHandle,0,0,station_vector(ith_point,1),station_vector(ith_point,2),'Color','b');
        quiver(axesHandle,station_vector(ith_point,1),station_vector(ith_point,2),transverse_vector(ith_point,1),transverse_vector(ith_point,2),'Color','r');
    end
    
    %plot(xEast,yNorth, v_unit(:,1),v_unit(:,2),'color','g','LineWidth',3);
   % plot([0; new_points_station(:,1)],[0;new_points_station(:,2)],'color','b','LineWidth',3);
   % plot(new_points_transverse(:,1),new_points_transverse(:,1),'b.','MarkerSize',20);
    %plot(new_points_station(:,1),new_points_station(:,1),'b.','MarkerSize',20);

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
