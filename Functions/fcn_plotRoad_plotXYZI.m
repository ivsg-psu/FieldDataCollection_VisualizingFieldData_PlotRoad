function [h_plot, indiciesInEachPlot]  = fcn_plotRoad_plotXYZI(XYZIdata, plotFormatInput, colorMap, figNum, options)
%fcn_plotRoad_plotXYZI    plots XYZ data with intensiy color mapping
%
% FORMAT:
%
%      [h_plot, indiciesInEachPlot] = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat), (colorMap), FigNum=(figNum))
%
%      The older form, with figNum as the 4th input, still works and gives
%      the same result:
%      [h_plot, indiciesInEachPlot] = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat), (colorMap), (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%      XYZIdata: an [Nx4] matrix of data to plot, where N is the number of
%      points. Each row of data correspond
%      to the [X Y Z] coordinate of the point to plot in the 1st 2nd, and
%      3rd column, and intensity in the 4th column. If the intensity is not
%      scaled between 0 and 1, then it is converted to 0 and 1 via the
%      following: Iconverted = (I - Imin)/(Imax-Imin)
%      
%      (OPTIONAL INPUTS)
%
%      plotFormat: one of the following:
%      
%          * a format string, e.g. 'b-', that dictates the plot style.
%          a colormap is created using this value as 100%, to white as 0%
%          * a [1x3] color vector specifying the RGB ratios from 0 to 1
%          a colormap is created using this value as 100%, to white as 0%
%          * a structure whose subfields for the plot properties to change, for example:
%            plotFormat.LineWideth = 3;
%            plotFormat.MarkerSize = 10;
%            plotFormat.Color = [1 0.5 0.5];
%            A full list of properties can be found by examining the plot
%            handle, for example: h_plot = plot(1:10); get(h_plot)
%          If a color is specified, a colormap is created using this value
%          as 100%, to white as 0% - This supercedes any colormap.  If no
%          color or colormap is specified, then the default color is used.
%          If no color is specified, but a colormap is given, the colormap
%          is used.
%
%      colorMap: a string specifying the colormap for the plot, default is "hot".
%
%      FigNum (Name=Value option; or figNum as the 4th input, the older
%      form): a figure number to plot results. If empty ([], the
%      default), nothing is plotted. If set to -1, skips any input
%      checking or debugging, no figures will be generated, and sets up
%      code to maximize speed. Give it in only one of the two forms:
%      giving both is an error.
%
% OUTPUTS:
%
%      h_plot: the handle to the plotting results, with one handle per
%      colormap entry.
%
%     indiciesInEachPlot: a cell array for each colormap entry listing
%     which indicies were plotted in that color
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:plotXYZI:badXYZIdata    XYZIdata is not an [Nx4] numeric
%                                       matrix
%      plotRoad:plotXYZI:badPlotFormat  plotFormat is not a format string,
%                                       an RGB color or a structure
%      plotRoad:plotXYZI:figNumTwice    the figure number was given both
%                                       as the 4th input and as FigNum=
%
% DEPENDENCIES:
%
%      fcn_plotRoad_plotXYZ
%      fcn_DebugTools_extractPlotFormatFromString (when plotFormat is a
%      format string)
%
% EXAMPLES:
%
%       See the script:
% 
%       script_test_fcn_plotRoad_plotXYZI.m 
%  
%       for a full test suite.
%
% This function was written on 2024_08_12 by Sean Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
% 
% 2024_08_12 - Sean Brennan
% - Created function by copying out of load script in Geometry library
% 
% 2025_11_02 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
% 
% 2025_11_06 - Aneesh Batchu
% - Modified debug options to handle NaNs in the inputs
%
% 2026_12_09 - S. Brennan, drafted with Claude
% - The colorMap input is read only when it is given (the 3rd input), and
%   figNum only when it is given (the 4th). Before, a call with only
%   XYZIdata, or with no figNum, stopped with an error (A17)
% - A colorMap given by name is looked up without colormap(), and the
%   default color without gca, so no figure opens when nothing is plotted
%   (A19, A20). A plotFormat with no Color and no colorMap no longer stops
%   with "Unrecognized ... colors" (A20)
% - Header: FORMAT names the first output h_plot, as in the code (H5)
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
%   %   ID (plotRoad:plotXYZI:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster
%   % * This function plots only through fcn_plotRoad_plotXYZ, which gives
%   %   every plotting call its axes handle
%   % * No change to what is plotted
%   % * Header: XYZIdata is [Nx4] (the check always required exactly 4
%   %   columns; the header said 4 or more)

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
% Only FigNum is a Name=Value option: other options would make old calls
% with text inputs ambiguous, since MATLAB also accepts a shortened option
% name; no format string or colormap name is the start of 'FigNum', so
% FigNum cannot be confused with one (W025).
arguments
    XYZIdata
    plotFormatInput = []    % Plot style; [] for the default
    colorMap = []           % Colormap name or matrix; [] for the default
    figNum = []             % Older form of FigNum, kept for existing calls
    options.FigNum = []     % Figure to plot into; [] for no plot, -1 for fast mode
end

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:plotXYZI:figNumTwice', ...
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

        % Check the XYZIdata input: numbers in exactly 4 columns, at least
        % one row. NaN is allowed. The checks are MATLAB's own, written
        % out here: much faster than a general checking function, and no
        % library is needed (function template v1.2)
        if ~isnumeric(XYZIdata) || ~ismatrix(XYZIdata) || size(XYZIdata,2)~=4 || size(XYZIdata,1)<1
            error('plotRoad:plotXYZI:badXYZIdata', ...
                'XYZIdata must be an N x 4 numeric matrix of [X Y Z Intensity] rows, with N of at least 1.');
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


% Does user want to specify plotFormat?
% plotFormat = 'k';
plotFormat = [];
if ~isempty(plotFormatInput)
    if ischar(plotFormatInput) && length(plotFormatInput)<=4
        plotFormat = fcn_DebugTools_extractPlotFormatFromString(plotFormatInput,-1);
    elseif isnumeric(plotFormatInput)  % Numbers are a color style
        plotFormat.Color = plotFormatInput;
    elseif isstruct(plotFormatInput)  % Structures give properties
        plotFormat = plotFormatInput;
    else
        error('plotRoad:plotXYZI:badPlotFormat', ...
            'plotFormat must be a format string of up to 4 characters (such as ''b-''), an RGB color [r g b], or a structure of line properties.');
    end
end


% Does user want to specify colorMapToUse?
colorMapToUse = [];
if ~isempty(colorMap)
    colorMapToUse = colorMap;
    if ischar(colorMapToUse) || isstring(colorMapToUse)
        % Look up the colormap by its function name (hot, turbo, ...),
        % 256 colors. colormap(name) is not used: it opens a figure
        % even when nothing is plotted (A19).
        colorMapToUse = feval(char(colorMapToUse), 256);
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

NplotPoints = length(XYZIdata(:,1));
indiciesPlotted = (1:NplotPoints)';

% Check the user entries
XYZdata = XYZIdata(:,1:3);
rawIdata = XYZIdata(:,4);

maxI = max(rawIdata);
minI = min(rawIdata);
if maxI>1 || minI<0
    Idata = (rawIdata - minI)/(maxI - minI);
else
    Idata = rawIdata;
end

% Check the colorMap
if isempty(colorMapToUse)
    if isfield(plotFormat,'Color')
        colorToScale = plotFormat.Color;
    else
        % Find the next color: from the target figure's axes if they
        % already exist, else MATLAB's first default color. gca is not
        % used: it opens a figure even when nothing is plotted (A20).
        colors = get(groot,'DefaultAxesColorOrder');
        index  = 1;
        if 1==flag_do_plots && ishghandle(figNum)
            existingAxes = get(figNum,'CurrentAxes');
            if ~isempty(existingAxes)
                colors = get(existingAxes,'ColorOrder');
                index  = get(existingAxes,'ColorOrderIndex');
            end
        end
        colorToScale = colors(index,:);
    end
    ratios = linspace(0,1,8)';

    colorMapToUse = (1-ratios)*colorToScale + ratios*[1 1 1];
end

% Reformat the XY data if line formats are given (not points)
if isfield(plotFormat,'LineStyle') && NplotPoints>1 && ~strcmpi(plotFormat.LineStyle,'none')
    X_dataPadded = [XYZdata(1:end-1,1)'; XYZdata(2:end,1)'; nan(1,NplotPoints-1)];
    Y_dataPadded = [XYZdata(1:end-1,2)'; XYZdata(2:end,2)'; nan(1,NplotPoints-1)];
    Z_dataPadded = [XYZdata(1:end-1,3)'; XYZdata(2:end,3)'; nan(1,NplotPoints-1)];
    I_dataPadded = [Idata(1:end-1,1)'; Idata(1:end-1,1)'; Idata(1:end-1,1)'];
    indicies_dataPadded = [indiciesPlotted(1:end-1,1)'; indiciesPlotted(1:end-1,1)'; indiciesPlotted(1:end-1,1)'];


    X_data = reshape(X_dataPadded,[],1);
    Y_data = reshape(Y_dataPadded,[],1);
    Z_data = reshape(Z_dataPadded,[],1);
    I_data = reshape(I_dataPadded,[],1);
    indicies_data = reshape(indicies_dataPadded,[],1);
else
    plotFormat.Marker = '.';
    plotFormat.LineStyle = 'none';
    X_data = XYZdata(:,1);
    Y_data = XYZdata(:,2);   
    Z_data = XYZdata(:,3);   
    I_data = Idata;
    indicies_data = indiciesPlotted;
end

% Initialize the output
Ncolors = length(colorMapToUse(:,1));
h_plot = nan(Ncolors,1);
indiciesInEachPlot{Ncolors} = [];

% Check to see if the markers are dynamically resized
if isfield(plotFormat,'MarkerSize') && length(plotFormat.MarkerSize)==Ncolors
    flag_resizeMarkers = 1;
else
    flag_resizeMarkers = 0;
end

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

    colorIndicies = round(I_data*(Ncolors-1))+1;

    for ith_color = 1:Ncolors
        h_plot(ith_color,1) = nan;
        plotting_indicies = find(colorIndicies==ith_color);
        if ~isempty(plotting_indicies)

            % Append the color to the current plot format
            tempPlotFormat = plotFormat;
            tempPlotFormat.Color = colorMapToUse(ith_color,:);

            % Resize the markers?
            if 1==flag_resizeMarkers
                tempPlotFormat.MarkerSize = plotFormat.MarkerSize(ith_color);
            end

            % Update the X and Y data to select only the points in this
            % color
            X_data_selected = X_data(plotting_indicies,:);
            Y_data_selected = Y_data(plotting_indicies,:);
            Z_data_selected = Z_data(plotting_indicies,:);

            % Do the plotting
            h_plot(ith_color,1)  = fcn_plotRoad_plotXYZ([X_data_selected Y_data_selected Z_data_selected], (tempPlotFormat), (figNum));

            % Save the indicies
            indiciesInEachPlot{ith_color} = indicies_data(plotting_indicies,:);

        end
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



