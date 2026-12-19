function h_object = fcn_plotRoad_plotObjectLL(objectLL, plotFormat, options)
%fcn_plotRoad_plotObjectLL    draws an object's outline on a map, and decides what it shows when zoomed out
%
% Draws an outline given in latitude and longitude (for example from
% fcn_plotRoad_calcObjectLL: a vehicle, a building) on a map. A map is
% zoomed over a far larger range than an ordinary plot: at a city-wide
% view a car is a fraction of a pixel. So when the object becomes smaller
% on the screen than ZoomedOutPixels, it is drawn as set by ZoomedOut:
%
%      "marker" (default): the outline is swapped for one round marker at
%                          its middle, so the object can still be seen
%      "hide":             nothing is drawn
%      "none":             the outline stays, shrinking to a dot
%
% The choice is made again each time the map is redrawn (zoomed, panned,
% resized), by a listener on the map axes, until the outline is deleted.
%
% FORMAT:
%
%      h_object = fcn_plotRoad_plotObjectLL(objectLL, (plotFormat), ...
%          (ZoomedOut=...), (ZoomedOutPixels=...), (Axes=...), (FigNum=...))
%
% INPUTS:
%
%      objectLL: an [Mx2] list of [latitude longitude] of the outline;
%      separate parts are separated by a row of NaN.
%
%      (OPTIONAL INPUTS)
%
%      plotFormat: the outline's style, as fcn_plotRoad_plotLL takes it (a
%      format string such as 'b-', an RGB color, or a structure of line
%      properties). Default [] gives a black line. The marker uses the
%      outline's color.
%
%      ZoomedOut (Name=Value option): "marker" (default), "hide" or
%      "none", as above.
%
%      ZoomedOutPixels (Name=Value option): below this size on the screen,
%      in pixels (the larger of the object's width and height), the
%      object counts as zoomed out. Default 8.
%
%      Axes (Name=Value option): map axes (geoaxes) to draw into. Either
%      Axes or FigNum must be given for anything to be drawn.
%
%      FigNum (Name=Value option): a figure number to draw into; the
%      outline is added to the map in it (a new map if it has none). If
%      empty ([], the default) and no Axes are given, nothing is plotted.
%      If set to -1, skips any input checking or debugging, no figures
%      will be generated, and sets up code to maximize speed.
%
%      (Option names start with letters no format string starts with, so
%      an old-style call with a format such as 'm' or 's' is never read as
%      an option.)
%
% OUTPUTS:
%
%      h_object: [outline handle; marker handle], the two map lines drawn
%      (empty when nothing is drawn). Which one shows depends on the zoom.
%
% ERRORS (each with its own ID, so a test or a caller can tell them apart):
%
%      plotRoad:plotObjectLL:badObjectLL        objectLL is not an [Mx2]
%                                               numeric list with at
%                                               least one real point
%      plotRoad:plotObjectLL:badZoomedOut       ZoomedOut is not "marker",
%                                               "hide" or "none"
%      plotRoad:plotObjectLL:badZoomedOutPixels ZoomedOutPixels is not one
%                                               number, 0 or more
%      (bad Axes, plotFormat or FigNum give fcn_plotRoad_plotLL's errors)
%
% DEPENDENCIES:
%
%      fcn_plotRoad_plotLL
%
% EXAMPLES:
%
%      carLL = fcn_plotRoad_calcObjectLL(carXY, [40.8637 -77.8359], pi/4);
%      fcn_plotRoad_plotObjectLL(carLL, 'b-', FigNum=1);
%
%      See the script:
%
%      script_test_fcn_plotRoad_plotObjectLL
%
%      for a full test suite.
%
% This function was written on 2026_12_18 by S. Brennan, drafted with Claude
% Questions or comments? sbrennan@psu.edu

% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In fcn_plotRoad_plotObjectLL
%   % * First write (W021, piece P3, design file section 9.3). Sean, Q064
%   %   (D035): "Options A, B, and C exposed as optional inputs, with A as
%   %   default". The redraw listener is on the map axes' MarkedClean
%   %   event: a probe (2026-12-18) found that geolimits changes neither
%   %   ZoomLevel nor MapCenter as an observable property, and that
%   %   LatitudeLimits and LongitudeLimits cannot be observed

% TO-DO:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu
% - Not checked on screen: that a mouse-wheel zoom also triggers the swap
%   (the hidden tests zoom with geolimits)


% Declare the inputs. This block only names the inputs and sets their
% defaults: it has no class, size, or validator checks, so it adds little
% time to each call. The real input checks are in the gated section below.
arguments
    objectLL
    plotFormat = []                 % Outline style; [] for a black line
    options.ZoomedOut = "marker"    % "marker", "hide" or "none"
    options.ZoomedOutPixels = 8     % Below this size on screen: zoomed out
    options.Axes = []               % Map axes to draw into
    options.FigNum = []             % Figure to plot into; [] for no plot, -1 for fast mode
end
figNum = options.FigNum;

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

zoomedOutChoice = lower(string(options.ZoomedOut));
if 0==flag_max_speed
    if flag_check_inputs == 1
        % The number of inputs is checked by the arguments block above

        % objectLL: numbers in 2 columns, at least one real point
        if ~isnumeric(objectLL) || ~ismatrix(objectLL) || size(objectLL,2)~=2 || ~any(all(~isnan(objectLL),2))
            error('plotRoad:plotObjectLL:badObjectLL', ...
                'objectLL must be an M x 2 numeric list of [latitude longitude], with at least one point that is not NaN.');
        end

        % ZoomedOut: one of three words
        if ~isscalar(zoomedOutChoice) || ~any(zoomedOutChoice==["marker" "hide" "none"])
            error('plotRoad:plotObjectLL:badZoomedOut', ...
                'ZoomedOut must be "marker", "hide" or "none".');
        end

        % ZoomedOutPixels: one number, 0 or more
        if ~isnumeric(options.ZoomedOutPixels) || ~isscalar(options.ZoomedOutPixels) || ~(options.ZoomedOutPixels>=0)
            error('plotRoad:plotObjectLL:badZoomedOutPixels', ...
                'ZoomedOutPixels must be one number, 0 or more.');
        end
    end
end


% Does user want to plot? Axes or a figure number asks for it
flag_do_plots = 0;
if (0==flag_max_speed) && (~isempty(figNum) || ~isempty(options.Axes))
    flag_do_plots = 1;
end

%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | |_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% Nothing to compute without a plot: the work is the drawing
h_object = gobjects(0,1);

%% Plot the results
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

    % The outline, drawn by plotLL into the axes or the figure given
    if ~isempty(options.Axes)
        if isempty(figNum)
            h_outline = fcn_plotRoad_plotLL(objectLL, plotFormat, Axes=options.Axes);
        else
            h_outline = fcn_plotRoad_plotLL(objectLL, plotFormat, FigNum=figNum, Axes=options.Axes);
        end
    else
        h_outline = fcn_plotRoad_plotLL(objectLL, plotFormat, FigNum=figNum);
    end
    mapAxes = h_outline.Parent;

    % The marker: one round dot at the middle of the outline, in its color
    realRows = all(~isnan(objectLL),2);
    middleLL = (max(objectLL(realRows,:),[],1) + min(objectLL(realRows,:),[],1))/2;
    h_marker = geoplot(mapAxes, middleLL(1), middleLL(2), 'o', 'MarkerSize', 7, ...
        'MarkerFaceColor', h_outline.Color, 'MarkerEdgeColor', h_outline.Color, 'Visible', 'off');
    h_object = [h_outline; h_marker];

    % The object's size in meters (the larger of its north-south and
    % east-west extents), for the size on the screen
    latitudeSpan = max(objectLL(realRows,1)) - min(objectLL(realRows,1));
    longitudeSpan = max(objectLL(realRows,2)) - min(objectLL(realRows,2));
    objectMeters = max(latitudeSpan*111320, longitudeSpan*111320*cosd(middleLL(1)));

    % Decide now, and again at every redraw of the map, until the outline
    % is deleted
    zoomState = struct('Outline', h_outline, 'Marker', h_marker, 'Choice', zoomedOutChoice, ...
        'Pixels', options.ZoomedOutPixels, 'ObjectMeters', objectMeters);
    fcn_INTERNAL_showForZoom(mapAxes, zoomState);
    if zoomedOutChoice ~= "none"
        redrawListener = addlistener(mapAxes, 'MarkedClean', @(src,~) fcn_INTERNAL_showForZoom(src, zoomState));
        % The listener goes when the outline goes
        addlistener(h_outline, 'ObjectBeingDestroyed', @(~,~) delete(redrawListener));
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_showForZoom
function fcn_INTERNAL_showForZoom(mapAxes, zoomState)
% Shows the outline, the marker, or neither, from the object's size on the
% screen now. Only Visible is set, and only when it must change, so this
% adds almost nothing to a redraw (and a change made here does not start
% another redraw that would call this again with a different answer).
if ~isgraphics(zoomState.Outline) || ~isgraphics(zoomState.Marker) || ~isgraphics(mapAxes)
    return;
end
[latitudeLimits, longitudeLimits] = geolimits(mapAxes);
% The map's size in pixels. getpixelposition reads it without changing
% Units, which would mark the axes for another redraw and call this again
axesPixels = getpixelposition(mapAxes);
axesPixels = axesPixels(3:4);
metersAcross = diff(longitudeLimits)*111320*cosd(mean(latitudeLimits));
metersUp = diff(latitudeLimits)*111320;
pixelsPerMeter = min(axesPixels(1)/metersAcross, axesPixels(2)/metersUp);
isZoomedOut = zoomState.ObjectMeters*pixelsPerMeter < zoomState.Pixels;

showOutline = 'on';
showMarker = 'off';
if isZoomedOut && zoomState.Choice=="marker"
    showOutline = 'off';
    showMarker = 'on';
elseif isZoomedOut && zoomState.Choice=="hide"
    showOutline = 'off';
end
if ~strcmp(zoomState.Outline.Visible, showOutline)
    zoomState.Outline.Visible = showOutline;
end
if ~strcmp(zoomState.Marker.Visible, showMarker)
    zoomState.Marker.Visible = showMarker;
end
end % Ends fcn_INTERNAL_showForZoom
