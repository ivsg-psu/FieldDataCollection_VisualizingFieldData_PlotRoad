function [h_geoplot, indiciesInEachPlot] = fcn_plotRoad_plotLLI(LLIdata, plotFormat, colorMap, figNum, options)
%fcn_plotRoad_plotLLI    geoplots Latitude and Longitude data with intensiy color mapping
%
% FORMAT:
%
%      [h_geoplot, indiciesInEachPlot] = fcn_plotRoad_plotLLI(LLIdata, (plotFormat), (colorMap), FigNum=(figNum))
%
%      The older form, with figNum as the 4th input, still works and gives
%      the same result:
%      [h_geoplot, indiciesInEachPlot] = fcn_plotRoad_plotLLI(LLIdata, (plotFormat), (colorMap), (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%      LLIdata: an [Nx3] matrix of data to plot, where N is the number of
%      points (at least 1). Each row of data correspond
%      to the [Latitude Longitude] coordinate of the point to plot in the
%      1st and 2nd column, and intensity in the 3rd column. NaN values are
%      allowed. If the
%      intensity is not scaled between 0 and 1, then it is converted to 0
%      and 1 via the following: Iconverted = (I - Imin)/(Imax-Imin)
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
%            handle, for example: h_geoplot = plot(1:10); get(h_geoplot)
%          If a color is specified, a colormap is created using this value
%          as 100%, to white as 0% - This supercedes any colormap.  If no
%          color or colormap is specified, then the default color is used.
%          If no color is specified, but a colormap is given, the colormap
%          is used.
%
%      colorMap: a string specifying the colormap for the plot, default is
%      to use the current colormap
%
%      FigNum (Name=Value option; or figNum as the 4th input, the older
%      form): a figure number to plot results. If empty ([], the default),
%      nothing is plotted. If set to -1, skips any input checking or
%      debugging, no figures will be generated, and sets up code to
%      maximize speed. Give it in only one of the two forms: giving both
%      is an error.
%
%      Axes (Name=Value option): map axes (geoaxes) to plot into, for a
%      figure that holds more than one map or a map beside other plots.
%      Giving Axes asks for a plot, so FigNum may be left out; if given,
%      it must be the number of the figure that holds the axes (-1 still
%      means fast mode: nothing is plotted). No figure is brought to the
%      front.
%
%      IntensityRange (Name=Value option): [low high], the intensity of
%      the first and of the last color, in the data's own units (for
%      example [0 40] for speeds in mph). Values outside it take the end
%      colors. Default []: the data's own range, as before (see LLIdata).
%      Use it so that several plots share one color scale.
%
%      IntensityLabel (Name=Value option): text; when given, a colorbar
%      with this label is added beside the map, its scale in the data's
%      own units (IntensityRange, else the data's range). Default "": no
%      colorbar.
%
%      (The option names start with "I", not "V" or "C": MATLAB accepts a
%      shortened option name, so an old call with the format 'v' or 'c'
%      would be read as an option.)
%
% OUTPUTS:
%
%      h_geoplot: the handle to the plotting results, with one handle per
%      colormap entry.
%
%     indiciesInEachPlot: a cell array for each colormap entry listing
%     which indicies were plotted in that color
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:plotLLI:badLLIdata     LLIdata is not an [Nx3] numeric
%                                      matrix
%      plotRoad:plotLLI:badPlotFormat  plotFormat is not a format string,
%                                      an RGB color or a structure
%      plotRoad:plotLLI:figNumTwice    the figure number was given both as
%                                      the 4th input and as FigNum=
%      plotRoad:plotLLI:badAxes        Axes is not one set of map axes
%                                      (geoaxes)
%      plotRoad:plotLLI:axesNotInFigure  Axes and a figure number were
%                                      both given, and the axes are in
%                                      another figure
%      plotRoad:plotLLI:badIntensityRange  IntensityRange is not [low
%                                      high] with high above low
%      plotRoad:plotLLI:badIntensityLabel  IntensityLabel is not text
%
% DEPENDENCIES:
%
%      fcn_DebugTools_extractPlotFormatFromString
%      fcn_plotRoad_plotLL
%
% EXAMPLES:
%
%       See the script:
% 
%       script_test_fcn_plotRoad_plotLLI 
%  
%       for a full test suite.
%
% This function was written on 2024_08_12 by Sean Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY
% 
% 2024_08_12 - Sean Brennan
% - Created function by copying out of load script in Geometry library
% 
% 2024_09_12 - Sean Brennan
% - Bug fix on input arguments
% 
% 2025_11_01 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
% 
% 2025_11_06 - Aneesh Batchu
% - Modified debug options to handle NaNs in the inputs
%
% 2026_12_09 - S. Brennan, drafted with Claude
% - Default color: no longer read with gcf/gca, which opened a figure even
%   when nothing was plotted (A20) and stopped with "Unrecognized ...
%   flag_make_new_plot" when the figure already had a plot (A21)
% - A colorMap given by name is looked up without colormap(), which
%   opened a figure (A19)
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Header: FORMAT names the first input LLIdata, as in the code (was
%   LLdata); DEPENDENCIES lists the functions called (was plotXY, which
%   is not called) (W011, H4)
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
%   %   ID (plotRoad:plotLLI:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster
%   % * Header: LLIdata is [Nx3], as the check has always required (it
%   %   said 3 or more columns)
%   % * No change to what is plotted
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - New Name=Value option Axes: plots into the map axes given, through
%   % fcn_plotRoad_plotLL's own Axes option, so one figure can hold
%   % several maps (W021, Q062 B, D034). Every existing call works as
%   % before
% - New Name=Value options IntensityRange (a fixed color scale in the
%   % data's units) and IntensityLabel (a colorbar with that scale)
%   % (W021, piece P4)

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
% Only FigNum is a Name=Value option: other options would make some older
% calls ambiguous, since MATLAB also accepts a shortened option name; no
% format string or colormap name starts with 'fi', so FigNum cannot be
% confused with one (W025 probe). Axes is safe for the same reason: no
% format string, and no colormap name, is a shortened form of "Axes" ("a",
% "ax", "axe"); "autumn" is not.
arguments
    LLIdata
    plotFormat = []         % Plot style; [] for the default
    colorMap = []           % Colormap name or matrix; [] for the default
    figNum = []             % Older form of FigNum, kept for existing calls
    options.FigNum = []     % Figure to plot into; [] for no plot, -1 for fast mode
    options.Axes = []       % Map axes to plot into; [] to use the figure's
    options.IntensityRange = []     % [low high] intensity of the first and last color; [] for the data's own
    options.IntensityLabel = ""     % Colorbar label; "" for no colorbar
end
axesTarget = options.Axes;
flag_use_axes = ~isempty(axesTarget);

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:plotLLI:figNumTwice', ...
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

        % Check the LLIdata input: numbers in exactly 3 columns, at least
        % one row. NaN is allowed. The checks are MATLAB's own, written
        % out here: much faster than a general checking function, and no
        % library is needed (function template v1.2)
        if ~isnumeric(LLIdata) || ~ismatrix(LLIdata) || size(LLIdata,2)~=3 || size(LLIdata,1)<1
            error('plotRoad:plotLLI:badLLIdata', ...
                'LLIdata must be an N x 3 numeric matrix [Latitude Longitude Intensity], with N of at least 1.');
        end

        % Check the Axes input: one set of map axes, still open, and in
        % the figure named by the figure number if one was given too
        if flag_use_axes
            if ~isscalar(axesTarget) || ~isgraphics(axesTarget) || ~isa(axesTarget,'matlab.graphics.axis.GeographicAxes')
                error('plotRoad:plotLLI:badAxes', ...
                    'Axes must be one set of open map axes (made by geoaxes).');
            end
            axesFigure = ancestor(axesTarget,'figure');
            if ~isempty(figNum) && ~isequal(figNum, axesFigure.Number) && ~isequal(figNum, axesFigure)
                error('plotRoad:plotLLI:axesNotInFigure', ...
                    'The Axes given are not in the figure given as the figure number.');
            end
        end

        % IntensityRange: [] or two numbers, low then high
        if ~isempty(options.IntensityRange) && (~isnumeric(options.IntensityRange) || numel(options.IntensityRange)~=2 ...
                || any(~isfinite(options.IntensityRange)) || options.IntensityRange(2)<=options.IntensityRange(1))
            error('plotRoad:plotLLI:badIntensityRange', ...
                'IntensityRange must be [low high], two numbers with high above low.');
        end

        % IntensityLabel: one piece of text
        if ~((ischar(options.IntensityLabel) && (isrow(options.IntensityLabel) || isempty(options.IntensityLabel))) ...
                || (isstring(options.IntensityLabel) && isscalar(options.IntensityLabel)))
            error('plotRoad:plotLLI:badIntensityLabel', ...
                'IntensityLabel must be text (the colorbar''s label), or "" for no colorbar.');
        end
    end
end


% Does user want to specify plotFormat?
% plotFormat = 'k';
plotFormatInput = plotFormat;
plotFormat = [];
if ~isempty(plotFormatInput)
    if ischar(plotFormatInput) && length(plotFormatInput)<=4
        plotFormat = fcn_DebugTools_extractPlotFormatFromString(plotFormatInput,(-1));
    elseif isnumeric(plotFormatInput)  % Numbers are a color style
        plotFormat.Color = plotFormatInput;
    elseif isstruct(plotFormatInput)  % Structures give properties
        plotFormat = plotFormatInput;
    else
        error('plotRoad:plotLLI:badPlotFormat', ...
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
if (0==flag_max_speed) && (~isempty(figNum) || flag_use_axes)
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

NplotPoints = length(LLIdata(:,1));
indiciesPlotted = (1:NplotPoints)';

% Check the user entries
LLdata = LLIdata(:,1:2);
rawIdata = LLIdata(:,3);

maxI = max(rawIdata);
minI = min(rawIdata);
if ~isempty(options.IntensityRange)
    % The caller's range: its low end is the first color, its high end
    % the last; values outside it take the end colors
    rangeLow = options.IntensityRange(1);
    rangeHigh = options.IntensityRange(2);
    Idata = min(max((rawIdata - rangeLow)/(rangeHigh - rangeLow), 0), 1);
    colorbarLimits = [rangeLow rangeHigh];
elseif maxI>1 || minI<0
    Idata = (rawIdata - minI)/(maxI - minI);
    colorbarLimits = [minI maxI];
else
    Idata = rawIdata;
    colorbarLimits = [0 1];
end

% Check the colorMap
if isempty(colorMapToUse)
    if isfield(plotFormat,'Color')
        colorToScale = plotFormat.Color;
    else
        % Find the next color: from the target figure's axes if they
        % already exist, else MATLAB's first default color. gcf and gca are
        % not used: they open a figure even when nothing is plotted (A20),
        % and the old code stopped when the figure already had a plot (A21)
        colors = get(groot,'DefaultAxesColorOrder');
        index  = 1;
        existingAxes = [];
        if 1==flag_do_plots && flag_use_axes
            existingAxes = axesTarget;
        elseif 1==flag_do_plots && ishghandle(figNum)
            existingAxes = get(figNum,'CurrentAxes');
        end
        if ~isempty(existingAxes) && isprop(existingAxes,'ColorOrderIndex')
            colors = get(existingAxes,'ColorOrder');
            index  = get(existingAxes,'ColorOrderIndex');
        end
        colorToScale = colors(index,:);
    end
    ratios = linspace(0,1,8)';

    colorMapToUse = (1-ratios)*colorToScale + ratios*[1 1 1];
end

% Reformat the XY data if line formats are given (not points)
if isfield(plotFormat,'LineStyle') && NplotPoints>1 && ~strcmpi(plotFormat.LineStyle,'none')
    Lat_dataPadded = [LLdata(1:end-1,1)'; LLdata(2:end,1)'; nan(1,NplotPoints-1)];
    Lon_dataPadded = [LLdata(1:end-1,2)'; LLdata(2:end,2)'; nan(1,NplotPoints-1)];
    I_dataPadded = [Idata(1:end-1,1)'; Idata(1:end-1,1)'; Idata(1:end-1,1)'];
    indicies_dataPadded = [indiciesPlotted(1:end-1,1)'; indiciesPlotted(1:end-1,1)'; indiciesPlotted(1:end-1,1)'];

    Lat_data = reshape(Lat_dataPadded,[],1);
    Lon_data = reshape(Lon_dataPadded,[],1);
    I_data = reshape(I_dataPadded,[],1);
    indicies_data = reshape(indicies_dataPadded,[],1);
else
    plotFormat.Marker = '.';
    plotFormat.LineStyle = 'none';
    Lat_data = LLdata(:,1);
    Lon_data = LLdata(:,2);   
    I_data = Idata;
    indicies_data = indiciesPlotted;
end

% Initialize the output
Ncolors = length(colorMapToUse(:,1));
h_geoplot = nan(Ncolors,1);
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
    plottedAxes = [];   % the map axes, once something is plotted

    for ith_color = 1:Ncolors
        h_geoplot(ith_color,1) = nan;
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
            X_data_selected = Lat_data(plotting_indicies,:);
            Y_data_selected = Lon_data(plotting_indicies,:);

            % Do the plotting
            if flag_use_axes
                % Into the map axes given (no figure is brought to the front)
                thisLine = fcn_plotRoad_plotLL([X_data_selected Y_data_selected], (tempPlotFormat), Axes=axesTarget);
            else
                thisLine = fcn_plotRoad_plotLL([X_data_selected Y_data_selected], (tempPlotFormat), (figNum));
            end
            h_geoplot(ith_color,1) = thisLine;
            % The map axes plotted into, kept as an object (h_geoplot
            % holds the handles as plain numbers, as it always has)
            plottedAxes = thisLine.Parent;

            % Save the indicies
            indiciesInEachPlot{ith_color} = indicies_data(plotting_indicies,:);
        end
    end

    % A colorbar, if a label was asked for: the same colors, with the
    % intensity values (not 0 to 1) on its scale
    if strlength(string(options.IntensityLabel))>0 && ~isempty(plottedAxes)
        colormap(plottedAxes, colorMapToUse);
        clim(plottedAxes, colorbarLimits);
        colorBar = colorbar(plottedAxes);
        colorBar.Label.String = char(options.IntensityLabel);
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



