% script_test_fcn_plotRoad_checkReadme.m
% tests fcn_plotRoad_checkReadme.m
%
% IVSG template: test script v1.2 (2026-12-12)

% REVISION HISTORY:
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - first write of the code (W020): DEMO 10001 checks this repo's own
%   % README, so the README check runs with the tests and the release
%   % test; TEST cases build a tiny repo in a temporary folder and check
%   % that each kind of problem is found
%
% 2026_12_23 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - the tiny repo's made-up function is now myTest_addOne: its old name
%   % started with fcn_, so DebugTools' release check took it for a call to
%   % another repo's function (W037)

% TO-DO:
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)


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
% Figures start with 1
%
% Each DEMO case is written to be copied: the call is on its own line,
% exactly as a person would type it, with a comment explaining each input.
% Anything only the test needs is marked "For automatic testing only".

close all;
fprintf(1,'Figure: 1XXXXXX: DEMO cases\n');

%% DEMO case: Check this repo's README against its code
figNum = 10001;
titleString = sprintf('DEMO case: Check this repo''s README against its code');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figHandle = figure(figNum); clf(figHandle);

% The repo's folder: the folder above Functions, where this function lives
repoFolder = fileparts(fileparts(which('fcn_plotRoad_checkReadme')));

% The call, exactly as you would type it:
%   repoFolder - the repo's folder, holding README.md, Functions and Images
%   FigNum     - the figure to plot a summary into (omit it for no plot)
[problems, checkCounts] = fcn_plotRoad_checkReadme(repoFolder, FigNum=figNum);

sgtitle(figHandle, titleString, 'Interpreter','none');

% For automatic testing only: check the results
% Check variable types
assert(iscell(problems));
assert(isstruct(checkCounts));

% Check variable sizes
assert(size(problems,2)<=1);
assert(all(isfield(checkCounts, {'NumFunctions','NumImages'})));

% Check variable values: this repo's README matches its code. If this
% fails, the message lists what to fix in README.md
assert(isempty(problems), 'README.md does not match the code:\n%s', strjoin(problems, newline));
assert(checkCounts.NumFunctions >= 1);
assert(checkCounts.NumImages >= 1);

% Make sure plot opened up: this case's figure has axes in it
assert(~isempty(findobj(figHandle,'Type','axes')));


%% Check assertions for basic path operations and function testing
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%                              _   _
%      /\                     | | (_)
%     /  \   ___ ___  ___ _ __| |_ _  ___  _ __  ___
%    / /\ \ / __/ __|/ _ \ '__| __| |/ _ \| '_ \/ __|
%   / ____ \\__ \__ \  __/ |  | |_| | (_) | | | \__ \
%  /_/    \_\___/___/\___|_|   \__|_|\___/|_| |_|___/
%
%
% See: https://patorjk.com/software/taag/#p=display&f=Big&t=Assertions
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Figures start with 2

close all;
fprintf(1,'Figure: 2XXXXXX: TEST cases\n');

%% TEST case: A README that matches its code has no problems
figNum = 20001;
titleString = sprintf('TEST case: A README that matches its code has no problems');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% For automatic testing only: a tiny repo in a temporary folder, with one
% function, a README section with its FORMAT call, and one image
testFolder = fcn_INTERNAL_makeTestRepo('matching', true, true, true);
[problems, checkCounts] = fcn_plotRoad_checkReadme(testFolder, FunctionPrefix='myTest_');

assert(isempty(problems), 'unexpected problems:\n%s', strjoin(problems, newline));
assert(isequal(checkCounts.NumFunctions, 1));
assert(isequal(checkCounts.NumImages, 1));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: Each kind of problem is found
figNum = 20002;
titleString = sprintf('TEST case: Each kind of problem is found');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

% No section for the function
testFolder = fcn_INTERNAL_makeTestRepo('noSection', false, true, true);
problems = fcn_plotRoad_checkReadme(testFolder, FunctionPrefix='myTest_');
assert(any(startsWith(problems, 'NO SECTION: myTest_addOne')), 'a missing section was not found');

% The README's FORMAT call differs from the header's
testFolder = fcn_INTERNAL_makeTestRepo('formatDiffers', true, false, true);
problems = fcn_plotRoad_checkReadme(testFolder, FunctionPrefix='myTest_');
assert(isequal(problems, {'FORMAT DIFFERS: myTest_addOne (header: y = myTest_addOne(x, (figNum)))'}), ...
    'a different FORMAT call was not found: %s', strjoin(problems, ' | '));

% An image the README shows is missing
testFolder = fcn_INTERNAL_makeTestRepo('missingImage', true, true, false);
problems = fcn_plotRoad_checkReadme(testFolder, FunctionPrefix='myTest_');
assert(isequal(problems, {'MISSING IMAGE: myTest_addOne.png'}), 'a missing image was not found');

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

%% TEST case: Wrong inputs are errors, each with its own ID
figNum = 20003;
titleString = sprintf('TEST case: Wrong inputs are errors, each with its own ID');
fprintf(1,'Figure %.0f: %s\n',figNum, titleString);
figure(figNum); close(figNum);

emptyFolder = fullfile(tempdir, 'test_fcn_plotRoad_checkReadme', 'noReadme');
if ~isfolder(emptyFolder)
    mkdir(emptyFolder);
end
badCases = {
    {fullfile(tempdir, 'test_fcn_plotRoad_checkReadme', 'doesNotExist')}, 'plotRoad:checkReadme:badFolder'; % no such folder
    {emptyFolder},                                                       'plotRoad:checkReadme:badFolder'; % no README.md
    {3},                                                                 'plotRoad:checkReadme:badFolder'; % not text
    {fcn_INTERNAL_makeTestRepo('matching', true, true, true), 'FunctionPrefix', 7}, 'plotRoad:checkReadme:badOption'}; % prefix not text
