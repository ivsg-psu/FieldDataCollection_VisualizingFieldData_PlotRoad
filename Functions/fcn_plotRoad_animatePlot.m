function h_animatedPlot = fcn_plotRoad_animatePlot(plotTypeString, timeIndex, h_animatedPlot, plotData, plotFormat, colorMapToUse, figNum, options)
%fcn_plotRoad_animatePlot    creates animations of various plot types
%
% FORMAT:
%
%      h_animatedPlot = fcn_plotRoad_animatePlot(plotTypeString, timeIndex, h_animatedPlot, plotData, (plotFormat), (colorMap), FigNum=(figNum))
%
%      The older form, with figNum as the 7th input, still works and gives
%      the same result:
%      h_animatedPlot = fcn_plotRoad_animatePlot(plotTypeString, timeIndex, h_animatedPlot, plotData, (plotFormat), (colorMap), (figNum))
%      It is kept so that existing calls do not break (D029), and will be
%      removed once no code uses it.
%
% INPUTS:
%
%      plotTypeString: a character array (in single quotes) indicating the
%      type of plot to animate (upper or lower case). It can be one of the
%      following:
%
%             'plotXY' - plots XY data using the plotXY function
%
%             'plotXYI' - plots XY data with intensity using the plotXYI
%             function
%
%             'plotLL' - plots LL data using the plotLL function
%
%             'plotLLI' - plots LL data with intensity using the plotLLI
%             function
%
%      timeIndex: the time index to plot (one number, not NaN). Values of 0
%      or less reset the plot and initialize the handles for future
%      plotting. Values of 1, 2, 3, etc index the data to be plotted.
%
%      h_animatedPlot: the handles to the plotting results, with one handle
%      per colormap entry, used for updating the plot with each timeIndex.
%      Give [] with timeIndex 0, then the handles that call returned.
%
%      plotData: an [Nx3] matrix of data to plot, where N is the number of
%      points. Each row of data correspond to the [X Y] or [Latitude
%      Longitude] coordinate of the point to plot in the 1st and 2nd
%      column, and the intensity in the 3rd column (used by 'plotXYI' and
%      'plotLLI'; with 'plotXY' and 'plotLL' the 3rd column is still
%      needed when the input checks are on, and is not used). NaN values
%      are allowed. If the intensity is not scaled between 0 and 1, then it
%      is converted to 0 and 1 via the following:
%      Iconverted = (I - Imin)/(Imax-Imin)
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
%      FigNum (Name=Value option; or figNum as the 7th input, the older
%      form): a figure number to plot results. Nothing is animated without
%      one: if empty ([], the default), nothing is plotted and
%      h_animatedPlot is returned as given. If set to -1, skips any input
%      checking or debugging, no figures will be generated, and sets up
%      code to maximize speed (so also nothing is animated). Give it in
%      only one of the two forms: giving both is an error.
%
% OUTPUTS:
%
%      h_animatedPlot: the handles to the plotting results, with one handle
%      per colormap entry.
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:animatePlot:badPlotTypeString  plotTypeString is not a
%                                     character array, or (when plotting) not
%                                     one of the four types above
%      plotRoad:animatePlot:badTimeIndex       timeIndex is not one number
%                                     (or is NaN)
%      plotRoad:animatePlot:badPlotData        plotData is not an [Nx3]
%                                     numeric matrix
%      plotRoad:animatePlot:figNumTwice        the figure number was given
%                                     both as the 7th input and as FigNum=
%
% DEPENDENCIES:
%
%      fcn_plotRoad_plotXY, fcn_plotRoad_plotXYI
%      fcn_plotRoad_plotLL, fcn_plotRoad_plotLLI
%
% EXAMPLES:
%
%       See the script:
% 
%       script_test_fcn_plotRoad_animatePlot 
%  
%       for a full test suite.
%
% This function was written on 2023_09_04 by Sean Brennan
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
% 
% 2023_09_04 - Sean Brennan
% - Created function by copying out of load script in Geometry library
% 
% 2025_10_31 - Aneesh Batchu
% - Added MAX_NARGIN option to the function
% - Added debug tools to check the inputs
% 
% 2025_11_06 - Aneesh Batchu
% - Modified debug options to handle NaNs in the inputs
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Header: the 3rd input and the output are named h_animatedPlot, as in
%   the code (was handleList); DEPENDENCIES lists every function called
%   (W011, H3)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added the "IVSG template: function v1.0" line, after a check of
%   % its layout against function template v1.0 (template v1.6 move,
%   % W012, D021)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025, D028, D029, D030):
%   % * Inputs are declared in an arguments block; FigNum= is a new
%   %   Name=Value option, and figNum as the 7th input still works. No
%   %   plotTypeString, format string or colormap name starts with "f",
%   %   so none can be read as a shortened FigNum
%   % * Input checks use MATLAB's own functions, each error with its own
%   %   ID (plotRoad:animatePlot:...), in place of
%   %   fcn_DebugTools_checkInputsToFunctions: much faster. An unknown
%   %   plotTypeString, when plotting, now gives the badPlotTypeString
%   %   error ID (the warning before it is gone)
%   % * Header: plotData is [Nx3], as the input check has required
%   % * No change to what is plotted or animated

