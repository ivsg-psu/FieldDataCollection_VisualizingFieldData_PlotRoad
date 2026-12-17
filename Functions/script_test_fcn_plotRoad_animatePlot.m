%% script_test_fcn_plotRoad_animatePlot
% This is a script to exercise the function: fcn_plotRoad_animatePlot
% This function was written on 2023_09_04 by S. Brennan, sbrennan@psu.edu


% REVISION HISTORY:
% 
% 2023_09_04 by Sean Brennan, sbrennan@psu.edu
% - First write of the code
% 
% 2025_10_31 - Aneesh Batchu
% - Updated the script to the latest format
% 
% 2025_11_06 - Aneesh Batchu
% - Added a test case with NaNs in the input data
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - Fixed two test cases that errored in fcn_DebugTools_testRepoForRelease:
%   % "plotXYI specifying the full plotFormat" (figure 20003) and "plotXY
%   % specifying the full plotFormat" (figure 20004) failed with
%   % "Unrecognized property XLim for class GeographicAxes". Cause: gca
%   % (the current axes) can lag behind during fast redraws and still point
%   % at the geographic axes of an earlier test case
%   % * All 16 set/get calls on the axes now name the axes explicitly,
%   %   % found from the plot handles by fcn_INTERNAL_axesOfPlot, instead
%   %   % of using gca
%
% 2026_12_10 by S. Brennan, drafted with Claude
% - Animated GIFs (when switched on) are saved into Images/, not into the
%   % current folder
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added the FAST section with cases 80001 (empty figNum) and 80002
%   (-1): no figure opens (W009, X1)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - The animation pauses wait only when MATLAB's desktop is open, so
%   % someone can watch: pause(0.02*usejava('desktop')). Hidden runs
%   % (matlab -batch, the release check run hidden) skip them (W029)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10005 (the FigNum=
%   % form), TEST cases 20006 (both forms give the same animation; it also
%   % uses figure 20007), 20008 (both forms at once is an error), 20009
%   % (each bad input gives its own error ID, an unknown plotTypeString
%   % included), and FAST case 80003 (FigNum=-1)

% TO-DO:
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu



%% Set up the workspace

close all

%% Code demos start here
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____                              ____   __    _____          _
%  |  __ \                            / __ \ / _|  / ____|        | |
%  | |  | | ___ _ __ ___   ___  ___  | |  | | |_  | |     ___   __| | ___
%  | |  | |/ _ \ '_ ` _ \ / _ \/ __| | |  | |  _| | |    / _ \ / _` |/ _ \
%  | |__| |  __/ | | | | | (_) \__ \ | |__| | |   | |___| (_) | (_| |  __/
%  |_____/ \___|_| |_| |_|\___/|___/  \____/|_|    \_____\___/ \__,_|\___|
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Demos%20Of%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% DEMO figures start with 1

close all;
fprintf(1,'Figure: 1XXXX: DEMO cases\n');


%% DEMO case: plotLLI with defaults 

