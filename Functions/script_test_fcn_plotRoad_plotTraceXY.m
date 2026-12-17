%% script_test_fcn_plotRoad_plotTraceXY.m
% This is a script to exercise the function: fcn_plotRoad_plotTraceXY.m
% This function was written on 2023_08_14 by S. Brennan, sbrennan@psu.edu


% REVISION HISTORY:
% 2023_08_14 by Sean Brennan, sbrennan@psu.edu
% - First write of the code
% 2025_11_02 - Aneesh Batchu
% - Updated the script to the latest format
%
% 2026_12_11 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Added FAST cases 80001 (empty figNum: one new figure, one line handle
%   per trace) and 80002 (-1: no figure; failed before the B003 fix)
%   (W009, X1, X5)
% - Added a fail-condition case, 90001 (too many inputs) (W009, X6)
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - Function template v1.2 (W025): added DEMO case 10003 (the FigNum=
%   % form), TEST cases 20003 (both forms give the same plot), 20004
%   % (both forms at once is an error), 20005 (each bad input gives its own
%   % error ID), and FAST case 80003 (FigNum=-1)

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

%% DEMO case: showing plot of entire cell array
% Load the first marker cluster - call it by name

figNum = 10001; 
titleString = sprintf('DEMO case: Showing plot of entire cell array)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

plotFormat = [];
flag_plot_headers_and_tailers = [];

ENU_positions_cell_array = fcn_INTERNAL_loadData;

% Plot ENU cell array
h_plot = fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, (plotFormat), (flag_plot_headers_and_tailers), (figNum));

title(sprintf('Fig %.0d: showing plot of entire cell array in ENU',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(h_plot)));


%% DEMO case: showing plot of entire cell arra
% Load the first marker cluster - call it by name

figNum = 10002; 
titleString = sprintf('DEMO case: Showing plot of entire cell array)');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

plotFormat = [];
flag_plot_headers_and_tailers = [];

ENU_positions_cell_array = fcn_INTERNAL_loadData;

for ith_data = 1:length(ENU_positions_cell_array)
    ENU_data_to_plot = ENU_positions_cell_array{ith_data};

    % Plot ENU cell array
    h_plot = fcn_plotRoad_plotTraceXY(ENU_data_to_plot, (plotFormat), (flag_plot_headers_and_tailers), (figNum));
    
    % Check results
    assert(all(ishandle(h_plot)));


end

title(sprintf('Fig %.0d: showing plot of entire cell array in ENU',figNum),'Interpreter','none');

% Check results
assert(all(ishandle(h_plot)));

%% DEMO case: giving the figure number as FigNum=

figNum = 10003;
titleString = sprintf('DEMO case: giving the figure number as FigNum=');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

ENU_positions_cell_array = fcn_INTERNAL_loadData;

% Plot the traces. ENU_positions_cell_array: one [X Y Z] matrix per
% trace; []: the default plot style (magenta); 1: mark each head and
% tail; FigNum=figNum: the figure to plot into ([] for a new figure, -1
% for fast mode)
h_plot = fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, [], 1, FigNum=figNum);

% Check results: one line per trace, all in this figure
assert(numel(h_plot)==numel(ENU_positions_cell_array));
assert(all(ishandle(h_plot)));
assert(isequal(ancestor(h_plot(1),'figure'), findall(groot,'Type','figure','Number',figNum)));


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

%% Test case: showing plot_color
% Load the first marker cluster - call it by name

figNum = 20001;
titleString = sprintf('Test case: showing plot_color');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

flag_plot_headers_and_tailers = 0;

clear plotFormat
plotFormat.Color = [0 0 1];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 5;


ENU_positions_cell_array = fcn_INTERNAL_loadData;

% Plot ENU cell array
h_plot = fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, (plotFormat), (flag_plot_headers_and_tailers), (figNum));

title(sprintf('Fig %.0d: showing plot_color',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(h_plot)));


%% Test case: showing flag_plot_headers_and_tailers, otherwise same as Ex 3
% Load the first marker cluster - call it by name

figNum = 20002;
titleString = sprintf('Test case: showing flag_plot_headers_and_tailers, otherwise same as Ex 3');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); clf;

flag_plot_headers_and_tailers = 1;

clear plotFormat
plotFormat.Color = [0 0 1];
plotFormat.Marker = '.';
plotFormat.MarkerSize = 10;
plotFormat.LineStyle = '-';
plotFormat.LineWidth = 5;

ENU_positions_cell_array = fcn_INTERNAL_loadData;

% Plot ENU cell array
h_plot = fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, (plotFormat), (flag_plot_headers_and_tailers), (figNum));

title(sprintf('Fig %.0d: showing flag_plot_headers_and_tailers',figNum), 'Interpreter','none');

% Check results
assert(all(ishandle(h_plot)));

%% Test case: the FigNum= form and the older 4th-input form give the same plot

figNum = 20003;
titleString = sprintf('Test case: the FigNum= form and the 4th-input form give the same plot');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

ENU_positions_cell_array = fcn_INTERNAL_loadData;

