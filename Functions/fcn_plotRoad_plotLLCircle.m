function [h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, plotFormat, colorMapStringOrMatrix, maxColorsAngles, figNum, options)
%fcn_plotRoad_plotLLcircle    geoplots a circle
%
% FORMAT:
%
%      [h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), FigNum=(figNum))
%
%      The older form, with figNum as the 6th input, still works and gives
%      the same result:
%      [...] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%      LLcenter: a [1x3] vector of numbers, [Latitude Longitude Altitude],
%      the circle center to plot (its first 2 columns are used). No NaN.
%
%      radius: an [1x1] scalar of the radius to plot, in meters (no NaN)
%      
%      (OPTIONAL INPUTS)
%
%      plotFormat: one of the following:
%      
%          * a format string, e.g. 'b-', that dictates the plot style.
%          a colormap is created using this color value as 100%, with only
%          one color output, and one plot at the radius specified.
%          * a [1x3] color vector specifying the [R G B] ratios from 0 to 1
%          * a structure whose subfields for the plot properties to change, for example:
%            plotFormat.LineWideth = 3;
%            plotFormat.MarkerSize = 10;
%            plotFormat.Color = [1 0.5 0.5];
%            A full list of properties can be found by examining the plot
%            handle, for example: h_geoplot = plot(1:10); get(h_geoplot)
%          If a color is specified, a colormap is created with the
%          specified [1x3] color vector - this supercedes any colormap.  If
%          no color or colormap is specified, then the default current
%          colormap color is used. If no color is specified, but a colormap
%          is given, the colormap is used.
%
%      colorMapStringOrMatrix: a string specifying the colormap for the
%      plot, or a matrix of colors defining a colormap. The default is to
%      use the current colormap. If a colormap is calculated (see
%      plotFormat optiosn above), it is created using the given color value
%      as 100%, to grey as 0%, using 8 levels. For a colormap matrix, a
%      separate circle ring is calculated at a radii at each color, with
%      the colors proportional to distance from the center.
%
%      maxColorsAngles: the maximum allowable number of colors and angles
%      to use in a colormap to populate concentric circles; the number of
%      "rings" produced will be min(maxColorsAngles(1),length(colorMap(:,1)). Most
%      colormaps are 256 colors, producing a very dense ring set. By
%      setting maxColors to a lower value, such as 64 or 32, faster
%      plotting speeds can be achieved. The default maxColors value is 64.
%
%      FigNum (Name=Value option; or figNum as the 6th input, the older
%      form): a figure number to plot results. If empty ([], the default),
%      nothing is plotted. If set to -1, skips any input checking or
%      debugging, no figures will be generated, and sets up code to
%      maximize speed. Give it in only one of the two forms: giving both
%      is an error.
%
% OUTPUTS:
%
%      h_geoplot: the handle to the plotting results, with one handle per
%      colormap entry.
%
%      AllLatData, AllLonData: a [RxA] matrix of Latitude or Longitude
%      respectively, where R is the number of rings (one for each color of
%      the colormap), and A are the angles of the circle.
%
%      AllXData, AllYData: a [RxA] matrix of the X and Y components of the
%      ENU data,  respectively, where R is the number of rings (one for
%      each color of the colormap), and A are the angles of the circle.
%
%      ringColors: a [Rx3] matrix specifying the color used for each ring
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:plotLLCircle:badLLcenter     LLcenter is not a [1x3]
%                                            numeric vector without NaN
%      plotRoad:plotLLCircle:badRadius       radius is not one number
%                                            (no NaN)
%      plotRoad:plotLLCircle:badPlotFormat   plotFormat is not a format
%                                            string, an RGB color or a
%                                            structure
%      plotRoad:plotLLCircle:figNumTwice     the figure number was given
%                                            both as the 6th input and as
%                                            FigNum=
%
% DEPENDENCIES:
%
%      fcn_DebugTools_extractPlotFormatFromString
%      fcn_plotRoad_plotLL, fcn_plotRoad_reduceColorMap
%      GPS class (GPSClass library), for the ENU to latitude-longitude
%      conversion
%
% EXAMPLES:
%
%       See the script:
% 
%       script_test_fcn_plotRoad_plotLLCircle 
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
% 2025_11_01 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
% 
% 2025_11_13 - Sean Brennan
% - Bug fix due to LLA being shaped wrong, due to GPS library being out of
%    % date previously
% 
% 2026_02_03 - Sean Brennan
% - In fcn_plotRoad_plotLLCircle
%   % * Fixed bug where rows/cols of LLA data are swapped
%
% 2026_12_09 - S. Brennan, drafted with Claude
% - Default color: no longer read with gcf/gca, which opened a figure even
%   when nothing was plotted (A20) and stopped with "Unrecognized ...
%   flag_make_new_plot" when the figure already had a plot (A21)
% - A colorMap given by name is looked up without colormap(), which
%   opened a figure (A19)
% - set(...,'MapCenter') names the map axes instead of gca (MUST 11, M2)
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Header: FORMAT names the first input LLcenter, as in the code (was
%   LL_center); DEPENDENCIES lists the functions called (was plotXY, which
%   is not called) (W011, H7)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added the "IVSG template: function v1.0" line, after a check of
%   % its layout against function template v1.0 (template v1.6 move,
%   % W012, D021)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025, D028, D029, D030):
%   % * Inputs are declared in an arguments block; FigNum= is a new
%   %   Name=Value option, and figNum as the 6th input still works
%   % * Input checks use MATLAB's own functions, each error with its own
%   %   ID (plotRoad:plotLLCircle:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster
%   % * Header: LLcenter is [1x3], as the check has always required (it
%   %   said [1x2+])
%   % * No change to what is plotted

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
% Only FigNum is a Name=Value option: other options would make some older
% calls ambiguous, since MATLAB also accepts a shortened option name; no
% format string or colormap name starts with 'fi', so FigNum cannot be
% confused with one (W025 probe).
arguments
    LLcenter
    radius
    plotFormat = []                 % Plot style; [] for the default
    colorMapStringOrMatrix = []     % Colormap name or matrix; [] for the default
    maxColorsAngles = []            % Most rings (and angles); [] for the default, 64
    figNum = []                     % Older form of FigNum, kept for existing calls
    options.FigNum = []             % Figure to plot into; [] for no plot, -1 for fast mode
end

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:plotLLCircle:figNumTwice', ...
            'Give the figure number either as the 6th input or as FigNum=, not both.');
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

        % Check the LLcenter input: one row of 3 numbers, no NaN. The
        % checks are MATLAB's own, written out here: much faster than a
        % general checking function, and no library is needed (function
        % template v1.2)
        if ~isnumeric(LLcenter) || ~isequal(size(LLcenter),[1 3]) || any(isnan(LLcenter))
            error('plotRoad:plotLLCircle:badLLcenter', ...
                'LLcenter must be a 1 x 3 vector of numbers [Latitude Longitude Altitude], with no NaN.');
        end

        % Check the radius input: one number, no NaN
        if ~isnumeric(radius) || ~isscalar(radius) || isnan(radius)
            error('plotRoad:plotLLCircle:badRadius', ...
                'radius must be one number (in meters), not NaN.');
        end
    end
