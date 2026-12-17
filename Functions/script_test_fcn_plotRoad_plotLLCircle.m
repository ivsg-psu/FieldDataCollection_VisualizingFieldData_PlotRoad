%% script_test_fcn_plotRoad_plotLLCircle
% This is a script to exercise the function:
% fcn_plotRoad_plotLLCircle.m
% This function was written on 2024_08_15 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
% 
% 2024_08_15 by Sean Brennan, sbrennan@psu.edu
% - First write of the code
% 
% 2025_11_01 - Aneesh Batchu
% - Updated the script to the latest format
%
% 2026_12_09 - S. Brennan, drafted with Claude
% - Added TEST case 20006 (defaults into a figure with a plot, A21) and
%   20007 (no figure opens when nothing is plotted, A19, A20)
% - Header names this script's own function
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added FAST cases 80001 (empty figNum) and 80002 (-1 gives the same
%   outputs as normal mode); neither opens a figure (W009, X1)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10004 (the FigNum=
%   % form), TEST cases 20008 (both forms give the same plot, in figures
%   % 20008 and 20009), 20010 (both forms at once is an error), 20011
%   % (each bad input gives its own error ID), and FAST case 80003
%   % (FigNum=-1)

% TO-DO:
% 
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

%% DEMO case: Plotting with all defaults

figNum = 10001; 
titleString = sprintf('DEMO case: Plotting with all defaults');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

% Test the function
plotFormat = [];
colorMapStringOrMatrix = [];
maxColorsAngles = [];
[h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));
title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
subtitle('Showing basic plotting');

% Check results
% Was a figure created?
assert(all(ishandle(figNum)));

% Were plot handles returned?
assert(all(ishandle(h_geoplot(:))));

Ncolors = 1;
Nangles = 91;

% Are the dimensions of Lat Long data correct?
assert(isequal(Ncolors,length(AllLatData(:,1))));
assert(isequal(Ncolors,length(AllLonData(:,1))));
assert(Nangles==length(AllLonData(1,:)));
assert(length(AllLatData(1,:))==length(AllLonData(1,:)));

% Are the dimension of X Y data correct?
assert(isequal(Ncolors,length(AllXData(:,1))));
assert(isequal(Ncolors,length(AllYData(:,1))));
assert(length(AllXData(1,:))==length(AllYData(1,:)));
assert(length(AllXData(1,:))==length(AllLatData(1,:)));

% Are the dimensions of the ringColors correct?
assert(isequal(size(ringColors),[Ncolors 3]));

%% DEMO case: Specifying the color as a string

figNum = 10002; 
titleString = sprintf('DEMO case: Specifying the color as a string');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

% Test the function
plotFormat = 'r';
colorMapStringOrMatrix = [];
maxColorsAngles = [];
[h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));
title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
subtitle('Showing color string');

% Check results
% Was a figure created?
assert(all(ishandle(figNum)));

% Were plot handles returned?
assert(all(ishandle(h_geoplot(:))));

Ncolors = 1;
Nangles = 91;

% Are the dimensions of Lat Long data correct?
assert(isequal(Ncolors,length(AllLatData(:,1))));
assert(isequal(Ncolors,length(AllLonData(:,1))));
assert(Nangles==length(AllLonData(1,:)));
assert(length(AllLatData(1,:))==length(AllLonData(1,:)));

% Are the dimension of X Y data correct?
assert(isequal(Ncolors,length(AllXData(:,1))));
assert(isequal(Ncolors,length(AllYData(:,1))));
assert(length(AllXData(1,:))==length(AllYData(1,:)));
assert(length(AllXData(1,:))==length(AllLatData(1,:)));

% Are the dimensions of the ringColors correct?
assert(isequal(size(ringColors),[Ncolors 3]));

%% DEMO case: specifying the colorMap

figNum = 10003; 
titleString = sprintf('DEMO case: specifying the colorMap');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

% Test the function
plotFormat = [];
colorMapStringOrMatrix = hot;
maxColorsAngles = [];