% Old form, then new form, each into its own figure
h_plotOld = fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, 'b.-', 1, figNum);
h_plotNew = fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, 'b.-', 1, FigNum=figNum+1);

% Check results: the same lines, each in the figure asked for. Figures are
% found by handle, not gcf (in hidden runs gcf can jump)
figOld = findall(groot,'Type','figure','Number',figNum);
figNew = findall(groot,'Type','figure','Number',figNum+1);
assert(isequal(ancestor(h_plotOld(1),'figure'), figOld));
assert(isequal(ancestor(h_plotNew(1),'figure'), figNew));
assert(numel(h_plotOld)==numel(h_plotNew));
% (For a cell array the handles come back as numbers, so get() reads them)
for ith_line = 1:numel(h_plotOld)
    assert(isequal(get(h_plotOld(ith_line),'XData'), get(h_plotNew(ith_line),'XData')));
    assert(isequal(get(h_plotOld(ith_line),'YData'), get(h_plotNew(ith_line),'YData')));
    assert(isequal(get(h_plotOld(ith_line),'Color'), get(h_plotNew(ith_line),'Color')));
end
% Same number of lines in each figure, head and tail marks included
assert(numel(findall(figOld,'Type','line'))==numel(findall(figNew,'Type','line')));
close all;

%% Test case: giving the figure number in both forms at once is an error

figNum = 20004;
titleString = sprintf('Test case: giving the figure number in both forms at once is an error');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

XYdata = [0 0; 1 1; 2 0];
Nfigures = numel(findall(groot,'Type','figure'));
errorID = '';
try
    fcn_plotRoad_plotTraceXY(XYdata, [], 1, figNum, FigNum=figNum);
catch thisError
    errorID = thisError.identifier;
end
assert(strcmp(errorID, 'plotRoad:plotTraceXY:figNumTwice'));

% No figure opened
assert(numel(findall(groot,'Type','figure'))==Nfigures);

%% Test case: each bad input gives its own error ID

figNum = 20005;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {'abc'},                           'plotRoad:plotTraceXY:badXYdata';                    % text, not numbers
    {struct('X',1)},                   'plotRoad:plotTraceXY:badXYdata';                    % a structure
    {[0 0; 1 1], [], [1 1]},           'plotRoad:plotTraceXY:badFlagPlotHeadersAndTailers'; % two values
    {[0 0; 1 1], [], 'yes'},           'plotRoad:plotTraceXY:badFlagPlotHeadersAndTailers'; % text
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        % After {:}, the option is given as 'FigNum', value: MATLAB does not
        % allow FigNum=value there
        fcn_plotRoad_plotTraceXY(badCases{ith_case,1}{:}, 'FigNum', figNum);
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

%% Basic example - empty figNum opens one new figure
% An empty figure number means "plot into a new figure". A cell array of
% traces gives one line handle per trace.

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

ENU_positions_cell_array = fcn_INTERNAL_loadData;
Nfigures = numel(findall(groot,'Type','figure'));

h_plot = fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, ([]), (0), ([]));

% Exactly one new figure, and one line handle per trace
assert(numel(findall(groot,'Type','figure'))==Nfigures+1);
assert(numel(h_plot)==numel(ENU_positions_cell_array));
assert(all(isgraphics(h_plot,'line')));
close all;

%% Basic example - figNum = -1 plots nothing
% Fast mode: no input checks and no plot, so no figure may open.

figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

ENU_positions_cell_array = fcn_INTERNAL_loadData;
Nfigures = numel(findall(groot,'Type','figure'));

fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, ([]), (0), (-1));

% No figure opened
assert(numel(findall(groot,'Type','figure'))==Nfigures);

%% Basic example - FigNum=-1 plots nothing

figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode, FigNum=-1\n',figNum);
figure(figNum); close(figNum);

ENU_positions_cell_array = fcn_INTERNAL_loadData;
Nfigures = numel(findall(groot,'Type','figure'));

h_plot = fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, [], 0, FigNum=-1);

% Nothing plotted, and no figure opened
assert(isequal(h_plot,0));
assert(numel(findall(groot,'Type','figure'))==Nfigures);

%% testing speed of function
% Not done: in fast mode the function draws nothing, so there is nothing
% to time against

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
% These calls are meant to stop with an error, so they never run in the
% test suite; change 1==0 to 1==1 to see each error message.
if 1==0

    %% FAIL 1: too many inputs (at most 4)
    figNum = 90001;
    fprintf(1,'Figure: %.0f: FAIL case, too many inputs\n',figNum);
    figure(figNum); close(figNum);

    ENU_positions_cell_array = fcn_INTERNAL_loadData;
    fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, ([]), (0), (figNum), ('extra input'));

end




function ENU_positions_cell_array = fcn_INTERNAL_loadData

% load from data
ENU_positions_cell_array{1} = 1.0e+02 *[

-0.681049494040000  -1.444101004200000   0.225959982543000
-0.635840916402000  -1.480360972130000   0.225959615156000
-0.591458020164000  -1.513620272760000   0.225949259327000
-0.526826099435000  -1.557355626820000   0.226468769561000
-0.455230413850000  -1.601954836740000   0.226828212563000
-0.378844266810000  -1.644026018910000   0.227087638509000
-0.302039949257000  -1.680678797970000   0.227207090339000
-0.217481846757000  -1.715315663660000   0.227336509752000
-0.141767378277000  -1.742610853740000   0.227585981357000
-0.096035753167200  -1.756950994360000   0.227825672033000
];

