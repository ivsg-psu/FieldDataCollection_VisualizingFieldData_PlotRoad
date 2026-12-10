%% Introduction to and Purpose of the Plot Road codes
% This is a strter script to show the primary functionality of the
% plotRoad library.
%
% This is the explanation of the code that can be found by running
%
%       script_demo_plotRoad
%
% This is a script to demonstrate the functions within the PlotRoad code
% library. This code repo is typically located at:
%
%   https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad
% 
% If you have questions or comments, please contact Sean Brennan at
% sbrennan@psu.edu
%
% HOW TO USE THIS DEMO: run it. After the install, a menu lists the
% demonstrations in the DemoScripts folder; type a demo's number and press
% Enter to run it. Each demo tells its story in one figure, and each is
% explained step by step in Documents/Documentation_PlotRoad_Demo<name>.md.
%
% IVSG template: main demo v1.2 (2026-11-29)


% REVISION HISTORY:
% 
% 2023_06_01 by Sean Brennan, sbrennan@psu.edu and vbw5054@psu.edu
% - First write of code using LoadWZ code as starter
%
% 2023_08_10 by Sean Brennan, sbrennan@psu.edu
% - Changed name to PlotRoad to allow more flexibility for non-track plots
% 
% 2023_09_04 by Sean Brennan, sbrennan@psu.edu
% - Added animatePlot function
% 
% 2024_09_26 by Sean Brennan, sbrennan@psu.edu
% - Updated function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
% 
% 2025_07_15 by Sean Brennan, sbrennan@psu.edu
% - Deprecated fcn_plotRoad_extractFormatFromString to move this function
%    % to fcn_DebugTools_extractPlotFormatFromString
% - Updated dependencies to DebugTools_v2025_07_15
% - Updated dependencies to PathClass_v2025_07_06
% - Updated dependencies to BreakDataIntoLaps_v2025_07_05
% - Removed call to geometry library
% - Cleaned some broken test scripts that were failing due to undeclared
%    % variables
% 
% 2025_10_31 - Aneesh Batchu
% - Wrote the function "fcn_plotRoad_zoomToRegion" and the script
% - Checked the verification list 
% 
% 2025_11_02 - Aneesh Batchu
% - Checked the verification list to release the repo
% - Updated all the scripts, functions and demo script to the latest format
% - Ran the fucntion that runs all the scripts to check for errors. 
% 
% 2025_11_03 by Sean Brennan, sbrennan@psu.edu
% - added LargeData to .gitIgnore
% - deleted global variable commented out sections for FINDEDGE repo
% - Move fcn_plotRoad_breakArrayByNans out of this library, into Debug
%    % * Deprecated fcn_plotRoad_breakArrayByNans
% - updated DebugTools_v2025_11_04c 
% - updated PathClass_v2025_08_03
% - updated script_test_all_functions with latest version 
%    % * from DebugTools
% - updated fcn_plotRoad_zoomToRegion with minor edits
% - removed incorrect _PLOTCV2X_ global variable in:
%    % * fcn_plotRoad_calcLaneBoundaries
%    % * fcn_plotRoad_calcLaneBoundingBox
% - removed incorrect _PlotTestTrack_ global variable in: 
%    % * fcn_plotRoad_calcRectangleXYZ
% 
% 2025_11_05 - Aneesh Batchu
% - Functions can handle NaN values in the inputs
% - Ran the script_test_all_fucntions.m 
% 
% 2025_11_06 - Aneesh Batchu
% - Modified debug options in functions to handle NaNs in the inputs
% - Added test cases with NaNs in the input data 
% - Re-checked the verification list
% 
% 2025_11_06 - Aneesh Batchu
% - Re-checked the verification list for new release
% - Added updated script_test_all_functions
% (new release) 
%
% 2025_11_13 by Sean Brennan, sbrennan@psu.edu
% - set up auto-loading of dependencies using new DebugTools features
% - updated script_test_all_functions
% - updated header flags for clearing path, to do fast checking without
%   % skipping
% - updated checklist
% - fixed minor bug in circle plotting in LLA
% - encountered a weird bug where gps library has everything transposed
%   % * hard-coded fixes but seems something is wrong with the GPS
%   %   % conversions
% (new release) 
%
% 2026_02_02 by Sean Brennan, sbrennan@psu.edu
% - Updated revision history to standard form (release ready) in all files
% - Deleted script_test_all_functions and replace with function call in
%   % this main script
% 
% 2026_02_03 by Sean Brennan, sbrennan@psu.edu
% - In fcn_plotRoad_plotLLCircle
%   % * Fixed bug where rows/cols of LLA data are swapped
% 
% 2026_02_22 by Sean Brennan, sbrennan@psu.edu
% - In fcn_plotRoad_plotLLCircle
%   % * Fixed bug where rows/cols of LLA data are swapped
%
% 2026_02_22 by Sean Brennan, sbrennan@psu.edu, sbrennan@psu.edu
% - In script_test_fcn_plotRoad_plotTraces
%   % * Added output argument testing
%   % * Fixed incorrect input call sizes (STH)
%   % * Fixed assertions to agree even with NaN values
%
% (new release) 
%
% 2026_02_23 by Sean Brennan, sbrennan@psu.edu
% - In fcn_plotRoad_plotTraces
%   % * Fixed bug where NaN separated values are not passed out correctly
% - In script_test_fcn_plotRoad_plotTraces
%   % * Added test cases for NaN separated values
%
% (new release) 
%
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_Laps
%   % * Did a code review in prep for new release 
%   % * Removed dependencies that are not being used including:
%   %   % - FeatureExtraction_Association_LineFitting
%   %   % - PathPlanning_GeomTools_FindCircleRadius
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_plotRoad
%   % * Moved to IVSG template v1.1: settings this repo changes are in
%   %   % the "EDIT HERE" sections near the top; the install code is the
%   %   % verbatim "IVSG BOOTSTRAP" block at the end of this file, which
%   %   % adds an offline fallback, the MATLAB release check (2025b), and
%   %   % a list of dependencies before installing
%   % * Dependencies: removed PathClass and BreakDataIntoLaps, which no
%   %   % PlotRoad function, test, or demo calls (GPSClass stays). This
%   %   % also ends the circular install between Laps and PlotRoad
%   % * Removed clc, and the switched-off find-and-replace block (use
%   %   % fcn_DebugTools_replaceStringInDirectory directly)
% - Removed Functions/DEPRECATED (5 functions and their tests; they stay
%   % in git history)
% - Documents: kept only the newest release checklist
% - README: corrected installation steps and dependencies; removed the
%   % STL example and the deprecated breakArrayByNans entry; added
%   % release notes
% - .gitignore: added Office lock files
% - Bootstrap v1.2 (from the template): ProjectFolders is the only list
%   % of folders put on the path; no change for this repo
%
% 2026_12_10 by S. Brennan, drafted with Claude
% - In script_demo_plotRoad, script_test_fcn_plotRoad_animatePlot and
%   % script_test_fcn_plotRoad_animateHandlesOnOff
%   % * Animated GIFs are saved into Images/, not into the current folder
%   %   % (one had landed in the repo root, so the README image was missing)
%   % * The demo's animateHandlesDataSlide GIF is off by default, like the
%   %   % others; when on, every demo run rewrote the committed GIF
% - fcn_plotRoad_animateHandlesDataSlide.gif moved from the root to Images/
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_plotRoad
%   % * A demo menu at the end (W017), copied from the Templates repo
%   %   % (template v1.4, "The demo menu"); its demos are scripts in the new
%   %   % folder DemoScripts, which is added to ProjectFolders
%   % * First menu demo: script_demo_plotRoad_pointsXY (plotXY, plotXYI,
%   %   % reduceColorMap on the Test Track centerline). The example
%   %   % sections above move into menu demos as those are built
%   % * Six more menu demos (W017): points3D, maps, traces, lanes,
%   %   % animation, and testTrackDrive (a workflow demo). Each has its own
%   %   % step-by-step page, Documents/Documentation_PlotRoad_Demo<name>.md
%   % * The 25 example sections are removed (Q014 A): every function they
%   %   % showed is in a menu demo, and its test script shows every way to
%   %   % call it. The deprecated breakArrayByNans section went with them
%   % * Menu demo 3 tours the 8 named regions and shows them side by
%   %   % side (Q024 A); its menu line and time updated