end


% Does user want to specify plotFormat?
% plotFormat = 'k';
plotFormatInput = plotFormat;
plotFormat = [];
flag_plot_many_colors = 0;
if ~isempty(plotFormatInput)
    if ischar(plotFormatInput) && length(plotFormatInput)<=4
        plotFormat = fcn_DebugTools_extractPlotFormatFromString(plotFormatInput, (-1));
    elseif isnumeric(plotFormatInput)  % Numbers are a color style
        plotFormat.Color = plotFormatInput;
        flag_plot_many_colors = 1;
    elseif isstruct(plotFormatInput)  % Structures give properties
        plotFormat = plotFormatInput;
        flag_plot_many_colors = 1;
    else
        error('plotRoad:plotLLCircle:badPlotFormat', ...
            'plotFormat must be a format string of up to 4 characters (such as ''b-''), an RGB color [r g b], or a structure of line properties.');
    end
end


% Does user want to specify colorMapStringOrMatrixToUse?
colorMapStringOrMatrixToUse = [];
if ~isempty(colorMapStringOrMatrix)
    colorMapStringOrMatrixToUse = colorMapStringOrMatrix;
    if ischar(colorMapStringOrMatrixToUse) || isstring(colorMapStringOrMatrixToUse)
        % Look up the colormap by its function name (hot, turbo, ...),
        % 256 colors. colormap(name) is not used: it opens a figure
        % even when nothing is plotted (A19).
        colorMapStringOrMatrixToUse = feval(char(colorMapStringOrMatrixToUse), 256);
    end
    flag_plot_many_colors = 1;
end

% Does user want to specify maxColors?
if isempty(maxColorsAngles)
    maxColorsAngles = 64;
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

%% Check the colorMapStringOrMatrix - this will determine how many circles we need to make
if isempty(colorMapStringOrMatrixToUse)
    if isfield(plotFormat,'Color')
        colorToScale = plotFormat.Color;
    else
        % Find the next color: from the target figure's axes if they
        % already exist, else MATLAB's first default color. gcf and gca are
        % not used: they open a figure even when nothing is plotted (A20),
        % and the old code stopped when the figure already had a plot (A21)
        colors = get(groot,'DefaultAxesColorOrder');
        index  = 1;
        if 1==flag_do_plots && ishghandle(figNum)
            existingAxes = get(figNum,'CurrentAxes');
            if ~isempty(existingAxes) && isprop(existingAxes,'ColorOrderIndex')
                colors = get(existingAxes,'ColorOrder');
                index  = get(existingAxes,'ColorOrderIndex');
            end
        end
        colorToScale = colors(index,:);
    end
