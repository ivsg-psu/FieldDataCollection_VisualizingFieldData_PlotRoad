function h_geoplot = fcn_plotRoad_plotLL(LLdata, plotFormat, figNum, options)
%fcn_plotRoad_plotLL   geoplots Latitude and Longitude data with user-defined formatting strings
%
% FORMAT:
%
%       h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), FigNum=(figNum))
%
%      The older form, with figNum as the 3rd input, still works and gives
%      the same result: h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%      (OPTIONAL INPUTS)
%
%      LLdata: an [Nx2+] matrix of data to plot, where N is the number of
%      points, and there are 2 or more columns. Each row of data correspond
%      to the [Latitude Longitude] coordinate of the point to plot in the
%      1st and 2nd column. If no data is given, it plots the reference
%      coordinate location for the GPS origin.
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
%      form): a figure number to plot results. Unlike most PlotRoad
%      functions, this one always plots: if the figure number is given
%      as empty ([]), a new figure is opened and set up as a new map. If
%      set to -1, skips any input checking or debugging, no figures will
%      be generated, and sets up code to maximize speed. Give it in only
%      one of the two forms: giving both is an error. When LLdata is
%      given and no figure number is given at all, nothing is plotted and
%      no figure is opened.
%
%      Axes (Name=Value option): map axes (geoaxes) to plot into, for a
%      figure that holds more than one map or a map beside other plots.
%      The data is added to those axes; if they are empty, they are set up
%      as a new map first (as a new figure is). No figure is opened or
%      brought to the front. FigNum may be left out; if given, it must be
%      the number of the figure that holds the axes (-1 still means fast
%      mode: nothing is plotted).
%
% OUTPUTS:
%
%      h_geoplot: the handle to the geoplot result (0 when nothing is
%      plotted)
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:plotLL:badLLdata      LLdata is not numbers with at least
%                                     2 columns (this ID was
%                                     fcn_plotRoad_plotLL:badLLdata
%                                     before 2026_12_17)
%      plotRoad:plotLL:badPlotFormat  plotFormat is not a format string, an
%                                     RGB color or a structure
%      plotRoad:plotLL:figNumTwice    the figure number was given both as
%                                     the 3rd input and as FigNum=
%      plotRoad:plotLL:badAxes        Axes is not one set of map axes
%                                     (geoaxes)
%      plotRoad:plotLL:axesNotInFigure  Axes and a figure number were both
%                                     given, and the axes are in another
%                                     figure
%
% DEPENDENCIES:
%
%      fcn_DebugTools_extractPlotFormatFromString (only when plotFormat is
%      a format string and data is plotted)
%
% EXAMPLES:
%
%       See the script:
%
%       script_test_fcn_plotRoad_plotLL.m 
%
%       for a full test suite.
%
% This function was written on 2024_08_13 by S. Brennan
% Questions or comments? snb10@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
% 
% 2024_08_13 by S. Brennan
% - Created function by copying out of load script in Geometry library and
%   % merging with similar code in PlotTestTrack library
% 
% 2024_08_16 by Sean Brennan, sbrennan@psu.edu
% - Fixed bug where plot would not initialize due to gcf, changed to gca.
% - Fixed bug where plot is not centered on plotted data when sites away
%   % from the test track are plotted. Fixed this via:
%   %      set(gca,'MapCenter',dataToPlot(end,1:2));
% 
% 2025_11_01 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
%
% 2026_12_09 by S. Brennan, drafted with Claude
% - LLdata is checked: numbers with at least 2 columns, else the error
%   fcn_plotRoad_plotLL:badLLdata. Before, bad data failed inside geoplot (A9)
% - Fast mode (figNum = -1) plots nothing and opens no figure; before, it
%   cleared figNum and opened a new figure to plot in (A9)
% - set(...,'MapCenter') names the map axes instead of gca (MUST 11, M1)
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
%   %   ID (plotRoad:plotLL:...); the LLdata error's ID was
%   %   fcn_plotRoad_plotLL:badLLdata
%   % * Every plotting call is given the figure or map axes handle (was
%   %   gca and calls with no handle)
%   % * No change to what is plotted
% - LLdata with no figure number plots nothing and opens no figure; before,
%   % it called figure([]) and stopped with an error (bug B008, Q054 A)
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - New Name=Value option Axes: plots into the map axes given, so one
%   % figure can hold several maps (W021, Q062 B, D034). No figure is
%   % opened or brought to the front then. Every existing call works as
%   % before

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
% Only FigNum is a Name=Value option (a PlotFormat option would make an
% old call such as fcn_plotRoad_plotLL(LL, 'p', 5) ambiguous: MATLAB also
% accepts a shortened option name). FigNum has no default here, unlike the
% template: this function treats a figure number given as [] (open a new
% figure) differently from no figure number at all, so it must know
% whether FigNum= was given. nargin counts only the positional inputs.
% Axes is safe as an option name: no format string starts with "a".
arguments
    LLdata = []             % [Latitude Longitude ...] points; [] for none
    plotFormat = []         % Plot style; [] for the default, black
    figNum = []             % Older form of FigNum, kept for existing calls
    options.FigNum          % Figure to plot into; [] for a new figure, -1 for fast mode
    options.Axes = []       % Map axes to plot into; [] to use the figure's