% TO-DO:
% 
% 2025_11_04 by Sean Brennan, sbrennan@psu.edu
% - add vehicle template plotting
% - add ability to plot contour plots over geoplots
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - Deferred to after the first formatting pass of the core libraries
%   % (master list: Claude kit, docs/someday.md):
%   % * SD010: rename the short name plotRoad to PlotRoad (naming rule
%   %   % C1): functions, tests, this script, and every caller in other
%   %   % repos
%   % * SD011: convert the 20 functions to Name=Value optional inputs,
%   %   % with their tests and callers


%% Prep the workspace
close all


%% Make sure we are running out of root directory
st = dbstack; 
thisFile = which(st(1).file);
[filepath,~,~] = fileparts(thisFile);
cd(filepath);

%% Settings for this repo (EDIT HERE)
% Everything a repo changes is in this section. The bootstrap block at the
% end of this file reads these settings; it must not be edited.

% Short name of this repo, as used in function names (fcn_plotRoad_...)
% and in its environment flags (MATLABFLAG_PLOTROAD_...)
repoSettings.RepoShortName = 'plotRoad';

% The MATLAB release this code is tested on. Users on another release are
% warned at install.
repoSettings.ExpectedRelease = '2025b';

% Folders of this repo to add to the MATLAB path
repoSettings.ProjectFolders = {'Functions','Data','DemoScripts'};