end


% Is a fade-out needed?
if 0 == flag_plot_many_colors
    colorMapStringOrMatrixToUse = colorToScale;
    maxColorsAngles(1) = 1;
elseif isempty(colorMapStringOrMatrixToUse)
    ratios = linspace(0,1,maxColorsAngles(1))';

    % Create transition into a grey, 
    fadeGrey = 0.5*[1 1 1];
    colorMapStringOrMatrixToUse = (1-ratios)*colorToScale + ratios*fadeGrey;
end

% How many colors do we have?
% Rcolors = length(colorMapStringOrMatrixToUse(:,1)); 
% if Rcolors>maxColorsAngles(1)
%     reducedIndicies = round(linspace(1,Rcolors,maxColorsAngles(1)));
%     ringColors = colorMapStringOrMatrixToUse(reducedIndicies,:);
%     Rcolors = maxColorsAngles(1);
% else
%     ringColors = colorMapStringOrMatrixToUse;
% end

% Automatically convert to correct colorMap.
ringColors = fcn_plotRoad_reduceColorMap(colorMapStringOrMatrixToUse, maxColorsAngles(1), -1);
Rcolors = length(ringColors(:,1));

%% Convert LLA data to ENU to perform radius calculations
% Create a GPS object with the reference latitude, longitude, and altitude

% Get the reference LLA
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

% Open a GPS class object
gps_object = GPS(reference_latitude, reference_longitude, reference_altitude);

% Find the ENU coordinates of the center of the circle
ENU_center  = gps_object.WGSLLA2ENU(LLcenter(:,1), LLcenter(:,2), 0);
% Make sure it's a row vector
if size(ENU_center,2)==1 && size(ENU_center,1)>1
    ENU_center = ENU_center';
end

%% Calculate each circle's coordinates

% There is a circle for every color, but the radius gets larger
radii = linspace(0,radius,Rcolors+1)';

% Drop the zero radius - this isn't useful
radii = radii(2:end,1);

% Generate theta values at every 4 degrees as a row vector (1xM)
numThetas = 91;

% Did user give a max angle value?
if length(maxColorsAngles)>1
    numThetas = maxColorsAngles(2)+1;
end

theta = linspace(0, 2*pi, numThetas); 

% Generate X and Y data as R rows by A columns
AllXData = ones(Rcolors,numThetas)*ENU_center(1) + radii*cos(theta);
AllYData = ones(Rcolors,numThetas)*ENU_center(2) + radii*sin(theta);

% Generate the LLA data
AllLatData = nan(Rcolors,numThetas);
AllLonData = nan(Rcolors,numThetas);


for ith_color = 1:Rcolors
    % Convert the ENU coordinates back into LLA coordinates
    lla_coords = gps_object.ENU2WGSLLA([AllXData(ith_color,:)' AllYData(ith_color,:)' zeros(numThetas,1)]');
    AllLatData(ith_color,:) = lla_coords(:,1)';
    AllLonData(ith_color,:) = lla_coords(:,2)';
end


% AllLatData, AllLonData, AllXData, AllYData, ringColors

%% Initialize the output handles
h_geoplot = nan(Rcolors,1);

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

    % Is plotFormat filled? If not, set defaults
    if isempty(plotFormat) || ~isfield(plotFormat,'LineStyle') || ~isfield(plotFormat,'LineWidth')
        if ~isfield(plotFormat,'LineStyle') 
            plotFormat.LineStyle = '-';
        end
        if ~isfield(plotFormat,'LineWidth')
            plotFormat.LineWidth = 3;
        end
    end

    % Center plot on circle center
    h_geoplot = fcn_plotRoad_plotLL((LLcenter(1,1:2)), (plotFormat), (figNum));
    set(ancestor(h_geoplot,'geoaxes'),'MapCenter',LLcenter(1,1:2));

    for ith_color = Rcolors:-1:1

        % Append the color to the current plot format
        tempPlotFormat = plotFormat;
        tempPlotFormat.Color = ringColors(ith_color,:);

        % Update the X and Y data to select only the points in this
        % color
        X_data_selected = AllLatData(ith_color,:)';
        Y_data_selected = AllLonData(ith_color,:)';

        % Do the plotting
        h_geoplot(ith_color,1)  = fcn_plotRoad_plotLL([X_data_selected Y_data_selected], (tempPlotFormat), (figNum));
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



