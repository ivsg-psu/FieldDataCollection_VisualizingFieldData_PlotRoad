function h_plot = fcn_plotRoad_plotXYZ(XYZdata, plotFormat, figNum, options)
%fcn_plotRoad_plotXYZ    plots XYZ data with user-defined formatting strings
%
% FORMAT:
%
%      h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), FigNum=(figNum))
%
%      The older form, with figNum as the 3rd input, still works and gives
%      the same result: h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%      XYZdata: an [Nx3] matrix of data to plot, where N is the number of
%      points. Each row holds the [X Y Z] coordinate of a point in its 1st,
%      2nd, and 3rd columns. NaN values are allowed: they break the line.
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
%      FigNum (Name=Value option; or figNum as the 3rd input, the older
%      form): a figure number to plot results. The plot is added to
%      what is already in that figure. If empty ([], the default), nothing
%      is plotted. If set to -1, skips any input checking or debugging, no
%      figures will be generated, and sets up code to maximize speed. Give
%      it in only one of the two forms: giving both is an error.
%
% OUTPUTS:
%
%      h_plot: the handle to the plotting result (0 when nothing is
%      plotted)
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:plotXYZ:badXYZdata     XYZdata is not an [Nx3] numeric
%                                      matrix
%      plotRoad:plotXYZ:badPlotFormat  plotFormat is not a format string,
%                                      an RGB color or a structure
%      plotRoad:plotXYZ:figNumTwice    the figure number was given both as
%                                      the 3rd input and as FigNum=
%
% DEPENDENCIES:
%
%      fcn_DebugTools_extractPlotFormatFromString (only when plotFormat is
%      a format string and a figure is plotted)
%
% EXAMPLES:
%
%       See the script:
% 
%       script_test_fcn_plotRoad_plotXYZ.m 
%  
%       for a full test suite.
%
% This function was written on 2024_08_05 by Sean Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
% 
% 2024_08_05 - Sean Brennan
% - Created function by copying out of load script in Geometry library
% 
% 2024_08_09 - Jiabao Zhao
% - Added format string as a optional input
% 
% 2024_08_12 - Sean Brennan
% - Added structure rather than string type for plotFormat, especially as
%   % this structure is already auto-generated in MATLAB
% 
% 2025_11_02 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
% 
% 2025_11_06 - Aneesh Batchu
% - Modified debug options to handle NaNs in the inputs
%
% 2026_12_09 - S. Brennan, drafted with Claude
% - figNum is read only when it is given (the 3rd input). Before, a call
%   with plotFormat but no figNum used plotFormat as the figure number and
%   stopped with an error (A16)
% - Header: removed a stray "h_plot =" before XYZdata in INPUTS (H6)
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
%   %   ID (plotRoad:plotXYZ:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster
%   % * Every plotting call is given the figure or axes handle
%   % * No change to what is plotted
%   % * Header: XYZdata is [Nx3] (the check always required exactly 3
%   %   columns; the header said 3 or more)

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
% Only FigNum is a Name=Value option: a PlotFormat option would make an old
% call such as fcn_plotRoad_plotXYZ(XYZ, 'p', 5) ambiguous, since MATLAB
% also accepts a shortened option name ('p' for PlotFormat); no format
% string starts with 'f', so FigNum cannot be confused with one (W025).
arguments
    XYZdata
    plotFormat = []         % Plot style; [] for the default, black
    figNum = []             % Older form of FigNum, kept for existing calls
    options.FigNum = []     % Figure to plot into; [] for no plot, -1 for fast mode
end

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:plotXYZ:figNumTwice', ...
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

        % Check the XYZdata input: numbers in exactly 3 columns, at least
        % one row. NaN is allowed (it breaks the line). The checks are
        % MATLAB's own, written out here: much faster than a general
        % checking function, and no library is needed (function template
        % v1.2)
        if ~isnumeric(XYZdata) || ~ismatrix(XYZdata) || size(XYZdata,2)~=3 || size(XYZdata,1)<1
            error('plotRoad:plotXYZ:badXYZdata', ...
                'XYZdata must be an N x 3 numeric matrix of points, with N of at least 1.');
        end
    end
end

%
% % Does user want to specify station_tolerance?
% test_date_string = '2024_06_28'; % The date of testing. This defines the folder where the data should be found within LargeData main folder
% if (1<=nargin)
%     temp = varargin{1};
%     if ~isempty(temp)
%         test_date_string = temp;
%     end
% end
% 
% % Does user want to specify station_tolerance?
% vehicle_pose_string = 'VehiclePose_ENU.mat'; % The name of the file containing VehiclePose
% if (2<=nargin)
%     temp = varargin{2};
%     if ~isempty(temp)
%         vehicle_pose_string = temp;
%     end
% end
% 
% % Does user want to specify station_tolerance?
% LIDAR_file_string   = 'Velodyne_LiDAR_Scan_ENU.mat'; % The name of the file containing the LIDAR data
% if (3<=nargin)
%     temp = varargin{3};
%     if ~isempty(temp)
%         LIDAR_file_string = temp;
%     end
% end
% 
% % Does user want to specify flag_load_all_data?
% flag_load_all_data = 0; % FORCE LOAD? Set this manually to 1 to FORCE load
% if (4<=nargin)
%     temp = varargin{4};
%     if ~isempty(temp)
%         flag_load_all_data = temp;
%     end
% end

% Set plotting defaults
formatting_type = 1;  % Plot type in an integer to save the type of formatting. The numbers refer to 1: a string is given or 2: a color is given, or 3: a structure is given

% Check to see if user specifies plotFormat?
if isempty(plotFormat)
    plotFormat = 'k';
elseif ischar(plotFormat) && length(plotFormat)<=4
    formatting_type = 1;
elseif isnumeric(plotFormat)  % Numbers are a color style
    formatting_type = 2;
elseif isstruct(plotFormat)  % Structures give properties
    formatting_type = 3;
else
    error('plotRoad:plotXYZ:badPlotFormat', ...
        'plotFormat must be a format string of up to 4 characters (such as ''b-''), an RGB color [r g b], or a structure of line properties.');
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


% Initialize the output
h_plot = 0;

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

    title(axesHandle,'XY plot');
    xlabel(axesHandle,'X [m]');
    ylabel(axesHandle,'Y [m]');
    zlabel(axesHandle,'Z [m]');

    % make plots
    if formatting_type==1
        finalPlotFormat = fcn_DebugTools_extractPlotFormatFromString(plotFormat, (-1));
    elseif formatting_type==2
        finalPlotFormat.Color = plotFormat;
    elseif formatting_type==3        
        finalPlotFormat = plotFormat;
    else
        % Cannot happen: formatting_type is set to 1, 2 or 3 above
        error('plotRoad:plotXYZ:badPlotFormat', 'Unknown plot type');
    end

    % Do plot
    h_plot = plot3(axesHandle,XYZdata(:,1),XYZdata(:,2),XYZdata(:,3));
    list_fieldNames = fieldnames(finalPlotFormat);
    for ith_field = 1:length(list_fieldNames)
        thisField = list_fieldNames{ith_field};
        h_plot.(thisField) = finalPlotFormat.(thisField);
    end

    view(axesHandle,3);


    % Make axis slightly larger?
    if flag_rescale_axis
        temp = axis(axesHandle);
        %     temp = [min(points(:,1)) max(points(:,1)) min(points(:,2)) max(points(:,2))];
        axis_range_x = temp(2)-temp(1);
        axis_range_y = temp(4)-temp(3);
        axis_range_z = temp(6)-temp(5);
        percent_larger = 0.3;
        axis(axesHandle,[temp(1)-percent_larger*axis_range_x, temp(2)+percent_larger*axis_range_x,  temp(3)-percent_larger*axis_range_y, temp(4)+percent_larger*axis_range_y,  temp(5)-percent_larger*axis_range_z, temp(6)+percent_larger*axis_range_z]);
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