% Class repos only: set to true to create the Submissions and StudentWork
% folders. Folders go on the path only if listed in ProjectFolders above
% (for example 'Assignments' or 'Submissions')
repoSettings.FlagClassRepo = false;

% Dependencies: the GitHub repos this repo needs. DebugTools is always
% installed first, even if not listed. Each dependency takes five lines.
repoSettings.DependencyURLs = {};
repoSettings.DependencySubfolders = {};
repoSettings.DependencyInstallRootNames = {};
repoSettings.DependencySubdependencyRootNames = {};

ithRepo = length(repoSettings.DependencyURLs) + 1;
repoSettings.DependencyURLs{ithRepo} = 'https://github.com/ivsg-psu/FieldDataCollection_GPSRelatedCodes_GPSClass';
repoSettings.DependencySubfolders{ithRepo} = {'Functions'};
repoSettings.DependencyInstallRootNames{ithRepo} = 'GPSClass';
repoSettings.DependencySubdependencyRootNames{ithRepo} = {}; % Not yet mapped (someday list, SD001)


%% Settings for this library (EDIT HERE)
% PlotRoad's own settings, read by its plotting functions. Other repos
% that install PlotRoad may override them in their own demo scripts.

% The "center" of the ENU coordinate system for all plotting functions
% (here, the Test Track base station)
setenv('MATLABFLAG_PLOTROAD_REFERENCE_LATITUDE','40.86368573');
setenv('MATLABFLAG_PLOTROAD_REFERENCE_LONGITUDE','-77.83592832');
setenv('MATLABFLAG_PLOTROAD_REFERENCE_ALTITUDE','344.189');

% Shifts in latitude and longitude that align MATLAB's geoplot images with
% true positions (the images are very slightly off at the Test Track)
setenv('MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LAT','-0.0000008');
setenv('MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_LON','0.0000054');


%% START OF STANDARD INSTALLER CODE %%%%%%%%%
% Only the two flag names below carry the repo's short name.

%%% Clear paths and folders, if needed
if 1==1
	clear flag_plotRoad_Folders_Initialized
end

if 1==0
    % Clean up data files
    traces_mat_filename = fullfile(cd,'Data','AllTracesData.mat'); %%%% not loading centerline data
    if exist(traces_mat_filename,'file')
        delete(traces_mat_filename);
    end
    marker_clusters_mat_filename = fullfile(cd,'Data','AllMarkerClusterData.mat'); %%%% not loading centerline data
    if exist(marker_clusters_mat_filename,'file')
        delete(marker_clusters_mat_filename);
    end
end

if 1==0
	fcn_INTERNAL_clearUtilitiesFromPathAndFolders;
end

if 1==0
	% Resets all paths to factory default
	restoredefaultpath;
end


% Do we need to set up the work space?
if ~exist('flag_plotRoad_Folders_Initialized','var') || 0==flag_plotRoad_Folders_Initialized
	fcn_INTERNAL_setupWorkspace(repoSettings);
	flag_plotRoad_Folders_Initialized = 1;
else
	fprintf(1,'Skipping installs as it appears this was completed previously in this session.\n');
end

%%%% END OF STANDARD INSTALLER CODE %%%%%%%%%


%% Check if repo is ready for release
% Slow: runs every test script in the repo. Use before a release only.
if 1==0
	figNum = 999999;
	repoShortName = ['_' repoSettings.RepoShortName '_'];
	fcn_DebugTools_testRepoForRelease(repoShortName, (figNum));