[h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));
title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
subtitle('Showing color map');

% Check results
% Was a figure created?
assert(all(ishandle(figNum)));

% Were plot handles returned?
assert(all(ishandle(h_geoplot(:))));

Ncolors = 64;
Nangles = 91;

% Are the dimensions of Lat Long data correct?
assert(Ncolors==length(AllLatData(:,1)));
assert(Ncolors==length(AllLonData(:,1)));
assert(Nangles==length(AllLonData(1,:)));
assert(length(AllLatData(1,:))==length(AllLonData(1,:)));

% Are the dimension of X Y data correct?
assert(Ncolors==length(AllXData(:,1)));
assert(Ncolors==length(AllYData(:,1)));
assert(length(AllXData(1,:))==length(AllYData(1,:)));
assert(length(AllXData(1,:))==length(AllLatData(1,:)));

% Are the dimensions of the ringColors correct?
assert(isequal(size(ringColors),[Ncolors 3]));

%% DEMO case: Giving the figure number as FigNum=

figNum = 10004;
titleString = sprintf('DEMO case: Giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Test the function. [40.43073, -79.87261, 0]: the circle's center
% [Latitude Longitude Altitude]; 500: the radius in meters; 'b': blue;
% 'hot': a colormap, one ring per color; 8: at most 8 rings;
% FigNum=figNum: the figure to plot into ([] for no plot, -1 for fast mode)
h_geoplot = fcn_plotRoad_plotLLCircle([40.43073, -79.87261, 0], 500, 'b', 'hot', 8, FigNum=figNum);

% Check results: 8 rings, in this figure
assert(isequal(size(h_geoplot),[8 1]));
assert(all(ishandle(h_geoplot(:))));
assert(isequal(ancestor(h_geoplot(1),'figure'), findall(groot,'Type','figure','Number',figNum)));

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

%% Test case: Specifying the linestyle

% Plot data onto an empty figure. This will force the code to check to see
% if the figure has data inside it, and if not, it will prepare the figure
% the same way as a new figure.

figNum = 20001;
titleString = sprintf('Test case: Specifying the linestyle');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

% Test the function
plotFormat = '--';
colorMapStringOrMatrix = hot;
maxColorsAngles = [];

[h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));
title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
subtitle('Showing line style');

% Check results
% Was a figure created?
assert(all(ishandle(figNum)));

% Were plot handles returned?
assert(all(ishandle(h_geoplot(:))));

Ncolors = 64;
Nangles = 91;

% Are the dimensions of Lat Long data correct?
assert(Ncolors==length(AllLatData(:,1)));
assert(Ncolors==length(AllLonData(:,1)));
assert(Nangles==length(AllLonData(1,:)));
assert(length(AllLatData(1,:))==length(AllLonData(1,:)));

% Are the dimension of X Y data correct?
assert(Ncolors==length(AllXData(:,1)));
assert(Ncolors==length(AllYData(:,1)));
assert(length(AllXData(1,:))==length(AllYData(1,:)));
assert(length(AllXData(1,:))==length(AllLatData(1,:)));

% Are the dimensions of the ringColors correct?
assert(isequal(size(ringColors),[Ncolors 3]));

%% Test case: specifying the full plotFormat

figNum = 20002;
titleString = sprintf('Test case: specifying the full plotFormat');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

% Test the function
clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 1;
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
colorMapStringOrMatrix = 'hot';
maxColorsAngles = [];

[h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));
title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
subtitle('Showing full formatted plotting');

% Check results
% Was a figure created?
assert(all(ishandle(figNum)));

% Were plot handles returned?
assert(all(ishandle(h_geoplot(:))));

Ncolors = 64;
Nangles = 91;

% Are the dimensions of Lat Long data correct?
assert(Ncolors==length(AllLatData(:,1)));
assert(Ncolors==length(AllLonData(:,1)));
assert(Nangles==length(AllLonData(1,:)));
assert(length(AllLatData(1,:))==length(AllLonData(1,:)));

