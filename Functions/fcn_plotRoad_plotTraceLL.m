function h_plot = fcn_plotRoad_plotTraceLL(LLdata, plotFormat, flag_plot_headers_and_tailers, figNum, options)
%fcn_plotRoad_plotTraceLL     plots LL components of LLA data as a trace
%
% FORMAT:
%
%      h_plot = fcn_plotRoad_plotTraceLL(LLdata, (plotFormat), (flag_plot_headers_and_tailers), FigNum=(figNum))
%
%      The older form, with figNum as the 4th input, still works and gives
%      the same result:
%      h_plot = fcn_plotRoad_plotTraceLL(LLdata, (plotFormat), (flag_plot_headers_and_tailers), (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%      LLdata: an [Nx2+] vector data to plot where N is the number of
%      points, and there are 2 or more columns. Each row of data correspond
%      to the [Latitude Longitude] coordinate of the point to plot in the
%      1st and 2nd column. May also be a cell array of such matrices, one
%      per trace.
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
%      flag_plot_headers_and_tailers: set to 1 to plot a green bar at the
%      "head" of the plot, red bar at the "tail of the plot. For plots with
%      4 points or less, the head and tail is created via vector
%      projections. For plots with more than 4, the segments at start and
%      end define the head and tail (default is 1)
%
%      FigNum (Name=Value option; or figNum as the 4th input, the older
%      form): a figure number to plot results. If empty ([], the default),
%      a new figure is opened. If set to -1, skips any input checking or
%      debugging, no figures will be generated, and sets up code to
%      maximize speed. Give it in only one of the two forms: giving both
%      is an error.
%
% OUTPUTS:
%
%      h_plot: the handle to the plotting result (one per trace when
%      LLdata is a cell array; 0 in fast mode)
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:plotTraceLL:badLLdata      LLdata is not a numeric matrix
%                                          or a cell array
%      plotRoad:plotTraceLL:badFlagPlotHeadersAndTailers
%                                          the flag is not one number or
%                                          true/false
%      plotRoad:plotTraceLL:figNumTwice    the figure number was given both
%                                          as the 4th input and as FigNum=
%
% DEPENDENCIES:
%
%      fcn_plotRoad_plotLL
%      fcn_plotRoad_plotHeadTailLL
%
% EXAMPLES:
%
%       See the script:
%
%       script_test_fcn_plotRoad_plotTraceLL
% 
%       for a full test suite.
%
% This function was written on 2023_08_14 by S. Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
% 
% 2023_08_14 by Sean Brennan, sbrennan@psu.edu
% - First write of the code
% 
% 2025_11_01 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Fast mode (figNum = -1) plots nothing and opens no figure; it used to
%   stop with an error at figure(-1) (B003)
% - The default color's comment says magenta, which [1 0 1] is (was
%   "cyan"; W011, as H8)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added the "IVSG template: function v1.0" line, after a check of
%   % its layout against function template v1.0 (template v1.6 move,
%   % W012, D021)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Calls fcn_plotRoad_plotHeadTailLL in its new order, figNum last (W014)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025, D028, D029, D030):
%   % * Inputs are declared in an arguments block; FigNum= is a new
%   %   Name=Value option, and figNum as the 4th input still works
%   % * Input checks use MATLAB's own functions, each error with its own
%   %   ID (plotRoad:plotTraceLL:...); there was no LLdata check before
%   %   (it was commented out), so LLdata and the flag are now checked
%   % * The figure is used by its handle, never gcf
%   % * No change to what is plotted

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
% Only FigNum is a Name=Value option (as in fcn_plotRoad_plotXY, W025): no
% plot format string starts with 'f', so it cannot be confused with one.
arguments
    LLdata
    plotFormat = []                     % Plot style; [] for the default, magenta
    flag_plot_headers_and_tailers = []  % 1 to mark head and tail; [] for the default, 1
    figNum = []                         % Older form of FigNum, kept for existing calls
    options.FigNum = []                 % Figure to plot into; [] for a new figure, -1 for fast mode
end

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:plotTraceLL:figNumTwice', ...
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

        % Check the LLdata input: a numeric matrix, or a cell array of them
        % (one per trace). The checks are MATLAB's own: much faster than a
        % general checking function (function template v1.2)
        if ~(isnumeric(LLdata) || iscell(LLdata))
            error('plotRoad:plotTraceLL:badLLdata', ...
                'LLdata must be a numeric matrix of [Latitude Longitude] points, or a cell array of them.');
        end

        % Check the flag: empty (the default), or one number or true/false
        if ~isempty(flag_plot_headers_and_tailers) && ...
                ~((isnumeric(flag_plot_headers_and_tailers) || islogical(flag_plot_headers_and_tailers)) && isscalar(flag_plot_headers_and_tailers))
            error('plotRoad:plotTraceLL:badFlagPlotHeadersAndTailers', ...
                'flag_plot_headers_and_tailers must be 1 (mark head and tail) or 0.');
        end
    end
end


% Check to see if user specifies plotFormat? If not, use the defaults
if isempty(plotFormat)
    plotFormat = struct;
    plotFormat.Color = [1 0 1]; % Default is magenta
    plotFormat.Marker = '.';
    plotFormat.MarkerSize = 10;
    plotFormat.LineStyle = '-';
    plotFormat.LineWidth = 2;
end

% Does user want to specify flag_plot_headers_and_tailers?
if isempty(flag_plot_headers_and_tailers)
    flag_plot_headers_and_tailers = 1;
end


% Does user want to specify figNum? In fast mode (figNum = -1) nothing is
% plotted and no figure is opened (B003). An empty figure number, given or
% not, means "plot into a new figure".
flag_do_plots = 1;
flag_make_new_plot = 1; % Default to make a new plot, which will clear the plot and start a new plot
if 1==flag_max_speed
    flag_do_plots = 0;
    flag_make_new_plot = 0;
end


% Is the figure number still empty? If so, then we need to open a new
% figure
if flag_make_new_plot && isempty(figNum)
    temp = figure;
    figNum = temp.Number;
    flag_make_new_plot = 1;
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

% Initialize the output
h_plot = 0;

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
    % Does the figure already have data? The figure is used by its handle,
    % never gcf (in hidden runs gcf can jump to another figure)
    temp_fig_handle = figure(figNum);
    if isempty(temp_fig_handle.Children)
        % Initialize the plot
        % which automatically plot the base station with a green star
        h_geoplot = fcn_plotRoad_plotLL(([]), ([]), (figNum));
    end

    % Plot LLA results as cell? or as an array?
    if iscell(LLdata)
        h_plot = nan(length(LLdata),1);
        for ith_data = 1:length(LLdata)
            LLdata_to_plot = LLdata{ith_data};
            h_plot(ith_data) = fcn_INTERNAL_plotData(LLdata_to_plot, plotFormat, flag_plot_headers_and_tailers, figNum);
        end
    else
        h_plot = fcn_INTERNAL_plotData(LLdata, plotFormat, flag_plot_headers_and_tailers, figNum);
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

%% fcn_INTERNAL_plotData
function h_plot = fcn_INTERNAL_plotData(LLdata_to_plot, plotFormat, flag_plot_headers_and_tailers, figNum)

% Initialize the output
h_plot = nan;

if ~isempty(LLdata_to_plot)
    h_plot = fcn_plotRoad_plotLL(LLdata_to_plot, (plotFormat), (figNum));

    % Plot headers and tailers?
    if flag_plot_headers_and_tailers
        fcn_plotRoad_plotHeadTailLL(LLdata_to_plot, plotFormat, figNum);
    end
end
end % Ends fcn_INTERNAL_plotData