end

%% Start of Demo Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%
%   _____ _             _            __   _____                          _____          _
%  / ____| |           | |          / _| |  __ \                        / ____|        | |
% | (___ | |_ __ _ _ __| |_    ___ | |_  | |  | | ___ _ __ ___   ___   | |     ___   __| | ___
%  \___ \| __/ _` | '__| __|  / _ \|  _| | |  | |/ _ \ '_ ` _ \ / _ \  | |    / _ \ / _` |/ _ \
%  ____) | || (_| | |  | |_  | (_) | |   | |__| |  __/ | | | | | (_) | | |___| (_) | (_| |  __/
% |_____/ \__\__,_|_|   \__|  \___/|_|   |_____/ \___|_| |_| |_|\___/   \_____\___/ \__,_|\___|
%
%
% See: http://patorjk.com/software/taag/#p=display&f=Big&t=Start%20of%20Demo%20Code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

disp('Welcome to the plotRoad library!')

%% The examples
% The examples of each function that were here (25 sections, one per
% function) moved into the demos in the DemoScripts folder, which the
% menu below runs (W017). Each function's own test script,
% Functions/script_test_fcn_plotRoad_<name>.m, still shows every way to
% call it.


%% The demo menu
% A menu, in the Command Window, of the demos in the DemoScripts folder:
% type an option's number and press Enter. Each option says about how long
% it takes. Each demo is one script that shows its work in one figure,
% titled with the option's number, told in assertion-evidence style: each
% step's title is one claim, and the figure shows the evidence for it
% (one explanation per demo, step by step with pictures:
% Documents/Documentation_PlotRoad_Demo<name>.md). The menu runs it in the
% base workspace, so its results are there afterward, then prints the one
% line that runs it outside the menu, so it can be copied. q leaves the
% menu; s clears the "shown" marks. The menu remembers which demos were
% shown in Data/answersSoFar_plotRoad_demo.mat (git-ignored). It needs a
% person at the keyboard, so it is skipped when MATLAB was started with
% -batch, unless a test gives it scripted answers (see below).
% (Copied from the Templates repo, template v1.4, "The demo menu"; only
% demoList and AssignmentString differ.)

% EDIT HERE: false skips the menu (for example, to only install)
flagShowDemoMenu = true;

% EDIT HERE: the demos, one row each: the script's name (in DemoScripts),
% its title, and about how long it takes. This is the only list of demos.
demoList = {
    'script_demo_plotRoad_pointsXY',        'Plotting XY points: format, intensity color, fewer colors', 'about 15 s';
    'script_demo_plotRoad_points3D',        'Plotting points in 3D: height, stretching, color', 'about 15 s';
    'script_demo_plotRoad_maps',            'Plotting on a map: lines, intensity color, rings, the named regions', 'about 30 s';
    'script_demo_plotRoad_traces',          'Plotting traces: starts and ends marked, LLA converted', 'about 15 s';
    'script_demo_plotRoad_lanes',           'Lanes from a path: lane edges and the lane polygon', 'about 15 s';
    'script_demo_plotRoad_animation',       'Animating road data: trail, car outline, comet, rings', 'about 40 s';
    'script_demo_plotRoad_testTrackDrive',  'A Test Track drive: map, radio rings, distance color, replay', 'about 30 s';
    };

if flagShowDemoMenu
    % One menu entry per demo, then "s" and "q"
    demoMenu = struct('MenuChar', cell(1,size(demoList,1)));
    for ith_demo = 1:size(demoList,1)
        demoMenu(ith_demo).MenuChar = sprintf('%.0f', ith_demo);
        demoMenu(ith_demo).Text = sprintf('%s (%s)', demoList{ith_demo,2}, demoList{ith_demo,3});
        % Tells the demo its option number (for its figure's title), runs
        % it in the base workspace, marks it shown, then prints the one
        % line that runs it outside the menu and keeps it on screen until a
        % key is pressed. The menu passes this text through sprintf, so it
        % holds no % or \
        demoMenu(ith_demo).FunctionSubmission = sprintf(['assignin(''base'',''demoMenuChoice'',''%s''); ' ...
            'evalin(''base'',''%s''); answers{%.0f} = ''shown''; ' ...
            'disp('' ''); disp(''The previous demonstration can be run outside the menu via the following command:''); ' ...
            'disp(''    %s''); disp('' ''); disp(''Press any key to return to the menu.''); pause;'], ...
            demoMenu(ith_demo).MenuChar, demoList{ith_demo,1}, ith_demo, demoList{ith_demo,1});
    end
    demoMenu(end+1).MenuChar = 's';
    demoMenu(end).Text = 'Start over: clear the "shown" marks';
    demoMenu(end).FunctionSubmission = 'answers = cell(size(answers));';
    demoMenu(end+1).MenuChar = 'q';
    demoMenu(end).Text = 'Quit the menu';
    demoMenu(end).FunctionSubmission = 'flag_exitMain = 1;';
    [demoMenu.AnswerDefault] = deal(' ');
    [demoMenu.FunctionMore] = deal('');
    [demoMenu.isAllowableMenuOption] = deal(true);
    [demoMenu.AssignmentString] = deal('plotRoad_demo');
    % No line submits anything, so "s" (start over) never asks "Do you
    % really want to submit this?"; Enter, once every demo has been shown,
    % picks "q" (these two fields need DebugTools 2026_12_07b or later;
    % the bootstrap installs the newest release)
    [demoMenu.IsSubmit] = deal(false);
    [demoMenu.IsDefaultWhenDone] = deal(false);
    demoMenu(end).IsDefaultWhenDone = true;

    % Under matlab -batch no one can type, so the menu is skipped, unless a
    % test has listed the answers in MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES
    % (for example '1|q': run demo 1, then quit)
    if batchStartupOptionUsed && isempty(getenv('MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES'))
        fprintf(1,'The demo menu is skipped: MATLAB was started with -batch, so no one can answer it.\n');
    else
        fcn_DebugTools_menuManageSelections(demoMenu);
    end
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
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%§

%% IVSG BOOTSTRAP v1.2 (2026-11-29) BEGIN %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Copy this block verbatim from Errata_MATLAB_Templates. Do not edit it:
% everything a repo changes is in "Settings for this repo (EDIT HERE)" at
% the top of this file. A newer version of this block is copied over the
% whole block, from BEGIN to END.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%% function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
% Clear out the variables
clear global flag* FLAG*
clear flag*
clear path

% Clear out any path directories under Utilities
path_dirs = regexp(path,'[;]','split');
utilities_dir = fullfile(pwd,filesep,'Utilities');
for ith_dir = 1:length(path_dirs)
    utility_flag = strfind(path_dirs{ith_dir},utilities_dir);
    if ~isempty(utility_flag)
        rmpath(path_dirs{ith_dir});
    end
end

% Delete the Utilities folder, to be extra clean!
if  exist(utilities_dir,'dir')
    [status,message,message_ID] = rmdir(utilities_dir,'s');
    if 0==status
        error('Unable remove directory: %s \nReason message: %s \nand message_ID: %s\n',utilities_dir, message,message_ID);
    end
end

end % Ends fcn_INTERNAL_clearUtilitiesFromPathAndFolders

%% function fcn_INTERNAL_checkForPriorDebugInstall
function [flag_previousInstallFound, func_handle_addSubdirectoriesToPath, func_handle_autoInstallRepos, func_handle_isThisComputerOnline] = fcn_INTERNAL_checkForPriorDebugInstall

% Initialize default outputs
flag_previousInstallFound = false;
func_handle_addSubdirectoriesToPath = [];
func_handle_autoInstallRepos  = [];
func_handle_isThisComputerOnline  = [];

% Navigate to the Utilities directory
utilitiesFolderSearch = fullfile(pwd,'Utilities');
if exist(utilitiesFolderSearch,'dir')
	dirCommand = fullfile(utilitiesFolderSearch,'DebugTools*.');
	debugsInstalled = dir(dirCommand);

	% Were any DebugTools installs found?
	if ~isempty(debugsInstalled)
		flag_previousInstallFound = true; % Mark flag that it was found
		mostRecentDebugInstall = fullfile(debugsInstalled(end).folder,debugsInstalled(end).name,'Functions');

		currentFolder = pwd; % Save the current folder

		cd(mostRecentDebugInstall); % Move into the utilities folder

		% Create a function handles
		func_handle_addSubdirectoriesToPath = @fcn_DebugTools_addSubdirectoriesToPath;
		func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos;
		func_handle_isThisComputerOnline = @fcn_DebugTools_isThisComputerOnline;

		% Return to the root directory
		cd(currentFolder);
	end
end
end % Ends fcn_INTERNAL_checkForPriorDebugInstall


%% function fcn_INTERNAL_checkForAutoinstall
function [flag_previousInstallFound, func_handle_autoInstallRepos] = fcn_INTERNAL_checkForAutoinstall

flag_previousInstallFound = false;

% Navigate to the Utilities directory
autoinstallFolderSearch = fullfile(pwd,'Installer');
if exist(autoinstallFolderSearch,'dir')
	flag_previousInstallFound = true;% Set flag to indicate it was found
	currentFolder = pwd; % Save the current folder
	cd(autoinstallFolderSearch); % Move into the Installer folder
	func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos; % Create function handle
	cd(currentFolder); % Return to the root directory
end
end % fcn_INTERNAL_checkForAutoinstall

%% fcn_INTERNAL_setupWorkspace
function fcn_INTERNAL_setupWorkspace(repoSettings)

%% Install dependencies
% The repos to install are listed in repoSettings (see "Settings for this
% repo (EDIT HERE)" at the top of the demo script). Note that DebugTools
% is always installed automatically, first, even if not listed.
dependencyURLs = repoSettings.DependencyURLs;
dependencySubfolders = repoSettings.DependencySubfolders;
dependencyInstallRootName = repoSettings.DependencyInstallRootNames;
dependencySubdependencyRootNames = repoSettings.DependencySubdependencyRootNames;

% Collect all the dependencies together in one list, and print them
directDependencies = {};
indirectDependencies = {};
for jth_repo = 1:length(dependencyURLs)
	directDependencies = unique([directDependencies; dependencyInstallRootName{jth_repo}], 'stable');
	indirectDependencies = unique([indirectDependencies; dependencySubdependencyRootNames{jth_repo}(:)], 'stable');
end
indirectDependencies = unique([indirectDependencies; directDependencies]);

fprintf(1,'This %s repo has the following direct dependencies:\n',repoSettings.RepoShortName);
if isempty(directDependencies)
	fprintf(1,'\t(none besides DebugTools)\n');
else
	fprintf(1,'\t%s\n', directDependencies{:});
end
fprintf(1,'This %s repo has the following indirect dependencies:\n',repoSettings.RepoShortName);
if isempty(indirectDependencies)
	fprintf(1,'\t(none besides DebugTools)\n');
else
	fprintf(1,'\t%s\n', indirectDependencies{:});
end

% Check if prior installs exist
[flag_previousDebugFound, func_handle_addSubdirectoriesToPath, func_handle_autoInstallReposDebug, func_handle_isThisComputerOnline] = fcn_INTERNAL_checkForPriorDebugInstall;
[flag_previousAutoinstallFound, func_handle_autoInstallReposAutoinstall] = fcn_INTERNAL_checkForAutoinstall;

if ~flag_previousDebugFound && ~flag_previousAutoinstallFound
	error('Installers are missing. Irrecoverable error!');
else
	% Decide which autoInstaller to use, defaulting to the most recent
	% one
	if flag_previousDebugFound
		func_handle_autoInstallRepos = func_handle_autoInstallReposDebug;
	else
		func_handle_autoInstallRepos = func_handle_autoInstallReposAutoinstall;
	end
end

% Check if online?
if flag_previousDebugFound
	flag_isOnline = func_handle_isThisComputerOnline();
else
	flag_isOnline = true; % Default to assuming online
end

% If computer is offline, install folders manually
if ~flag_isOnline
	fprintf(1,'This computer appears to be offline. The code will be run with libraries that are already installed. However, any updates to these libraries including bug fixes may be missed. Use code with caution.\n');
	fprintf(1,'Press any key to continue.\n');
	% pause;

	if ~flag_previousDebugFound
		error('Computer appears offline and no prior installs found of debug folders. A prior install of this folder is needed to proceed. Quitting.');
	end
	pathToSearch = fullfile(pwd,'Utilities');
	subfolders = dir(pathToSearch);
	subfolders = subfolders([subfolders.isdir]);
	namedSubfolders = subfolders(~ismember({subfolders.name},{'.','..'}));
	existingFolderNameList = {namedSubfolders.name}';

	dependencyInstallRootName = [{'DebugTools'},dependencyInstallRootName(:)']';
	dependencySubfolders      = [{{'Functions','Data'}},dependencySubfolders(:)']';
	% Add each locally available dependency to the MATLAB path
	for ith_repo = 1:length(dependencyInstallRootName)
		thisRootName = dependencyInstallRootName{ith_repo};

		if ~any(contains(existingFolderNameList,thisRootName))
			error('A required dependency, named %s, was not found among the packages already installed in the Utilities folder. A prior install of this folder is needed to proceed. Quitting.',thisRootName);
		else
			folderIndexToAdd = find(contains(existingFolderNameList,thisRootName),1);
		end

		fprintf(1,'\tAdding already installed library to the path: %s\n',namedSubfolders(folderIndexToAdd).name);
		thisFolderRoot = fullfile(namedSubfolders(folderIndexToAdd).folder,namedSubfolders(folderIndexToAdd).name);
		func_handle_addSubdirectoriesToPath(thisFolderRoot,dependencySubfolders{ith_repo});
	end

else
	% Clear prior global variable flags
	clear global FLAG_*

	% Call the function to do the install
	func_handle_autoInstallRepos(dependencyURLs, dependencySubfolders, (0), (-1));
end

%% Class repos only: create the Submissions and StudentWork folders
% Done before the path is set, so that Submissions exists when it is added
if repoSettings.FlagClassRepo
	if ~exist(fullfile(pwd,'Submissions'),'dir')
		mkdir('Submissions');
	end
	if ~exist(fullfile(pwd,'StudentWork'),'dir')
		mkdir('StudentWork');
	end
end

% Add this repo's folders to the path. ProjectFolders is the only list of
% folders put on the path, including class folders such as Assignments
this_project_folders = repoSettings.ProjectFolders;
fprintf(1,'\tAdding this project folders to the path: \n');
for ith_folder = 1:length(this_project_folders)
	thisFolder = this_project_folders{ith_folder};
	fprintf(1,'\t\tAdding subfolder: %s\n',thisFolder);
end
fcn_DebugTools_addSubdirectoriesToPath(pwd,this_project_folders)


%% Set environment flags for input checking in this library
% These are values to set if we want to check inputs or do debugging
upperName = upper(repoSettings.RepoShortName);
setenv(sprintf('MATLABFLAG_%s_FLAG_CHECK_INPUTS',upperName),'1');
setenv(sprintf('MATLABFLAG_%s_FLAG_DO_DEBUG',upperName),'0');


%% Set up warnings
thisVersion = version('-release');
thisVersionYear = str2double(thisVersion(1:4));
expectedRelease = repoSettings.ExpectedRelease;
expectedYear = str2double(expectedRelease(1:4));

% Confirm that this is the expected release
if ~strcmpi(thisVersion,expectedRelease)

	% Save current backtrace state, turn it off, issue the warning, then restore
	saved = warning("query","backtrace");
	warning("off","backtrace");
	if thisVersionYear<expectedYear
		warning('Expected MATLAB release %s, but found older release %s instead.',expectedRelease,thisVersion);
		fcn_DebugTools_cprintf('*red','Many errors may be introduced by using an older MATLAB version.\n Users of out-of-date versions are far more likely to face additional challenges in running this code.\n');
	else
		warning('Expected MATLAB release %s, but found release %s instead.',expectedRelease,thisVersion);
		fcn_DebugTools_cprintf('*red','Other versions have not been tested yet but should work.\nPlease report any code discrepancies so that the code can remain up-to-date!\n');
	end
	warning(saved);
	fprintf(1,'Press any key to continue.\n');
	pause;
end

thisPath = pwd;

% Confirm that path contains no spaces
if contains(thisPath,' ')
	warning('A space character was found in the working path: %s. Spaces in file names and paths can cause evaluation errors in some of the functions within this code set.',thisPath);
	fcn_DebugTools_cprintf('*red','Please consider installing the code into a folder that has no spaces.');
	fprintf(1,'Press any key to continue.\n');
	pause;
end

% Confirm that path contains no minus signs
if contains(thisPath,'-')
	warning('A minus character was found in the working path: %s. Minus signs in file names and paths will cause evaluation errors in some of the functions within this code set.',thisPath);
	fcn_DebugTools_cprintf('*red','Please re-install the code into a folder that has no minus signs in the path name.');
	fprintf(1,'Press any key to continue.\n');
	pause;
end


end % Ends fcn_INTERNAL_setupWorkspace

%% IVSG BOOTSTRAP v1.2 (2026-11-29) END %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