% Are the dimension of X Y data correct?
assert(Ncolors==length(AllXData(:,1)));
assert(Ncolors==length(AllYData(:,1)));
assert(length(AllXData(1,:))==length(AllYData(1,:)));
assert(length(AllXData(1,:))==length(AllLatData(1,:)));

% Are the dimensions of the ringColors correct?
assert(isequal(size(ringColors),[Ncolors 3]));

%% Test case: Specifying the color as a fade-out

figNum = 20003;
titleString = sprintf('Test case: Specifying the color as a fade-out');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

% Test the function
plotFormat = [0 0 1];
colorMapStringOrMatrix = [];
maxColorsAngles = [];

[h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));
title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
subtitle('Showing color fade-out');

% Check results
% Was a figure created?
assert(all(ishandle(figNum)));

% Were plot handles returned?
assert(all(ishandle(h_geoplot(:))));

Ncolors = 64;
Nangles = 91;

% Are the dimensions of Lat Long data correct?
assert(Ncolors==length(AllLatData(:,1)));
assert(Ncolors==length(AllLonData(:,1)));
assert(Nangles==length(AllLonData(1,:)));
assert(length(AllLatData(1,:))==length(AllLonData(1,:)));

% Are the dimension of X Y data correct?
assert(Ncolors==length(AllXData(:,1)));
assert(Ncolors==length(AllYData(:,1)));
assert(length(AllXData(1,:))==length(AllYData(1,:)));
assert(length(AllXData(1,:))==length(AllLatData(1,:)));

% Are the dimensions of the ringColors correct?
assert(isequal(size(ringColors),[Ncolors 3]));

%% Test case: Changing maxColors

figNum = 20004;
titleString = sprintf('Test case: Changing maxColors');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

% Test the function
colormapMatrix = colormap('winter');
colormapMatrix = flipud(colormapMatrix);

clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = 'none';
plotFormat.MarkerSize = 10;
colorMapStringOrMatrix = colormapMatrix;
maxColorsAngles = 128;
[h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));
title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
subtitle('Showing different max colors');

% Check results
% Was a figure created?
assert(all(ishandle(figNum)));

% Were plot handles returned?
assert(all(ishandle(h_geoplot(:))));

Ncolors = 128;
Nangles = 91;

% Are the dimensions of Lat Long data correct?
assert(Ncolors==length(AllLatData(:,1)));
assert(Ncolors==length(AllLonData(:,1)));
assert(Nangles==length(AllLonData(1,:)));
assert(length(AllLatData(1,:))==length(AllLonData(1,:)));

% Are the dimension of X Y data correct?
assert(Ncolors==length(AllXData(:,1)));
assert(Ncolors==length(AllYData(:,1)));
assert(length(AllXData(1,:))==length(AllYData(1,:)));
assert(length(AllXData(1,:))==length(AllLatData(1,:)));

% Are the dimensions of the ringColors correct?
assert(isequal(size(ringColors),[Ncolors 3]));


%% Test case: Animate a "radar" view with colormap

figNum = 20005;
titleString = sprintf('Test case: Animate a "radar" view with colormap');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

% Fill in data
LLcenter = [40.43073, -79.87261, 0];
radius = 1000; 

% Test the function
colormapMatrix = colormap('winter');
colormapMatrix = flipud(colormapMatrix);

clear plotFormat
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 3;
plotFormat.Marker = 'none';
plotFormat.MarkerSize = 10;
colorMapStringOrMatrix = colormapMatrix;
maxColorsAngles = [16 90];
[~, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (-1));

%%%%%% Plot by angles
% NOTE: when plotting by angles, we only need the first and last point, as
% radial projections are just lines
Nangles = length(AllLatData(1,:));
AllLatDataReduced = [LLcenter(1,1)*ones(1,Nangles); AllLatData(end,:)];
AllLonDataReduced = [LLcenter(1,2)*ones(1,Nangles); AllLonData(end,:)];

