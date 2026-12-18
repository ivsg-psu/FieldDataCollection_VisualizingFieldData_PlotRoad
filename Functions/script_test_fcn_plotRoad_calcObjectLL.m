%% script_test_fcn_plotRoad_calcObjectLL
% This is a script to exercise the function:
% fcn_plotRoad_calcObjectLL
% This function was written on 2026_12_18 by S. Brennan, sbrennan@psu.edu

% REVISION HISTORY:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_test_fcn_plotRoad_calcObjectLL
%   % * First write (W021, piece P3). TEST case 20002 measures the shape
%   %   error asked about in the design file, section 5.2. Each section
%   %   makes its own inputs, so it passes when run alone.

% TO-DO:
%
% 2026_12_18 by Sean Brennan, sbrennan@psu.edu
% - (none)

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

%% DEMO case: a car's body and four wheels, placed on the map facing northeast

figNum = 10001;
titleString = sprintf('DEMO case: a car''s body and four wheels, placed on the map facing northeast');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% The outline in the car's own frame, meters: x forward, y left, [0 0] at
% the middle of the rear axle. Body, then each wheel, separated by NaN rows
carXY = [
    3.6  0.9; -0.9  0.9; -0.9 -0.9; 3.6 -0.9; 3.6  0.9;   % body (closed)
    NaN NaN;  2.4  0.8;  3.0  0.8;                         % front left wheel
    NaN NaN;  2.4 -0.8;  3.0 -0.8;                         % front right wheel
    NaN NaN; -0.3  0.8;  0.3  0.8;                         % rear left wheel
    NaN NaN; -0.3 -0.8;  0.3 -0.8];                        % rear right wheel

% carXY: the outline; [40.8637 -77.8359]: the latitude and longitude of
% its [0 0] point (the anchor); pi/4: facing northeast (radians,
% counterclockwise from East); FigNum=figNum: the figure to show it in
carLL = fcn_plotRoad_calcObjectLL(carXY, [40.8637 -77.8359], pi/4, FigNum=figNum);

% Check results: one row per row in, NaN rows kept, the front further
% north and east than the back
assert(isequal(size(carLL), size(carXY)));
assert(isequal(isnan(carLL(:,1)), isnan(carXY(:,1))));
assert(carLL(1,1) > carLL(2,1) && carLL(1,2) > carLL(2,2));
assert(~isempty(findall(groot,'Type','figure','Number',figNum)));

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

%% Test case: headings: 0 faces East, pi/2 North, pi West; the anchor is exact

figNum = 20001;
titleString = sprintf('Test case: headings 0, pi/2 and pi face East, North and West; the anchor is exact');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

anchorLL = [40.8637 -77.8359];
pointXY = [0 0; 10 0];   % the anchor, and a point 10 m ahead
eastLL = fcn_plotRoad_calcObjectLL(pointXY, anchorLL, 0);
northLL = fcn_plotRoad_calcObjectLL(pointXY, anchorLL, pi/2);
westLL = fcn_plotRoad_calcObjectLL(pointXY, anchorLL, pi);
assert(max(abs(eastLL(1,:) - anchorLL)) < 1E-12);                  % the anchor itself
assert(eastLL(2,2) > anchorLL(2) && abs(eastLL(2,1) - anchorLL(1)) < 1E-6);    % East: longitude up
assert(northLL(2,1) > anchorLL(1) && abs(northLL(2,2) - anchorLL(2)) < 1E-9);  % North: latitude up
assert(westLL(2,2) < anchorLL(2));                                              % West: longitude down

%% Test case: the shape's error, about its own anchor and about a far reference point (design file 5.2)

figNum = 20002;
titleString = sprintf('Test case: the shape''s error about its own anchor, and about a reference point far away');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% A 4.5 m by 1.8 m car, anchored at its center, facing North
carXY = [2.25 0.9; -2.25 0.9; -2.25 -0.9; 2.25 -0.9];
referenceLLA = [40.8637 -77.8359 0];
% Its true shape, measured back in its own flat frame: each placed outline
% is converted back to meters about the car's own center (GPSClass
% fcn_GPS_lla2enu), and compared point by point with carXY turned North
carNorthEN = ([0 -1; 1 0]*carXY')';
for distanceKm = [0 1 10 100]
    % The car's center, distanceKm east of the reference point
    centerLLA = fcn_GPS_enu2lla([distanceKm*1000 0 0], referenceLLA);
    % (A) This function: the car converted about its own center
    ownLL = fcn_plotRoad_calcObjectLL(carXY, centerLLA(1:2), pi/2);
    % (B) The other way: the car's corners laid out in the far reference
    % point's flat frame, then converted about that point
    farLLA = fcn_GPS_enu2lla([carNorthEN + [distanceKm*1000 0] zeros(4,1)], referenceLLA);
    % Both measured back about the car's own center
    ownBack = fcn_GPS_lla2enu([ownLL zeros(4,1)], [centerLLA(1:2) 0]);
    farBack = fcn_GPS_lla2enu([farLLA(:,1:2) zeros(4,1)], [centerLLA(1:2) 0]);
    ownError = max(vecnorm(ownBack(:,1:2) - carNorthEN, 2, 2));
    farError = max(vecnorm(farBack(:,1:2) - carNorthEN, 2, 2));
    fprintf(1,'   car %5.0f km from the reference: corner error, own anchor %.2e m; far reference %.2e m\n', ...
        distanceKm, ownError, farError);
    % About its own anchor, the error is far under a millimeter anywhere
    assert(ownError < 1E-4);
end

%% Test case: each bad input gives its own error ID

figNum = 20003;
titleString = sprintf('Test case: each bad input gives its own error ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% Each row: the inputs, then the error ID expected
badCases = {
    {[1 2 3], [40.86 -77.83]},          'plotRoad:calcObjectLL:badObjectXY';   % three columns
    {'ab', [40.86 -77.83]},             'plotRoad:calcObjectLL:badObjectXY';   % text
    {[0 0; 1 1], 40.86},                'plotRoad:calcObjectLL:badAnchorLL';   % one number
    {[0 0; 1 1], [40.86 NaN]},          'plotRoad:calcObjectLL:badAnchorLL';   % NaN
    {[0 0; 1 1], [40.86 -77.83], [0 1]},'plotRoad:calcObjectLL:badHeading';    % two headings
    };
for ith_case = 1:size(badCases,1)
    errorID = '';
    try
        fcn_plotRoad_calcObjectLL(badCases{ith_case,1}{:}, 'FigNum', figNum);
    catch thisError
        errorID = thisError.identifier;
    end
    assert(strcmp(errorID, badCases{ith_case,2}), 'case %.0f: error ID ''%s''', ith_case, errorID);
end

% Nothing was plotted
assert(isempty(findall(groot,'Type','figure','Number',figNum)));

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

%% Basic example - NO FIGURE, empty FigNum and FigNum=-1

figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty FigNum and FigNum=-1\n',figNum);
figure(figNum); close(figNum);

boxXY = [1 1; -1 1; -1 -1; 1 -1; 1 1];
normalLL = fcn_plotRoad_calcObjectLL(boxXY, [40.8637 -77.8359], 0.3, FigNum=[]);
fastLL = fcn_plotRoad_calcObjectLL(boxXY, [40.8637 -77.8359], 0.3, FigNum=-1);
assert(isequal(normalLL, fastLL));
assert(isempty(findall(groot,'Type','figure')));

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

% (none yet)

%% Fail conditions
if 1==0

    %% An outline with three columns
    fcn_plotRoad_calcObjectLL([1 2 3], [40.86 -77.83]);

end
