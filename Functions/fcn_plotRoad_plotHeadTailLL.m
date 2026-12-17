function fcn_plotRoad_plotHeadTailLL(LLdata, optionalInput2, optionalInput3, options)
%fcn_plotRoad_plotHeadTailLL    marks the start (head, green circle) and end (tail, red X) of LL data on a map
%
% FORMAT:
%
%      fcn_plotRoad_plotHeadTailLL(LLdata, (plotFormat), FigNum=(figNum))
%
%      The older forms still work and give the same result, so that
%      existing calls do not break (D029); they will be removed once no
%      code uses them:
%      fcn_plotRoad_plotHeadTailLL(LLdata, (plotFormat), (figNum))
%      fcn_plotRoad_plotHeadTailLL(LLdata, figNum, (plotFormat))   (the order used before 2026_12_17)
%
% INPUTS:
%
%      LLdata: an [Nx3] matrix of data to plot, where N is the number of
%      points. Each row holds the [Latitude Longitude Altitude] of a point;
%      the 1st and 2nd columns are plotted. NaN values are allowed.
%
%      (OPTIONAL INPUTS)
%
%      FigNum (Name=Value option; or figNum as an input, the older forms):
%      a figure number to plot results. If empty or not given, nothing is
%      plotted (the head and tail are only marks on a plot). If set to -1,
%      skips any input checking or debugging, no figures will be
%      generated, and sets up code to maximize speed. Give it in only one
%      of the two forms: giving both is an error.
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
% OUTPUTS:
%
%      none
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:plotHeadTailLL:badLLdata      LLdata is not an [Nx3]
%                                             numeric matrix
%      plotRoad:plotHeadTailLL:badPlotFormat  plotFormat is not a format
%                                             string, an RGB color or a
%                                             structure
%      plotRoad:plotHeadTailLL:figNumTwice    the figure number was given
%                                             both as an input and as
%                                             FigNum=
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
%       script_test_fcn_plotRoad_plotHeadTailLL 
%  
%       for a full test suite.
%
% This function was written on 2024_08_14 by Sean Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY
% 
% 2024_08_14 - Sean Brennan
% - Created function by copying out of plotTrace
% 
% 2025_11_01 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
% 
% 2025_11_06 - Aneesh Batchu
% - Modified debug options to handle NaNs in the inputs
%
% 2026_12_09 - S. Brennan, drafted with Claude
% - Fast mode is now set by figNum = -1 (figNum is the 2nd input); before,
%   it was tested on the last input, plotFormat, so it never turned on (A3)
% - Nothing is plotted when figNum is empty or -1; before, plotLL was
%   always called, and it opened a new figure (A4)
% - Comment: the default colour [1 0 1] is magenta, not cyan (H8)
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Header: the one-line purpose says what the function does (it was
%   copied from plotXY); DEPENDENCIES lists the functions called (W011)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added the "IVSG template: function v1.0" line, after a check of
%   % its layout against function template v1.0 (template v1.6 move,
%   % W012, D021)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - figNum is now the last, optional input, as in every other PlotRoad
%   % function: (LLdata, (plotFormat), (figNum)). The old order,
%   % (LLdata, figNum, (plotFormat)), still works, so no caller has to
%   % change: a figure number is one number or empty, and a plotFormat
%   % is text, a [1x3] colour or a structure, so the two are told apart
%   % (fcn_INTERNAL_sortOptionalInputs). Review A3, card W014.
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025, D028, D029, D030):
%   % * Inputs are declared in an arguments block; FigNum= is a new
%   %   Name=Value option. Both older orders still work: the two optional
%   %   inputs are still sorted by fcn_INTERNAL_sortOptionalInputs, which
%   %   gives the same result when a missing input is passed as []
%   % * Input checks use MATLAB's own functions, each error with its own
%   %   ID (plotRoad:plotHeadTailLL:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster
%   % * No change to what is plotted (all plotting goes through
%   %   fcn_plotRoad_plotLL, which is given the figure number)

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
% The two optional inputs keep no fixed meaning: they are plotFormat and
% figNum in either order (W014), sorted below. Only FigNum is a Name=Value
% option (as in fcn_plotRoad_plotXY, W025): no plot format string starts
% with 'f', so it cannot be confused with one.
arguments
    LLdata
    optionalInput2 = []     % plotFormat, or figNum in the order used before 2026_12_17
    optionalInput3 = []     % figNum, or plotFormat in the order used before 2026_12_17
    options.FigNum = []     % Figure to plot into; [] for no plot, -1 for fast mode
end

%% Debugging and Input checks

% Sort the optional inputs into figNum and plotFormat. Both orders work:
% the new one, (plotFormat, figNum), and the one used before 2026_12_17,
% (figNum, plotFormat). A missing input arrives as [], which the sorter
% reads the same way as before (W025).
[figNum, plotFormatInput] = fcn_INTERNAL_sortOptionalInputs({optionalInput2, optionalInput3});

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:plotHeadTailLL:figNumTwice', ...
            'Give the figure number either as an input or as FigNum=, not both.');
    end
    figNum = options.FigNum;
end

% Check if flag_max_speed set. This occurs if figNum is given a number
% of -1, which is not a valid figure number.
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

        % Check the LLdata input: numbers in exactly 3 columns (latitude,
        % longitude, altitude), as the older check asked; NaN is allowed.
        % The checks are MATLAB's own, written out here: much faster than
        % a general checking function (function template v1.2)
        if ~isnumeric(LLdata) || ~ismatrix(LLdata) || size(LLdata,2)~=3
            error('plotRoad:plotHeadTailLL:badLLdata', ...
                'LLdata must be an N x 3 numeric matrix of [Latitude Longitude Altitude] points.');
        end
    end
end