figure(figNum);
clf;

Nplots = length(ringColors(:,1));
h_geoplot = fcn_plotRoad_plotLL((LLcenter(1,1:2)), (plotFormat), (figNum));
set(gca,'MapCenter',LLcenter(1,1:2));

h_colors = zeros(Nplots,1);
for ith_angle = 1:Nplots

    % Append the color to the current plot format
    tempPlotFormat = plotFormat;
    tempPlotFormat.Color = ringColors(Nplots - ith_angle + 1,:);

    % Update the X and Y data to select only the points in this
    % angle
    X_data_selected = AllLatDataReduced(:,ith_angle);
    Y_data_selected = AllLonDataReduced(:,ith_angle);

    % Do the plotting
    h_colors(ith_angle,1)  = fcn_plotRoad_plotLL([X_data_selected Y_data_selected], (tempPlotFormat), (figNum));
end

%%%%% Peform the animation
angleSkipInterval = Nangles-1;
allNanAngles = nan*AllLatData(:,1);
NfadeColors = length(ringColors(:,1));

if 1==1
    % Method: change the data on only a small set of handles that are
    % always on

    % This "while" method shuts radii on/off using specific indicies. 
    timeIndex = 0;
    while(timeIndex<200)          
        timeIndex = timeIndex+1;
        timeIndexEnd = timeIndex+NfadeColors;
        indicies_on_raw = (timeIndex:timeIndexEnd)';
        indicies_on = mod(indicies_on_raw,Nangles)+1;

        % Change coordinates for rings that are on
        for ith_angle = 1:NfadeColors
            angle_to_change = indicies_on(ith_angle);
            set(h_colors(ith_angle),'LatitudeData',AllLatDataReduced(:,angle_to_change),'LongitudeData', AllLonDataReduced(:,angle_to_change));
        end
        pause(0.02);
    end
end

%% Test case: defaults into a figure that already has a plot
% Bug A21 (found 2026-12-09): with no plotFormat, a second circle plotted
% into a figure that already held a plot stopped with "Unrecognized
% function or variable 'flag_make_new_plot'".