figNum = 10001; 
titleString = sprintf('DEMO case: plotLLI with defaults');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
% Check to see if XY data for the centerline of the original track lane was loaded earlier
mat_filename = fullfile(cd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if exist(mat_filename,'file')
    load(mat_filename,'XY_data');
end

% Prep for GPS conversions
% The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
reference_latitude = 40.86368573;
reference_longitude = -77.83592832;
reference_altitude = 344.189;
gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class

Npoints = length(XY_data(:,1));
LLA_positions_matrix =  (gps_object.ENU2WGSLLA([XY_data zeros(Npoints,1)]'))';


time = linspace(0,10,Npoints)';
plotData = [LLA_positions_matrix(1,:)', LLA_positions_matrix(2,:)', sin(time)];

% Test the function
plotFormat = [];
colorMap = [];
h_animatedPlot = fcn_plotRoad_animatePlot('plotLLI', 0, [], plotData, (plotFormat), (colorMap), (figNum));
title(sprintf('Example %.0d: showing animated plotLLI',figNum), 'Interpreter','none');

for ith_time = 1:100:length(plotData(:,1))
    fcn_plotRoad_animatePlot('plotLLI', ith_time, h_animatedPlot, plotData, (plotFormat), (colorMap), (figNum));
    pause(0.02*usejava('desktop'));
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));

%% DEMO case: plotLLI with color

figNum = 10002; 
titleString = sprintf('DEMO case: plotLLI with defaults');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
% Check to see if XY data for the centerline of the original track lane was loaded earlier
mat_filename = fullfile(cd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if exist(mat_filename,'file')
    load(mat_filename,'XY_data');
end

% Prep for GPS conversions
% The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
reference_latitude = 40.86368573;
reference_longitude = -77.83592832;
reference_altitude = 344.189;
gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class

Npoints = length(XY_data(:,1));
LLA_positions_matrix =  (gps_object.ENU2WGSLLA([XY_data zeros(Npoints,1)]'))';



time = linspace(0,10,Npoints)';
plotData = [LLA_positions_matrix(1,:)', LLA_positions_matrix(2,:)', sin(time)];

% Test the function
plotFormat = 'r';
colorMap = [];
h_animatedPlot = fcn_plotRoad_animatePlot('plotLLI', 0, [], plotData, (plotFormat), (colorMap), (figNum));
title(sprintf('Example %.0d: showing animated plotLLI with string color',figNum), 'Interpreter','none');

for ith_time = 1:100:length(plotData(:,1))
    fcn_plotRoad_animatePlot('plotLLI', ith_time, h_animatedPlot, plotData, (plotFormat), (colorMap), (figNum));
    pause(0.02*usejava('desktop'));
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));

%% DEMO case: plotLLI specifying the colorMap, automating zoom

figNum = 10003; 
titleString = sprintf('DEMO case: plotLLI specifying the colorMap, automating zoom');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
% Check to see if XY data for the centerline of the original track lane was loaded earlier
mat_filename = fullfile(cd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if exist(mat_filename,'file')
    load(mat_filename,'XY_data');
end

% Prep for GPS conversions
% The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
reference_latitude = 40.86368573;
reference_longitude = -77.83592832;
reference_altitude = 344.189;
gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class

Npoints = length(XY_data(:,1));
LLA_positions_matrix =  (gps_object.ENU2WGSLLA([XY_data zeros(Npoints,1)]'))';

time = linspace(0,10,Npoints)';
plotData = [LLA_positions_matrix(1,:)', LLA_positions_matrix(2,:)', sin(time)];

% Test the function
plotFormat = [];

% Fill in large colormap data
colorMapMatrix = colormap('hot');

% Reduce the colormap
Ncolors = 20;
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);


h_animatedPlot = fcn_plotRoad_animatePlot('plotLLI', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
title(sprintf('Example %.0d: showing animated plotLLI with colormap',figNum), 'Interpreter','none');

for ith_time = 1:100:length(plotData(:,1))
    fcn_plotRoad_animatePlot('plotLLI', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
    pause(0.02*usejava('desktop'));
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));



%% DEMO case: plotLLI specifying the linestyle

figNum = 10004; 
titleString = sprintf('DEMO case: plotLLI specifying the linestyle');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
% Check to see if XY data for the centerline of the original track lane was loaded earlier
mat_filename = fullfile(cd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if exist(mat_filename,'file')
    load(mat_filename,'XY_data');
end

% Prep for GPS conversions
% The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
reference_latitude = 40.86368573;
reference_longitude = -77.83592832;
reference_altitude = 344.189;
gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class

Npoints = length(XY_data(:,1));
LLA_positions_matrix =  (gps_object.ENU2WGSLLA([XY_data zeros(Npoints,1)]'))';

time = linspace(0,10,Npoints)';
plotData = [LLA_positions_matrix(1,:)', LLA_positions_matrix(2,:)', sin(time)];

% Test the function
plotFormat = '-';

% Fill in large colormap data
colorMapMatrix = colormap('hot');

% Reduce the colormap
Ncolors = 10;
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);

h_animatedPlot = fcn_plotRoad_animatePlot('plotLLI', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
title(sprintf('Example %.0d: showing animated plotLLI with string color',figNum), 'Interpreter','none');

for ith_time = 1:400:length(plotData(:,1))
    fcn_plotRoad_animatePlot('plotLLI', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
    pause(0.02*usejava('desktop'));
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));


%% DEMO case: Giving the figure number as FigNum=

figNum = 10005;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Fill in data: [X Y intensity] (the intensity is not used by 'plotXY')
time = linspace(0,10,50)';
plotData = [time, sin(time), cos(time)];

% Start the animation. 'plotXY': the type of plot; 0: set up the plot;
% []: no handles yet; plotData: the data; 'b.-': the plot style; []: the
% current colormap; FigNum=figNum: the figure to plot into ([] for no
% plot, -1 for fast mode)
h_animatedPlot = fcn_plotRoad_animatePlot('plotXY', 0, [], plotData, 'b.-', [], FigNum=figNum);

% Then show the data up to each time index in turn
for ith_time = 1:5:length(plotData(:,1))
    fcn_plotRoad_animatePlot('plotXY', ith_time, h_animatedPlot, plotData, 'b.-', [], FigNum=figNum);
    pause(0.02*usejava('desktop'));
end

% Check results: the handle shows the data up to the last time index, in
% this figure
assert(isequal(get(h_animatedPlot,'XData')', plotData(1:ith_time,1)));
assert(isequal(ancestor(h_animatedPlot,'figure'), findall(groot,'Type','figure','Number',figNum)));

%% Test cases start here. These are very simple, usually trivial
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  _______ ______  _____ _______ _____
% |__   __|  ____|/ ____|__   __/ ____|
%    | |  | |__  | (___    | | | (___
%    | |  |  __|  \___ \   | |  \___ \
%    | |  | |____ ____) |  | |  ____) |
%    |_|  |______|_____/   |_| |_____/
%
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=TESTS
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% TEST figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST mode cases\n');

%% Test case: plotLLI specifying the full plotFormat

figNum = 20001;
titleString = sprintf('Test case: plotLLI specifying the full plotFormat');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
% Check to see if XY data for the centerline of the original track lane was loaded earlier
mat_filename = fullfile(cd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if exist(mat_filename,'file')
    load(mat_filename,'XY_data');
end

% Prep for GPS conversions
% The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
reference_latitude = 40.86368573;
reference_longitude = -77.83592832;
reference_altitude = 344.189;
gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class

Npoints = length(XY_data(:,1));
LLA_positions_matrix =  (gps_object.ENU2WGSLLA([XY_data zeros(Npoints,1)]'))';

time = linspace(0,10,Npoints)';
plotData = [LLA_positions_matrix(1,:)', LLA_positions_matrix(2,:)', sin(time)];


% Test the function
clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 5;

% Fill in large colormap data
colorMapMatrix = colormap('hot');

% Reduce the colormap
Ncolors = 20;
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);


h_animatedPlot = fcn_plotRoad_animatePlot('plotLLI', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
title(sprintf('Example %.0d: showing animated plotLLI specifying the full plotFormat',figNum), 'Interpreter','none');

for ith_time = 1:100:length(plotData(:,1))
    fcn_plotRoad_animatePlot('plotLLI', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
    set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'ZoomLevel',20,'MapCenter',plotData(ith_time,1:2));
    pause(0.02*usejava('desktop'));
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));

%%%%%
% Create an animated GIF with "following"?
if 1==0
    timeDelay = 0.2;
    filename = fullfile(cd,'Images','fcn_plotRoad_animatePlot_plotLLI_follow.gif');
    flagFirstTime = 1;

    figure(figNum);
    clf;

    h_animatedPlot = fcn_plotRoad_animatePlot('plotLLI', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));

    for ith_time = 1:500:length(plotData(:,1))
        fcn_plotRoad_animatePlot('plotLLI', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
        set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'ZoomLevel',18.5,'MapCenter',plotData(ith_time,1:2));

        % Create an animated gif
        frame = getframe(gcf);
        current_image = frame2im(frame);
        [A,map] = rgb2ind(current_image,256);
        if flagFirstTime == 1
            imwrite(A,map,filename,"gif","LoopCount",Inf,"DelayTime",timeDelay);
            flagFirstTime = 0;
        else
            imwrite(A,map,filename,"gif","WriteMode","append","DelayTime",timeDelay);
        end

        pause(0.02*usejava('desktop'));
    end
end

%%%%
% Create an animated GIF with "global view"?
if 1==0
    timeDelay = 0.2;
    filename = fullfile(cd,'Images','fcn_plotRoad_animatePlot_plotLLI_global.gif');
    flagFirstTime = 1;

    figure(figNum);
    clf;

    h_animatedPlot = fcn_plotRoad_animatePlot('plotLLI', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
    set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'ZoomLevelMode','auto','MapCenterMode','auto');
    entireZoom = get(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'ZoomLevel');
    entireCenter = get(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'MapCenter');


    for ith_time = 1:500:length(plotData(:,1))
        fcn_plotRoad_animatePlot('plotLLI', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
        set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'ZoomLevel',entireZoom,'MapCenter',entireCenter);

        % Create an animated gif
        frame = getframe(gcf);
        current_image = frame2im(frame);
        [A,map] = rgb2ind(current_image,256);
        if flagFirstTime == 1
            imwrite(A,map,filename,"gif","LoopCount",Inf,"DelayTime",timeDelay);
            flagFirstTime = 0;
        else
            imwrite(A,map,filename,"gif","WriteMode","append","DelayTime",timeDelay);
        end

        pause(0.02*usejava('desktop'));
    end
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));


%% Test case: plotLL specifying the full plotFormat

figNum = 20002;
titleString = sprintf('Test case: plotLL specifying the full plotFormat');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
% Check to see if XY data for the centerline of the original track lane was loaded earlier
mat_filename = fullfile(cd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if exist(mat_filename,'file')
    load(mat_filename,'XY_data');
end

% Prep for GPS conversions
% The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
reference_latitude = 40.86368573;
reference_longitude = -77.83592832;
reference_altitude = 344.189;
gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class

Npoints = length(XY_data(:,1));
LLA_positions_matrix =  (gps_object.ENU2WGSLLA([XY_data zeros(Npoints,1)]'))';

time = linspace(0,10,Npoints)';
plotData = [LLA_positions_matrix(1,:)', LLA_positions_matrix(2,:)', sin(time)];


% Test the function
clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 20;
plotFormat.Color = [1 0 1];

reducedColorMap = [];

h_animatedPlot = fcn_plotRoad_animatePlot('plotLL', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
title(sprintf('Example %.0d: showing animated plotLL specifying the full plotFormat',figNum), 'Interpreter','none');

for ith_time = 1:100:length(plotData(:,1))
    fcn_plotRoad_animatePlot('plotLL', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
    set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'ZoomLevel',20,'MapCenter',plotData(ith_time,1:2));
    pause(0.02*usejava('desktop'));
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));

%%%%%
% Create an animated GIF with "following"?
if 1==0
    timeDelay = 0.2;
    filename = fullfile(cd,'Images','fcn_plotRoad_animatePlot_plotLL_follow.gif');
    flagFirstTime = 1;

    figure(figNum);
    clf;

    h_animatedPlot = fcn_plotRoad_animatePlot('plotLL', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));

    for ith_time = 1:500:length(plotData(:,1))
        fcn_plotRoad_animatePlot('plotLL', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
        set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'ZoomLevel',18.5,'MapCenter',plotData(ith_time,1:2));

        % Create an animated gif
        frame = getframe(gcf);
        current_image = frame2im(frame);
        [A,map] = rgb2ind(current_image,256);
        if flagFirstTime == 1
            imwrite(A,map,filename,"gif","LoopCount",Inf,"DelayTime",timeDelay);
            flagFirstTime = 0;
        else
            imwrite(A,map,filename,"gif","WriteMode","append","DelayTime",timeDelay);
        end

        pause(0.02*usejava('desktop'));
    end
end

%%%%
% Create an animated GIF with "global view"?
if 1==0
    timeDelay = 0.2;
    filename = fullfile(cd,'Images','fcn_plotRoad_animatePlot_plotLL_global.gif');
    flagFirstTime = 1;

    figure(figNum);
    clf;

    h_animatedPlot = fcn_plotRoad_animatePlot('plotLL', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
    set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'ZoomLevelMode','auto','MapCenterMode','auto');
    entireZoom = get(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'ZoomLevel');
    entireCenter = get(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'MapCenter');


    for ith_time = 1:500:length(plotData(:,1))
        fcn_plotRoad_animatePlot('plotLL', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
        set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'ZoomLevel',entireZoom,'MapCenter',entireCenter);

        % Create an animated gif
        frame = getframe(gcf);
        current_image = frame2im(frame);
        [A,map] = rgb2ind(current_image,256);
        if flagFirstTime == 1
            imwrite(A,map,filename,"gif","LoopCount",Inf,"DelayTime",timeDelay);
            flagFirstTime = 0;
        else
            imwrite(A,map,filename,"gif","WriteMode","append","DelayTime",timeDelay);
        end

        pause(0.02*usejava('desktop'));
    end
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));

%% Test case: plotXYI specifying the full plotFormat

figNum = 20003;
titleString = sprintf('Test case: plotXYI specifying the full plotFormat');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
% Check to see if XY data for the centerline of the original track lane was loaded earlier
mat_filename = fullfile(cd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if exist(mat_filename,'file')
    load(mat_filename,'XY_data');
end

% % Prep for GPS conversions
% % The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
% reference_latitude = 40.86368573;
% reference_longitude = -77.83592832;
% reference_altitude = 344.189;
% gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class
% 
% Npoints = length(XY_data(:,1));
% LLA_positions_matrix =  gps_object.ENU2WGSLLA([XY_data zeros(Npoints,1)]);

Npoints = length(XY_data(:,1));
time = linspace(0,10,Npoints)';
plotData = [XY_data(:,1), XY_data(:,2), sin(time)];


% Test the function
clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 20;

% Fill in large colormap data
colorMapMatrix = colormap('parula');

% Reduce the colormap
Ncolors = 100;
reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, -1);


h_animatedPlot = fcn_plotRoad_animatePlot('plotXYI', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
title(sprintf('Example %.0d: showing animated plotXYI specifying the full plotFormat',figNum), 'Interpreter','none');

for ith_time = 1:100:length(plotData(:,1))
    fcn_plotRoad_animatePlot('plotXYI', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
    set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'XLim',plotData(ith_time,1)*[1 1]+[-100 100],'YLim',plotData(ith_time,2)*[1 1]+[-100 100]);
    pause(0.02*usejava('desktop'));
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));

%%%%
% Create an animated GIF with "following"?
if 1==0
    timeDelay = 0.05;
    filename = fullfile(cd,'Images','fcn_plotRoad_animatePlot_plotXYI_follow.gif');
    flagFirstTime = 1;

    figure(figNum);
    clf;

    h_animatedPlot = fcn_plotRoad_animatePlot('plotXYI', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
    title(sprintf('Example %.0d: showing animated plotXY specifying the full plotFormat, in following mode',figNum), 'Interpreter','none');

    for ith_time = 1:100:length(plotData(:,1))
        fcn_plotRoad_animatePlot('plotXYI', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
        set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'XLim',plotData(ith_time,1)*[1 1]+[-100 100],'YLim',plotData(ith_time,2)*[1 1]+[-100 100]);

        % Create an animated gif
        frame = getframe(gcf);
        current_image = frame2im(frame);
        [A,map] = rgb2ind(current_image,256);
        if flagFirstTime == 1
            imwrite(A,map,filename,"gif","LoopCount",Inf,"DelayTime",timeDelay);
            flagFirstTime = 0;
        else
            imwrite(A,map,filename,"gif","WriteMode","append","DelayTime",timeDelay);
        end

        pause(0.02*usejava('desktop'));
    end
end

%%%%
% Create an animated GIF with "global view"?
if 1==0
    timeDelay = 0.05;
    filename = fullfile(cd,'Images','fcn_plotRoad_animatePlot_plotXYI_global.gif');
    flagFirstTime = 1;

    figure(figNum);
    clf;

    h_animatedPlot = fcn_plotRoad_animatePlot('plotXYI', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
    title(sprintf('Example %.0d: showing animated plotXY specifying the full plotFormat, in global mode',figNum), 'Interpreter','none');

    entireAxis = axis;


    for ith_time = 1:100:length(plotData(:,1))
        fcn_plotRoad_animatePlot('plotXYI', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
        axis(entireAxis);

        % Create an animated gif
        frame = getframe(gcf);
        current_image = frame2im(frame);
        [A,map] = rgb2ind(current_image,256);
        if flagFirstTime == 1
            imwrite(A,map,filename,"gif","LoopCount",Inf,"DelayTime",timeDelay);
            flagFirstTime = 0;
        else
            imwrite(A,map,filename,"gif","WriteMode","append","DelayTime",timeDelay);
        end

        pause(0.02*usejava('desktop'));
    end
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));

%% Test case: plotXY specifying the full plotFormat

figNum = 20004;
titleString = sprintf('Test case: plotXY specifying the full plotFormat');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
% Check to see if XY data for the centerline of the original track lane was loaded earlier
mat_filename = fullfile(cd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if exist(mat_filename,'file')
    load(mat_filename,'XY_data');
end

% % Prep for GPS conversions
% % The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
% reference_latitude = 40.86368573;
% reference_longitude = -77.83592832;
% reference_altitude = 344.189;
% gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class
% 
% Npoints = length(XY_data(:,1));
% LLA_positions_matrix =  gps_object.ENU2WGSLLA([XY_data zeros(Npoints,1)]);

Npoints = length(XY_data(:,1));
time = linspace(0,10,Npoints)';
plotData = [XY_data(:,1), XY_data(:,2), sin(time)];


% Test the function
clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 20;
plotFormat.Color = [1 0 1];

reducedColorMap = [];

h_animatedPlot = fcn_plotRoad_animatePlot('plotXY', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
title(sprintf('Example %.0d: showing animated plotXY specifying the full plotFormat',figNum), 'Interpreter','none');

for ith_time = 1:100:length(plotData(:,1))
    fcn_plotRoad_animatePlot('plotXY', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
    set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'XLim',plotData(ith_time,1)*[1 1]+[-100 100],'YLim',plotData(ith_time,2)*[1 1]+[-100 100]);
    pause(0.02*usejava('desktop'));
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));

%%%%%
% Create an animated GIF with "following"?
if 1==0
    timeDelay = 0.2;
    filename = fullfile(cd,'Images','fcn_plotRoad_animatePlot_plotXY_follow.gif');
    flagFirstTime = 1;

    figure(figNum);
    clf;

    h_animatedPlot = fcn_plotRoad_animatePlot('plotXY', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));

    for ith_time = 1:500:length(plotData(:,1))
        fcn_plotRoad_animatePlot('plotXY', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
        set(fcn_INTERNAL_axesOfPlot(h_animatedPlot),'XLim',plotData(ith_time,1)*[1 1]+[-100 100],'YLim',plotData(ith_time,2)*[1 1]+[-100 100]);

        % Create an animated gif
        frame = getframe(gcf);
        current_image = frame2im(frame);
        [A,map] = rgb2ind(current_image,256);
        if flagFirstTime == 1
            imwrite(A,map,filename,"gif","LoopCount",Inf,"DelayTime",timeDelay);
            flagFirstTime = 0;
        else
            imwrite(A,map,filename,"gif","WriteMode","append","DelayTime",timeDelay);
        end

        pause(0.02*usejava('desktop'));
    end
end

%%%%
% Create an animated GIF with "global view"?
if 1==0
    timeDelay = 0.2;
    filename = fullfile(cd,'Images','fcn_plotRoad_animatePlot_plotXY_global.gif');
    flagFirstTime = 1;

    figure(figNum);
    clf;

    h_animatedPlot = fcn_plotRoad_animatePlot('plotXY', 0, [], plotData, (plotFormat), (reducedColorMap), (figNum));
    entireAxis = axis;


    for ith_time = 1:500:length(plotData(:,1))
        fcn_plotRoad_animatePlot('plotXY', ith_time, h_animatedPlot, plotData, (plotFormat), (reducedColorMap), (figNum));
        axis(entireAxis);

        % Create an animated gif
        frame = getframe(gcf);
        current_image = frame2im(frame);
        [A,map] = rgb2ind(current_image,256);
        if flagFirstTime == 1
            imwrite(A,map,filename,"gif","LoopCount",Inf,"DelayTime",timeDelay);
            flagFirstTime = 0;
        else
            imwrite(A,map,filename,"gif","WriteMode","append","DelayTime",timeDelay);
        end

        pause(0.02*usejava('desktop'));
    end
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));

%% Test case: Plotting when input data (plotData) contains NaNs

figNum = 20005; 
titleString = sprintf('DEMO case: Plotting when input data (plotData) contains NaNs');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
% Check to see if XY data for the centerline of the original track lane was loaded earlier
mat_filename = fullfile(cd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
if exist(mat_filename,'file')
    load(mat_filename,'XY_data');
end

% Prep for GPS conversions
% The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
reference_latitude = 40.86368573;
reference_longitude = -77.83592832;
reference_altitude = 344.189;
gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class

Npoints = length(XY_data(:,1));
LLA_positions_matrix =  (gps_object.ENU2WGSLLA([XY_data zeros(Npoints,1)]'))';

% NaN matrix
NaN_matrix = nan(5,3); 

time = linspace(0,10,Npoints)';
plotData_noNaNs = [LLA_positions_matrix(1,:)', LLA_positions_matrix(2,:)', sin(time)];

% plotData
plotData = [plotData_noNaNs; NaN_matrix]; 

% Test the function
plotFormat = [];
colorMap = [];
h_animatedPlot = fcn_plotRoad_animatePlot('plotLLI', 0, [], plotData, (plotFormat), (colorMap), (figNum));
title(sprintf('Example %.0d: showing animated plotLLI',figNum), 'Interpreter','none');

for ith_time = 1:100:length(plotData(:,1))
    fcn_plotRoad_animatePlot('plotLLI', ith_time, h_animatedPlot, plotData, (plotFormat), (colorMap), (figNum));
    pause(0.02*usejava('desktop'));
end

% Was a figure created?
assert(all(ishandle(figNum)));

% Check results
assert(all(ishandle(h_animatedPlot(:))));

%% Test case: the FigNum= form and the older 7th-input form give the same animation

figNum = 20006;
titleString = sprintf('Test case: the FigNum= form and the 7th-input form give the same animation');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);
figure(figNum+1); close(figNum+1);

time = linspace(0,10,50)';
plotData = [time, sin(time), cos(time)];

% Old form into one figure, new form into the next
h_old = fcn_plotRoad_animatePlot('plotXY', 0, [], plotData, 'r.-', [], figNum);
h_new = fcn_plotRoad_animatePlot('plotXY', 0, [], plotData, 'r.-', [], FigNum=figNum+1);
for ith_time = [1 10 25]
    fcn_plotRoad_animatePlot('plotXY', ith_time, h_old, plotData, 'r.-', [], figNum);
    fcn_plotRoad_animatePlot('plotXY', ith_time, h_new, plotData, 'r.-', [], FigNum=figNum+1);
    assert(isequal(get(h_old,'XData'), get(h_new,'XData')) && isequal(get(h_old,'YData'), get(h_new,'YData')));
end

% Each in the figure asked for, found by handle (not gcf)
assert(isequal(ancestor(h_old,'figure'), findall(groot,'Type','figure','Number',figNum)));
assert(isequal(ancestor(h_new,'figure'), findall(groot,'Type','figure','Number',figNum+1)));
assert(isequal(h_old.Color, h_new.Color) && strcmp(h_old.Marker, h_new.Marker));
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20008;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

time = linspace(0,10,50)';
plotData = [time, sin(time), cos(time)];
errorID = '';
try
    fcn_plotRoad_animatePlot('plotXY', 0, [], plotData, [], [], figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:animatePlot:figNumTwice'));

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20009;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

time = linspace(0,10,50)';
plotData = [time, sin(time), cos(time)];

% Each row: the inputs, then the error ID expected
badCases = {
    {"plotXY", 0, [], plotData},          'plotRoad:animatePlot:badPlotTypeString'; % a string, not a character array
    {5, 0, [], plotData},                 'plotRoad:animatePlot:badPlotTypeString'; % a number
    {'plotSomething', 0, [], plotData},   'plotRoad:animatePlot:badPlotTypeString'; % not one of the four types
    {'plotXY', [0 1], [], plotData},      'plotRoad:animatePlot:badTimeIndex';      % two numbers
    {'plotXY', NaN, [], plotData},        'plotRoad:animatePlot:badTimeIndex';      % NaN
    {'plotXY', 0, [], plotData(:,1:2)},   'plotRoad:animatePlot:badPlotData';       % two columns
    {'plotXY', 0, [], [plotData time]},   'plotRoad:animatePlot:badPlotData';       % four columns
    {'plotXY', 0, [], 'abc'},             'plotRoad:animatePlot:badPlotData';       % not numbers
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_animatePlot(badCases{ith_case,1}{:}, [], [], 'FigNum', figNum);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end
close all;

%% Fast Mode Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ______        _     __  __           _        _______        _
% |  ____|      | |   |  \/  |         | |      |__   __|      | |
% | |__ __ _ ___| |_  | \  / | ___   __| | ___     | | ___  ___| |_ ___
% |  __/ _` / __| __| | |\/| |/ _ \ / _` |/ _ \    | |/ _ \/ __| __/ __|
% | | | (_| \__ \ |_  | |  | | (_) | (_| |  __/    | |  __/\__ \ |_\__ \
% |_|  \__,_|___/\__| |_|  |_|\___/ \__,_|\___|    |_|\___||___/\__|___/
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Fast%20Mode%20Tests
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% FAST Mode figures start with 8
% This function only draws, so with no figure number (empty or -1) it has
% nothing to do: it must open no figure and hand back the handles it got.

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,50)';
plotData = [time, sin(time), cos(time)];
Nfigures = numel(findall(groot,'Type','figure'));

h_animatedPlot = fcn_plotRoad_animatePlot('plotXYI', 0, [], plotData, ([]), ([]), ([]));

% No figure opened, and the (empty) handle list comes back unchanged
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(isempty(h_animatedPlot));

%% Basic example - NO FIGURE, fast mode

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,50)';
plotData = [time, sin(time), cos(time)];
Nfigures = numel(findall(groot,'Type','figure'));

h_animatedPlot = fcn_plotRoad_animatePlot('plotXYI', 0, [], plotData, ([]), ([]), (-1));

% No figure opened, and the (empty) handle list comes back unchanged
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(isempty(h_animatedPlot));

%% Basic example - NO FIGURE, fast mode as FigNum=-1

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

time = linspace(0,10,50)';
plotData = [time, sin(time), cos(time)];
Nfigures = numel(findall(groot,'Type','figure'));

h_animatedPlot = fcn_plotRoad_animatePlot('plotXYI', 0, [], plotData, [], [], FigNum=-1);

% No figure opened, and the (empty) handle list comes back unchanged
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(isempty(h_animatedPlot));

%% testing speed of function
% Not applicable - only a plotting function, and without a figure it does
% nothing

%% BUG cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%  ____  _    _  _____
% |  _ \| |  | |/ ____|
% | |_) | |  | | |  __    ___ __ _ ___  ___  ___
% |  _ <| |  | | | |_ |  / __/ _` / __|/ _ \/ __|
% | |_) | |__| | |__| | | (_| (_| \__ \  __/\__ \
% |____/ \____/ \_____|  \___\__,_|___/\___||___/
%
% See: http://patorjk.com/software/taag/#p=display&v=0&f=Big&t=BUG%20cases
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% All bug case figures start with the number 9

% close all;
% fprintf(1,'Figure: 9XXXXXX: TEST mode cases\n');

%% BUG

%% Fail conditions
if 1==0

    %% Should throw error because plotData does not have 3 column of numbers

    figNum = 90001;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

    % Fill in data
    % Check to see if XY data for the centerline of the original track lane was loaded earlier
    mat_filename = fullfile(cd,'Data','Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat');
    if exist(mat_filename,'file')
        load(mat_filename,'XY_data');
    end

    % Prep for GPS conversions
    % The true location of the track base station is [40.86368573°, -77.83592832°, 344.189 m].
    reference_latitude = 40.86368573;
    reference_longitude = -77.83592832;
    reference_altitude = 344.189;
    gps_object = GPS(reference_latitude,reference_longitude,reference_altitude); % Load the GPS class

    Npoints = length(XY_data(:,1));
    LLA_positions_matrix =  gps_object.ENU2WGSLLA([XY_data zeros(Npoints,1)]);


    time = linspace(0,10,Npoints)';
    plotData = [LLA_positions_matrix(1,:)', LLA_positions_matrix(2,:)', sin(time)];

    % Test the function
    plotFormat = [];
    colorMap = [];
    h_animatedPlot = fcn_plotRoad_animatePlot('plotLLI', 0, [], plotData(:,1:2), (plotFormat), (colorMap), (figNum));
    title(sprintf('Example %.0d: showing animated plotLLI',figNum), 'Interpreter','none');

    for ith_time = 1:100:length(plotData(:,1))
        fcn_plotRoad_animatePlot('plotLLI', ith_time, h_animatedPlot, plotData(:,1:2), (plotFormat), (colorMap), (figNum));
        pause(0.02*usejava('desktop'));
    end

    % Was a figure created?
    assert(all(ishandle(figNum)));

    % Check results
    assert(all(ishandle(h_animatedPlot(:))));

end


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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% fcn_INTERNAL_axesOfPlot
function axesHandle = fcn_INTERNAL_axesOfPlot(plotHandles)
% Returns the axes (regular or geographic) that holds the given plot
% handles. Use this instead of gca: during fast redraws, gca can still
% point at the axes of an earlier figure, including a geographic axes.
% NaN placeholders in the handle list, as returned for XYI and LLI plots,
% are skipped.
plotHandles = plotHandles(:);
validHandles = plotHandles(isgraphics(plotHandles));
if isempty(validHandles)
    error('No valid plot handle was given, so the axes cannot be found.');
end
axesHandle = ancestor(validHandles(1),{'axes','geoaxes'});
if isempty(axesHandle)
    error('The plot handle is not inside an axes.');
end
end % Ends fcn_INTERNAL_axesOfPlot