end

% Use the figure number from whichever form was given. nInputs is the
% number of inputs as the older positional form would count them, so the
% checks below that depend on which inputs were given work for both forms
nInputs = nargin;
if isfield(options,'FigNum')
    if nargin>=3
        error('plotRoad:plotLL:figNumTwice', ...
            'Give the figure number either as the 3rd input or as FigNum=, not both.');
    end
    figNum = options.FigNum;
    nInputs = 3;
end

% Map axes given? Then they are the place to plot, whatever the figure
axesTarget = options.Axes;
flag_use_axes = ~isempty(axesTarget);

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the figure number is given
% as -1, which is not a valid figure number.
flag_max_speed = 0;
if (nInputs==3 && isequal(figNum,-1))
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

% The number of inputs is checked by the arguments block above

% Check for empty inputs - this just initializes the plot
% Default is to NOT make a new plot, which will clear the plot and start a new plot
flag_make_new_plot = 0;
if 0 == nInputs
    flag_make_new_plot = 1;
end

% Check the data input
flag_plot_data = 0; % Default is not to plot the data
dataToPlot = [];
if 1 <= nInputs
    % Check to see if data is being plotting. If it is not, then we
    % need to replot the figure
    if ~isempty(LLdata)
        dataToPlot = LLdata;
        flag_plot_data = 1;
    else
        % No data is given - must be a new plot
        flag_make_new_plot = 1;
    end
end

% Check the LLdata input: numbers, with latitude and longitude in the
% first two columns (more columns are allowed, as the header says). The
% checks are MATLAB's own, written out here (function template v1.2)
if (0==flag_max_speed) && (1==flag_check_inputs) && ~isempty(dataToPlot)
    if ~isnumeric(dataToPlot) || size(dataToPlot,2)<2
        error('plotRoad:plotLL:badLLdata', ...
            'LLdata must be numbers with at least 2 columns [Latitude Longitude]; got %d column(s).', size(dataToPlot,2));
    end
end

% Check the Axes input: one set of map axes, still open, and in the figure
% named by the figure number if one was given too
if (0==flag_max_speed) && (1==flag_check_inputs) && flag_use_axes
    if ~isscalar(axesTarget) || ~isgraphics(axesTarget) || ~isa(axesTarget,'matlab.graphics.axis.GeographicAxes')
        error('plotRoad:plotLL:badAxes', ...
            'Axes must be one set of open map axes (made by geoaxes).');
    end
    axesFigure = ancestor(axesTarget,'figure');
    if nInputs>=3 && ~isempty(figNum) && ~isequal(figNum, axesFigure.Number) && ~isequal(figNum, axesFigure)
        error('plotRoad:plotLL:axesNotInFigure', ...
            'The Axes given are not in the figure given as the figure number.');
    end
end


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
    error('plotRoad:plotLL:badPlotFormat', ...
        'plotFormat must be a format string of up to 4 characters (such as ''b-''), an RGB color [r g b], or a structure of line properties.');
end


% Default is to make a plot - this starts the plotting process. In fast
% mode (figNum = -1) nothing is plotted and no figure is opened.
flag_do_plots = 1;
if 1==flag_max_speed
    flag_do_plots = 0;
    flag_make_new_plot = 0;
end
temp = figNum;
figNum = []; % Initialize the figure number to be empty
if (0==flag_max_speed) && flag_use_axes
    % Map axes given: plot into them; no figure is opened. The figure that
    % holds them stands in for the figure number
    figNum = ancestor(axesTarget,'figure');
elseif (0==flag_max_speed) && (3<= nInputs)
    if ~isempty(temp)
        figNum = temp;
    else % An empty figure number is given by user, so we have to open a new one
        % create new figure with next default index
        figNum = figure;
        flag_make_new_plot = 1;
    end
end

% Is the figure number still empty? If so, then we need to open a new
% figure
if flag_make_new_plot && isempty(figNum)
    % create new figure with next default index
    figNum = figure;
end