ENU_positions_cell_array{2} = 1.0e+02 *[

-0.096035753167200  -1.756950994360000   0.227825672033000
-0.046217812938600  -1.771005260420000   0.227995337636000
0.025700956316500  -1.787638230440000   0.228144884542000
0.098357974826600  -1.800501473440000   0.228144450639000
0.177152561887000  -1.810690305340000   0.228123991965000
0.273236198681000  -1.817654871680000   0.228263454451000
0.364501910235000  -1.819114777210000   0.228492957384000
0.478769749755000  -1.813569236680000   0.228312361316000
0.578252405450000  -1.801635770890000   0.228621877252000
0.673410108325000  -1.783910295550000   0.228621444283000
0.781523906444000  -1.756930070190000   0.228470963597000
0.889917048000000  -1.721948466680000   0.228650501826000
0.992406509804000  -1.681063720990000   0.228310085456000
1.103055017650000  -1.628270864690000   0.228849643172000
1.239723948340000  -1.548705836180000   0.229439122979000
1.339251709010000  -1.483153008740000   0.230088675427000
];

ENU_positions_cell_array{3} = 1.0e+02 *[

1.339251709010000  -1.483153008740000   0.230088675427000
1.390220496380000  -1.447536755330000   0.230688406825000
1.500649039670000  -1.366687645210000   0.231947695749000
1.619936232260000  -1.276276969780000   0.232946659694000
1.658497814730000  -1.246290733430000   0.232756264199000
1.726179576070000  -1.194134129080000   0.233285471766000
1.794279852100000  -1.141732303180000   0.233674556691000
1.843697046830000  -1.103673506040000   0.233793821086000
1.910881897570000  -1.051369238160000   0.233222732062000
1.977969375100000  -1.000036991350000   0.234591516738000
2.068718586050000  -0.930372260841000   0.234979699947000
2.156970005120000  -0.862078062070000   0.235407742313000
2.250276408100000  -0.790321941946000   0.235655454741000
2.325942215980000  -0.732634183262000   0.235873435191000
2.399021146270000  -0.676636598005000   0.236361352612000
2.474931357600000  -0.618332934789000   0.236659049556000
2.549576311420000  -0.561057731254000   0.236856644300000
2.619865592130000  -0.506750602539000   0.237104255992000
2.678747493610000  -0.461078483932000   0.237282161108000
2.733351558350000  -0.418913036557000   0.237370139513000
2.817368600250000  -0.354774607364000   0.237136878544000
2.890132472030000  -0.298398935810000   0.238023917403000
2.958342902630000  -0.245730396869000   0.238551020311000
3.022800229050000  -0.195952921879000   0.238668175184000
3.090309635410000  -0.143496389415000   0.239285083890000
3.154853774550000  -0.093981341725300   0.239102022359000
3.228508266550000  -0.037237819080300   0.239008399590000
3.294531008890000   0.013364746657600   0.239325038737000
3.347855324030000   0.054476705490200   0.239382243889000
3.410794169220000   0.102364292519000   0.240278855067000
3.489861812030000   0.162838824587000   0.240064458640000
3.560042302360000   0.216146186620000   0.240130428855000
3.638139977820000   0.275334615114000   0.240585802681000
3.721450737040000   0.339180331666000   0.240930689915000
3.809597399650000   0.406379169292000   0.241165100709000
3.900050945570000   0.475638580737000   0.241129163056000
3.982613892930000   0.538223979629000   0.241263570378000
4.061187445720000   0.599298131740000   0.241768075210000
];

ENU_positions_cell_array{4} = 1.0e+02 *[

4.061187445720000   0.599298131740000   0.241768075210000
4.151958465970000   0.672552042441000   0.241971507236000
4.240694971640000   0.751542411688000   0.242794794590000
4.312200354840000   0.825206523025000   0.242829094571000
4.373338107310000   0.895670512718000   0.243033985961000
4.437267496340000   0.980974659389000   0.243898317745000
4.498262514620000   1.079682605530000   0.245192453662000
4.548525556310000   1.193543635030000   0.246706860636000
4.577024497810000   1.296471982690000   0.248232811363000
4.592437993220000   1.394261623260000   0.249939637162000
4.598790818700000   1.506113691290000   0.250706630741000
];

ENU_positions_cell_array{5} =  1.0e+02 *[
    4.598790818700000   1.506113691290000   0.250706630741000
    4.596661110239999   1.568128878250000   0.251335285541000
    4.583246426620000   1.675270749070000   0.252583519421000
    4.561186217190000   1.769497222660000   0.253722548098000
    4.525806593920000   1.867642539130000   0.254812259350000
    4.485891020010000   1.948186043530000   0.255902659702000
    4.420143114050000   2.050532875340000   0.257284028077000];

end