% Set default plotFormat
formatting_type = 3;
plotFormat.Color = [1 0 1]; % Default is magenta
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;

% Check to see if user specifies plotFormat?
if ~isempty(plotFormatInput)
    plotFormat = plotFormatInput;
    if ischar(plotFormat) && length(plotFormat)<=4
        formatting_type = 1;
    elseif isnumeric(plotFormat)  % Numbers are a color style
        formatting_type = 2;
    elseif isstruct(plotFormat)  % Structures give properties
        formatting_type = 3;
    else
        error('plotRoad:plotHeadTailLL:badPlotFormat', ...
            'plotFormat must be a format string of up to 4 characters (such as ''b-''), an RGB color [r g b], or a structure of line properties.');
    end
end

% Does user want to plot? An empty or missing figNum means no plot, and
% -1 means fast mode (no plot).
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

% Convert user inputs into formats
if formatting_type==1
    finalPlotFormat = fcn_DebugTools_extractPlotFormatFromString(plotFormat, (-1));
elseif formatting_type==2
    finalPlotFormat.Color = plotFormat;
elseif formatting_type==3
    finalPlotFormat = plotFormat;
else
    % Cannot happen: formatting_type is set to 1, 2 or 3 above
    error('plotRoad:plotHeadTailLL:badPlotFormat', 'Unknown plot type');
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
    % Plot green point
    tempPlotFormat = finalPlotFormat;
    tempPlotFormat.Color = [0 1 0]; % Green
    tempPlotFormat.Marker = 'o';
    tempPlotFormat.LineStyle = 'none';
    fcn_plotRoad_plotLL(LLdata(1,:), (tempPlotFormat), (figNum));

    % Plot red point
    tempPlotFormat = finalPlotFormat;
    tempPlotFormat.Color = [1 0 0]; % Red
    tempPlotFormat.Marker = 'x';
    tempPlotFormat.LineStyle = 'none';
    fcn_plotRoad_plotLL(LLdata(end,:), (tempPlotFormat), (figNum));

    if length(LLdata(:,1))>4

        % Plot green headers
        tempPlotFormat = finalPlotFormat;
        tempPlotFormat.Color = [0 1 0]; % Green
        tempPlotFormat.Marker = 'none';
        tempPlotFormat.LineStyle = '-';
        fcn_plotRoad_plotLL(LLdata(1:2,:), (tempPlotFormat), (figNum));


        % Plot red tailers
        tempPlotFormat = finalPlotFormat;
        tempPlotFormat.Color = [1 0 0]; % Red
        tempPlotFormat.Marker = 'none';
        tempPlotFormat.LineStyle = '-';
        fcn_plotRoad_plotLL(LLdata(end-1:end,:), (tempPlotFormat), (figNum));

    else

        % Plot green headers - calculated from vector direction
        vector_direction_start = LLdata(2,1:2) - LLdata(1,1:2);
        start_length = sum(vector_direction_start.^2,2).^0.5;
        unit_vector_direction_start = vector_direction_start./start_length;
        max_length = min(10,start_length*0.2);
        offset_start = LLdata(1,1:2) + max_length*unit_vector_direction_start;
        LLA_vector = [LLdata(1,1:2); offset_start];

        % Plot green headers
        tempPlotFormat = finalPlotFormat;
        tempPlotFormat.Color = [0 1 0]; % Green
        tempPlotFormat.Marker = 'none';
        tempPlotFormat.LineStyle = '-';
        fcn_plotRoad_plotLL(LLA_vector, (tempPlotFormat), (figNum));

        % Plot red tailers - calculated from vector direction
        vector_direction_end = (LLdata(end,1:2) - LLdata(end-1,1:2));
        end_length = sum(vector_direction_end.^2,2).^0.5;
        unit_vector_direction_end = vector_direction_end./end_length;
        max_length = min(10,end_length*0.2);
        offset_end = LLdata(end,1:2) - max_length*unit_vector_direction_end;
        LLA_vector = [offset_end; LLdata(end,1:2)];

        % Plot red tailers
        tempPlotFormat = finalPlotFormat;
        tempPlotFormat.Color = [1 0 0]; % Red
        tempPlotFormat.Marker = 'none';
        tempPlotFormat.LineStyle = '-';
        fcn_plotRoad_plotLL(LLA_vector, (tempPlotFormat), (figNum));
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

%% fcn_INTERNAL_sortOptionalInputs
function [figNum, plotFormatInput] = fcn_INTERNAL_sortOptionalInputs(optionalInputs)
% Sorts the optional inputs into figNum and plotFormat, in either order:
% the new (plotFormat, figNum) or the old (figNum, plotFormat). A figure
% number is one number or empty; a plotFormat is text, a [1x3] colour or
% a structure, so the two can always be told apart.
figNum = [];
plotFormatInput = [];
isFigureNumber = @(x) isempty(x) || (isnumeric(x) && isscalar(x));
if isscalar(optionalInputs)
    if isFigureNumber(optionalInputs{1})
        figNum = optionalInputs{1};          % (figNum) alone
    else
        plotFormatInput = optionalInputs{1}; % (plotFormat) alone
    end
elseif numel(optionalInputs)>=2
    firstInput  = optionalInputs{1};
    secondInput = optionalInputs{2};
    if isnumeric(firstInput) && isscalar(firstInput)
        figNum = firstInput;                 % old order: (figNum, plotFormat)
        plotFormatInput = secondInput;
    elseif isempty(firstInput) && ~isFigureNumber(secondInput)
        plotFormatInput = secondInput;       % old order, with figNum empty
    else
        plotFormatInput = firstInput;        % new order: (plotFormat, figNum)
        figNum = secondInput;
    end
end
end % Ends fcn_INTERNAL_sortOptionalInputs