% Data given with no figure number: plot nothing and open no figure, as
% the other PlotRoad functions do (bug B008, Q054 A). Before, this called
% figure([]) and stopped with an error.
if isempty(figNum)
    flag_do_plots = 0;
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
h_geoplot = 0;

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
    % check whether the figure already has data. The figure's current axes
    % are used by handle (was gca); if the figure has no axes yet, or only
    % empty ones, it is set up as a new map
    if flag_use_axes
        % The map axes given; figure() is not called, so no figure is
        % brought to the front
        axesHandle = axesTarget;
    else
        figHandle = figure(figNum);
        axesHandle = get(figHandle,'CurrentAxes');
    end
    if isempty(axesHandle) || isempty(axesHandle.Children)
        flag_make_new_plot = 1;
    end

    % Check to see if we are forcing image alignment via Lat and Lon shifting,
    % when doing geoplot. This is added because the geoplot images are very, very
    % slightly off at the test track, which is confusing when plotting data
    % above them.
    offset_Lat = 0; % Default offset
    offset_Lon = 0; % Default offset
    MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LAT = getenv("MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LAT");
    MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LON = getenv("MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LON");
    if ~isempty(MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LAT) && ~isempty(MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LON)
        offset_Lat = str2double(MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LAT);
        offset_Lon  = str2double(MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LON);
    end

    if flag_make_new_plot
        %clf;
        % set up new plot, clear the figure, and initialize the

        % Map axes to plot into: the figure's current axes if they are
        % already map axes; else new map axes, in place of empty ordinary
        % axes (as geoplot with no handle did before)
        if isempty(axesHandle) || ~isa(axesHandle,'matlab.graphics.axis.GeographicAxes')
            if ~isempty(axesHandle) && isempty(axesHandle.Children)
                delete(axesHandle);
            end
            axesHandle = geoaxes('Parent',figHandle);
        end


        % Plot the base station with a green star? This sets up the figure for
        % the first time, including the zoom into the test track area.
        if isempty(dataToPlot) % || length(dataToPlot(:,1))>1
            % PLOT STAR?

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

            h_tempGeoplot = geoplot(axesHandle, reference_latitude+offset_Lat, reference_longitude+offset_Lon, '*','Color',[0 1 0],'Linewidth',3,'Markersize',10);
		else
			% PLOT NO STAR?

            % h_tempGeoplot = geoplot(dataToPlot(1,1)+offset_Lat, dataToPlot(1,2)+offset_Lon, '*','Color',[0 1 0],'Linewidth',3,'Markersize',10);
            h_tempGeoplot = geoplot(axesHandle, nan, nan, '*','Color',[0 1 0],'Linewidth',3,'Markersize',10);
            firstNotNaNIndex = find(~isnan(dataToPlot(:,1)),1);
            % Centre the map on the data, naming the map axes (MUST 11)
            set(axesHandle,'MapCenter',dataToPlot(firstNotNaNIndex,1:2));
        end

        set(axesHandle,'ZoomLevel',16.375);
        try
            geobasemap(axesHandle,'satellite');

        catch
            warning('Unable to load satellite view. Defaulting to OpenStreetMap view.')
            geobasemap(axesHandle,'openstreetmap');
        end
        geotickformat(axesHandle,'-dd');
        hold(axesHandle,'on');
    end

	% Plotting any data?
    if flag_plot_data
        NplotPoints = length(dataToPlot(:,1));


        % make plots
        if formatting_type==1
            finalPlotFormat = fcn_DebugTools_extractPlotFormatFromString(plotFormat, (-1));
        elseif formatting_type==2
            finalPlotFormat.Color = plotFormat;
        elseif formatting_type==3
            finalPlotFormat = plotFormat;
        else
            % Cannot happen: formatting_type is set to 1, 2 or 3 above
            error('plotRoad:plotLL:badPlotFormat', 'Unknown plot type');
        end

        % If plotting only one point, make sure point style is filled
        if isscalar(dataToPlot)
            if ~isfield(plotFormat,'Marker') || strcmp(plotFormat.Marker,'none')
                finalPlotFormat.Marker = '.';
                finalPlotFormat.LineStyle = 'none';
            end
        end

        % Do plot
        if flag_make_new_plot && ~isempty(dataToPlot)
            h_geoplot = h_tempGeoplot;
            set(h_geoplot,'LatitudeData',dataToPlot(:,1)+offset_Lat, 'LongitudeData',dataToPlot(:,2)+offset_Lon,'LineStyle','-','Marker','none');
        else
            h_geoplot = geoplot(axesHandle, dataToPlot(:,1)+offset_Lat,dataToPlot(:,2)+offset_Lon);
        end

        % if ~isnan(dataToPlot(end,1:2))
        %     set(gca,'MapCenter',dataToPlot(end,1:2));
        % end

        % Fix attributes
        list_fieldNames = fieldnames(finalPlotFormat);
        for ith_field = 1:length(list_fieldNames)
            thisField = list_fieldNames{ith_field};
            h_geoplot.(thisField) = finalPlotFormat.(thisField);
        end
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