figNum = 20006;
titleString = sprintf('Test case: defaults into a figure that already has a plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

LLcenter = [40.43073, -79.87261, 0];

% First circle into the empty figure, then a second one into the same figure
fcn_plotRoad_plotLLCircle(LLcenter, 1000, ([]), ([]), ([]), (figNum));
h_geoplot = fcn_plotRoad_plotLLCircle(LLcenter, 500, ([]), ([]), ([]), (figNum));

% The second circle was plotted, in the same map axes as the first
assert(all(ishandle(h_geoplot(:))));
assert(isequal(ancestor(h_geoplot(1),'figure'), figure(figNum)));
assert(1==length(findobj(figNum,'Type','geoaxes')));
close all;

%% Test case: no figure opens when nothing is plotted
% Bugs A19, A20 in this function (found 2026-12-09): the default color was
% read with gca, and a colorMap name was looked up with colormap(name);
% both open a figure even when no figNum is given.

figNum = 20007;
titleString = sprintf('Test case: no figure opens when nothing is plotted');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
close all;

LLcenter = [40.43073, -79.87261, 0];

% Only the required inputs
[~, AllLatData] = fcn_plotRoad_plotLLCircle(LLcenter, 1000);
assert(isempty(findall(groot,'Type','figure')));
assert(~isempty(AllLatData));

% A colorMap given by name
fcn_plotRoad_plotLLCircle(LLcenter, 1000, ([]), ('hot'), (16));
assert(isempty(findall(groot,'Type','figure')));

%% Test case: the FigNum= form and the older 6th-input form give the same plot

figNum = 20008;
titleString = sprintf('Test case: the FigNum= form and the 6th-input form give the same plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);
figure(figNum+1); close(figNum+1);

LLcenter = [40.43073, -79.87261, 0];

% Old form, then new form, each into its own figure
[h_geoplotOld, latOld, lonOld, ~, ~, colorsOld] = fcn_plotRoad_plotLLCircle(LLcenter, 800, [], 'winter', 6, figNum);
[h_geoplotNew, latNew, lonNew, ~, ~, colorsNew] = fcn_plotRoad_plotLLCircle(LLcenter, 800, [], 'winter', 6, FigNum=figNum+1);

% Check results: the same rings and colors, each in the figure asked for.
% Figures are found by handle, not gcf (in hidden runs gcf can jump)
assert(isequaln(latOld, latNew) && isequaln(lonOld, lonNew) && isequal(colorsOld, colorsNew));
assert(isequal(size(h_geoplotOld), size(h_geoplotNew)));
for ith_ring = 1:length(h_geoplotOld)
    assert(isequal(ancestor(h_geoplotOld(ith_ring),'figure'), findall(groot,'Type','figure','Number',figNum)));
    assert(isequal(ancestor(h_geoplotNew(ith_ring),'figure'), findall(groot,'Type','figure','Number',figNum+1)));
    assert(isequal(get(h_geoplotOld(ith_ring),'Color'), get(h_geoplotNew(ith_ring),'Color')));
end
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20010;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

errorID = '';
try
    fcn_plotRoad_plotLLCircle([40.43073, -79.87261, 0], 800, [], [], [], figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:plotLLCircle:figNumTwice'));

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

%% Test case: each bad input gives its own error ID

figNum = 20011;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
goodCenter = [40.43073, -79.87261, 0];
badCases = {
    {[40.43073, -79.87261], 800},               'plotRoad:plotLLCircle:badLLcenter';   % two columns
    {[goodCenter; goodCenter], 800},            'plotRoad:plotLLCircle:badLLcenter';   % two rows
    {[40.43073, NaN, 0], 800},                  'plotRoad:plotLLCircle:badLLcenter';   % a NaN
    {'abc', 800},                               'plotRoad:plotLLCircle:badLLcenter';   % not numbers
    {goodCenter, [800 900]},                    'plotRoad:plotLLCircle:badRadius';     % two values
    {goodCenter, NaN},                          'plotRoad:plotLLCircle:badRadius';     % NaN
    {goodCenter, '800'},                        'plotRoad:plotLLCircle:badRadius';     % text
    {goodCenter, 800, {'b-'}},                  'plotRoad:plotLLCircle:badPlotFormat'; % a cell array
    {goodCenter, 800, 'blue-line'},             'plotRoad:plotLLCircle:badPlotFormat'; % text longer than 4 characters
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_plotLLCircle(badCases{ith_case,1}{:}, 'FigNum', figNum);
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

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');
% With an empty figure number or -1 the function only calculates the
% circle points: it must open no figure, and fast mode must give the same
% points as normal mode.

%% Basic example - NO FIGURE

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

LLcenter = [40.43073, -79.87261, 0];
radius = 1000;
Nfigures = numel(findall(groot,'Type','figure'));

[~, AllLatData, AllLonData] = fcn_plotRoad_plotLLCircle(LLcenter, radius, ([]), ([]), ([16 90]), ([]));

% No figure opened, and the points were calculated
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(~isempty(AllLatData) && isequal(size(AllLatData), size(AllLonData)));

%% Basic example - NO FIGURE, fast mode gives the same points

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

LLcenter = [40.43073, -79.87261, 0];
radius = 1000;
Nfigures = numel(findall(groot,'Type','figure'));

[~, normalLat, normalLon, normalX, normalY, normalColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, ([]), ([]), ([16 90]), ([]));
[~, fastLat,   fastLon,   fastX,   fastY,   fastColors]   = fcn_plotRoad_plotLLCircle(LLcenter, radius, ([]), ([]), ([16 90]), (-1));

% No figure opened, and fast mode gave the same outputs
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(isequaln(fastLat, normalLat));
assert(isequaln(fastLon, normalLon));
assert(isequaln(fastX, normalX));
assert(isequaln(fastY, normalY));
assert(isequal(fastColors, normalColors));

%% Basic example - NO FIGURE, FigNum=-1 gives the same points

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

LLcenter = [40.43073, -79.87261, 0];
radius = 1000;
Nfigures = numel(findall(groot,'Type','figure'));

[~, normalLat, normalLon] = fcn_plotRoad_plotLLCircle(LLcenter, radius, [], [], [16 90]);
[~, fastLat,   fastLon]   = fcn_plotRoad_plotLLCircle(LLcenter, radius, [], [], [16 90], FigNum=-1);

% No figure opened, and fast mode gave the same outputs
assert(numel(findall(groot,'Type','figure'))==Nfigures);
assert(isequaln(fastLat, normalLat) && isequaln(fastLon, normalLon));

%% testing speed of function
% Nothing to test - figure number is an argument

% %% Basic example - NO FIGURE
% 
% figNum = 80001;
% fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
% figure(figNum); close(figNum);
% 
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% 
% %% Basic example - NO FIGURE
% 
% figNum = 80002;
% fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
% figure(figNum); close(figNum);
% 
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));
% 
% %% Compare speeds of pre-calculation versus post-calculation versus a fast variant
% 
% figNum = 80003;
% fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
% figure(figNum); close(figNum);
% 
% Niterations = 100;
% 
% % Do calculation without pre-calculation
% tic;
% for ith_test = 1:Niterations
% 
% 
% 
% end
% slow_method = toc;
% 
% % Do calculation with pre-calculation, FAST_MODE on
% tic;
% 
% for ith_test = 1:Niterations
% 
% 
% 
% end
% fast_method = toc;
% 
% 
% % Plot results as bar chart
% figure(373737);
% clf;
% hold on;
% 
% X = categorical({'Normal mode','Fast mode'});
% X = reordercats(X,{'Normal mode','Fast mode'}); % Forces bars to appear in this exact order, not alphabetized
% Y = [slow_method fast_method ]*1000/Niterations;
% bar(X,Y)
% ylabel('Execution time (Milliseconds)')
% 
% % Make sure plot did NOT open up
% figHandles = get(groot, 'Children');
% assert(~any(figHandles==figNum));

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

    %% Should throw error because LLcenter must have 3 columns

    figNum = 90001;
    fprintf(1,'Figure: %.0f:Bug case\n',figNum);
    figure(figNum); close(figNum);

    % Fill in data
    LLcenter = [40.43073, -79.87261, 0];
    radius = 1000;

    % Test the function
    plotFormat = [];
    colorMapStringOrMatrix = [];
    maxColorsAngles = [];
    [h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter(:,1:2), radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), (figNum));
    title(sprintf('Example %.0d: fcn_plotRoad_plotLLCircle',figNum), 'Interpreter','none');
    subtitle('Showing basic plotting');

    % Check results

    % Were plot handles returned?
    assert(all(ishandle(h_geoplot(:))));

    Ncolors = 1;
    Nangles = 91;

    % Are the dimensions of Lat Long data correct?
    assert(isequal(Ncolors,length(AllLatData(:,1))));
    assert(isequal(Ncolors,length(AllLonData(:,1))));
    assert(Nangles==length(AllLonData(1,:)));
    assert(length(AllLatData(1,:))==length(AllLonData(1,:)));

    % Are the dimension of X Y data correct?
    assert(isequal(Ncolors,length(AllXData(:,1))));
    assert(isequal(Ncolors,length(AllYData(:,1))));
    assert(length(AllXData(1,:))==length(AllYData(1,:)));
    assert(length(AllXData(1,:))==length(AllLatData(1,:)));

    % Are the dimensions of the ringColors correct?
    assert(isequal(size(ringColors),[Ncolors 3]));

    % Make sure plot did NOT open up
    figHandles = get(groot, 'Children');
    assert(~any(figHandles==figNum));

end