% TO-DO:
%
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
arguments
    plotTypeString
    timeIndex
    h_animatedPlot
    plotData
    plotFormat = []         % [] for the plot function's default
    colorMapToUse = []      % [] for the current colormap
    figNum = []             % Older form of FigNum, kept for existing calls
    options.FigNum = []     % Figure to plot into; [] for no plot, -1 for fast mode
end

% Use the figure number from whichever form was given
if ~isempty(options.FigNum)
    if ~isempty(figNum)
        error('plotRoad:animatePlot:figNumTwice', ...
            'Give the figure number either as the 7th input or as FigNum=, not both.');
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

        % The checks are MATLAB's own, written out here: much faster than a
        % general checking function, and no library is needed (function
        % template v1.2)

        % Check the plotTypeString input: a character array. Which type it
        % names is checked where it is used, below
        if ~ischar(plotTypeString)
            error('plotRoad:animatePlot:badPlotTypeString', ...
                'plotTypeString must be a character array, such as ''plotXY'', ''plotXYI'', ''plotLL'' or ''plotLLI''.');
        end

        % Check the timeIndex input: one number, not NaN
        if ~isnumeric(timeIndex) || ~isscalar(timeIndex) || isnan(timeIndex)
            error('plotRoad:animatePlot:badTimeIndex', ...
                'timeIndex must be one number (not NaN).');
        end

        % Check the plotData input: numbers in exactly 3 columns, at least
        % one row. NaN is allowed
        if ~isnumeric(plotData) || ~ismatrix(plotData) || size(plotData,2)~=3 || size(plotData,1)<1
            error('plotRoad:animatePlot:badPlotData', ...
                'plotData must be an N x 3 numeric matrix, with N of at least 1.');
        end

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


    % Is it the first plot?
    if timeIndex<1
        % It's the first plot, set up plot results
        switch lower(plotTypeString)
            case {'plotxy'}
                h_animatedPlot  = fcn_plotRoad_plotXY((plotData(:,1:2)), (plotFormat), (figNum));

            case {'plotxyi'}
                [h_animatedPlot, indiciesInEachPlot]  = fcn_plotRoad_plotXYI(plotData, (plotFormat), (colorMapToUse), (figNum));
                for ith_handle = 1:length(h_animatedPlot)
                    if ~isnan(h_animatedPlot(ith_handle))
                        % Grab the plotting data from the plot handle
                        plottedLatitudeData = get(h_animatedPlot(ith_handle),'XData');
                        plottedLongitudeData = get(h_animatedPlot(ith_handle),'YData');

                        % Shut off the plotted points
                        set(h_animatedPlot(ith_handle),'XData',plottedLatitudeData,'YData',plottedLongitudeData);

                        % Save the data back into the plot handles for
                        % future use
                        saveData.indiciesInThisPlot = indiciesInEachPlot{ith_handle};
                        saveData.plottedLatitudeData = plottedLatitudeData;
                        saveData.plottedLongitudeData = plottedLongitudeData;
                        set(h_animatedPlot(ith_handle),'UserData',saveData);
                    end
                end

            case {'plotll'}
                h_animatedPlot  = fcn_plotRoad_plotLL((plotData(:,1:2)), (plotFormat), (figNum));

            case {'plotlli'}
                [h_animatedPlot, indiciesInEachPlot]  = fcn_plotRoad_plotLLI(plotData, (plotFormat), (colorMapToUse), (figNum));
                for ith_handle = 1:length(h_animatedPlot)
                    if ~isnan(h_animatedPlot(ith_handle))
                        % Grab the plotting data from the plot handle
                        plottedLatitudeData = get(h_animatedPlot(ith_handle),'LatitudeData');
                        plottedLongitudeData = get(h_animatedPlot(ith_handle),'LongitudeData');

                        % Shut off the plotted points
                        set(h_animatedPlot(ith_handle),'LatitudeData',plottedLatitudeData,'LongitudeData',plottedLongitudeData);

                        % Save the data back into the plot handles for
                        % future use
                        saveData.indiciesInThisPlot = indiciesInEachPlot{ith_handle};
                        saveData.plottedLatitudeData = plottedLatitudeData;
                        saveData.plottedLongitudeData = plottedLongitudeData;
                        set(h_animatedPlot(ith_handle),'UserData',saveData);
                    end
                end

            otherwise
                error('plotRoad:animatePlot:badPlotTypeString', ...
                    'Unknown plotTypeString ''%s'': use ''plotXY'', ''plotXYI'', ''plotLL'' or ''plotLLI''.', plotTypeString);
        end
    else
        % It's not the first plot, just update the results
        switch lower(plotTypeString)

            case {'plotxy'}
                set(h_animatedPlot,'XData',plotData(1:timeIndex,1),'YData',plotData(1:timeIndex,2));

            case {'plotxyi'}
                % Loop through the handles, turning on the plotted points
                for ith_handle = 1:length(h_animatedPlot)
                    if ~isnan(h_animatedPlot(ith_handle))
                        % Grab the plotting data from the plot handle
                        saveData = get(h_animatedPlot(ith_handle),'UserData');
                        indiciesInThisPlot = saveData.indiciesInThisPlot; 
                        plottedLatitudeData = saveData.plottedLatitudeData;
                        plottedLongitudeData = saveData.plottedLongitudeData;

                        % Which indicies to turn on?
                        indiciesTurnOn = find(indiciesInThisPlot<=timeIndex);

                        % Turn on the plotted points
                        set(h_animatedPlot(ith_handle),'XData',plottedLatitudeData(indiciesTurnOn),'YData',plottedLongitudeData(indiciesTurnOn));

                    end
                end
                
            case {'plotll'}
                set(h_animatedPlot,'LatitudeData',plotData(1:timeIndex,1),'LongitudeData',plotData(1:timeIndex,2));

            case {'plotlli'}
                % Loop through the handles, turning on the plotted points
                for ith_handle = 1:length(h_animatedPlot)
                    if ~isnan(h_animatedPlot(ith_handle))
                        % Grab the plotting data from the plot handle
                        saveData = get(h_animatedPlot(ith_handle),'UserData');
                        indiciesInThisPlot = saveData.indiciesInThisPlot; 
                        plottedLatitudeData = saveData.plottedLatitudeData;
                        plottedLongitudeData = saveData.plottedLongitudeData;

                        % Which indicies to turn on?
                        indiciesTurnOn = find(indiciesInThisPlot<=timeIndex);

                        % Turn on the plotted points
                        set(h_animatedPlot(ith_handle),'LatitudeData',plottedLatitudeData(indiciesTurnOn),'LongitudeData',plottedLongitudeData(indiciesTurnOn));

                    end
                end

            otherwise
                error('plotRoad:animatePlot:badPlotTypeString', ...
                    'Unknown plotTypeString ''%s'': use ''plotXY'', ''plotXYI'', ''plotLL'' or ''plotLLI''.', plotTypeString);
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