for ith_case = 1:size(badCases,1)
    flag_errored = false;
    try
        fcn_plotRoad_checkReadme(badCases{ith_case,1}{:});
    catch ME
        flag_errored = true;
        assert(strcmp(ME.identifier, badCases{ith_case,2}), 'case %.0f: error ID %s', ith_case, ME.identifier);
    end
    assert(flag_errored, 'case %.0f did not error', ith_case);
end

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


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
% Figures start with 8

close all;
fprintf(1,'Figure: 8XXXXXX: FAST mode cases\n');

%% Basic example - NO FIGURE
figNum = 80001;
fprintf(1,'Figure: %.0f: FAST mode, empty figNum\n',figNum);
figure(figNum); close(figNum);

testFolder = fcn_INTERNAL_makeTestRepo('matching', true, true, true);
problems = fcn_plotRoad_checkReadme(testFolder, FunctionPrefix='myTest_', FigNum=[]);
assert(isempty(problems));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Basic fast mode - NO FIGURE, FAST MODE
figNum = 80002;
fprintf(1,'Figure: %.0f: FAST mode, figNum=-1\n',figNum);
figure(figNum); close(figNum);

testFolder = fcn_INTERNAL_makeTestRepo('matching', true, true, true);
problems = fcn_plotRoad_checkReadme(testFolder, FunctionPrefix='myTest_', FigNum=-1);
assert(isempty(problems));

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));


%% Compare speeds of normal mode and fast mode
figNum = 80003;
fprintf(1,'Figure: %.0f: FAST mode comparisons\n',figNum);
figure(figNum);
close(figNum);

Niterations = 20;
testFolder = fcn_INTERNAL_makeTestRepo('matching', true, true, true);
fprintf(1,'Timing %.0f calls in normal and fast mode (about 1 s)...\n', Niterations);

% Normal mode
tic;
for ith_test = 1:Niterations
    problems = fcn_plotRoad_checkReadme(testFolder, FunctionPrefix='myTest_', FigNum=[]);
end
slow_method = toc;

% Fast mode, FigNum=-1
tic;
for ith_test = 1:Niterations
    problems = fcn_plotRoad_checkReadme(testFolder, FunctionPrefix='myTest_', FigNum=-1);
end
fast_method = toc;

% Make sure plot did NOT open up
figHandles = get(groot, 'Children');
assert(~any(figHandles==figNum));

fprintf(1,'Average time per call (ms): normal %.3f, fast mode %.3f\n', slow_method*1000/Niterations, fast_method*1000/Niterations);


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

%% BUG
% (none yet)

%% Fail conditions
if 1==0

    %% Fails because the folder does not exist
    fcn_plotRoad_checkReadme(fullfile(tempdir, 'no_such_folder'));

    %% Fails because FunctionPrefix is not text
    fcn_plotRoad_checkReadme(pwd, FunctionPrefix=7);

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

%% fcn_INTERNAL_makeTestRepo
function testFolder = fcn_INTERNAL_makeTestRepo(caseName, flagSection, flagSameFormat, flagImage)
% For automatic testing only: makes (or remakes) a tiny repo in a
% temporary folder: Functions/myTest_addOne.m, whose header has a
% FORMAT call; README.md, with a section for it (flagSection), its FORMAT
% call written the same (flagSameFormat) or with an input missing, and an
% image link; and the image itself in Images/ (flagImage). Never touches
% this repo.
testFolder = fullfile(tempdir, 'test_fcn_plotRoad_checkReadme', caseName);
for subFolder = {'', 'Functions', 'Images'}
    if ~isfolder(fullfile(testFolder, subFolder{1}))
        mkdir(fullfile(testFolder, subFolder{1}));
    end
end
functionText = sprintf(['function y = myTest_addOne(x, figNum)\n' ...
    '%% myTest_addOne\n%% Adds one.\n%%\n%% FORMAT:\n%%\n' ...
    '%%       y = myTest_addOne(x, (figNum))\n%%\n%% INPUTS:\n%%\n%%      x: a number\n' ...
    'y = x + 1;\nend\n']);
fcn_INTERNAL_writeText(fullfile(testFolder, 'Functions', 'myTest_addOne.m'), functionText);
if flagSameFormat
    readmeCall = 'y = myTest_addOne(x, (figNum))';
else
    readmeCall = 'y = myTest_addOne(x)';
end
readmeText = sprintf('# Test repo\n\n');
if flagSection
    readmeText = [readmeText sprintf('#### **myTest_addOne**\n\nadds one\n\n')];
end
readmeText = [readmeText sprintf(' **FORMAT:**\n\n  ```Matlab\n  %s\n  ```\n\n  <img src="./Images/myTest_addOne.png" alt="picture">\n', readmeCall)];
fcn_INTERNAL_writeText(fullfile(testFolder, 'README.md'), readmeText);
% Each case has its own folder, so a case without the image never had one
if flagImage
    imwrite(uint8(255*ones(4,4,3)), fullfile(testFolder, 'Images', 'myTest_addOne.png'));
end
end % Ends fcn_INTERNAL_makeTestRepo

%% fcn_INTERNAL_writeText
function fcn_INTERNAL_writeText(fileName, fileText)
% For automatic testing only: writes a text file as UTF-8
fileID = fopen(fileName, 'w', 'n', 'UTF-8');
fprintf(fileID, '%s', fileText);
fclose(fileID);
end % Ends fcn_INTERNAL_writeText
