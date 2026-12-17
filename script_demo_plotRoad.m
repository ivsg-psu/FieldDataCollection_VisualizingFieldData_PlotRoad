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
% HOW TO USE THIS DEMO: run it. After the install, a menu opens in its own
% figure, listing the demonstrations in the DemoScripts folder; click one
% (or type its number) to run it. Each demo plays as panels in one figure,
% with buttons to play, pause, step back and forward, change panel and
% change speed, and each is explained panel by panel in
% Documents/Documentation_PlotRoad_DemoExplanation_<topic>.md.
%
% IVSG template: main demo v1.7 (2026-12-16)
% IVSG template release: v1.6 (2026-12-16)


% REVISION HISTORY:
% 
% Releases up to PlotRoad_v2026_02_23 are one line each; their full
% notes are in README.md, "Release notes", "Releases up to
% PlotRoad_v2026_02_23". The release in progress is written in full
% below (moved 2026_12_17, template v1.6).
%
% 2023_06_01 to 2025_11_06 - first write (LoadWZ starter), the name
%   % PlotRoad, animatePlot, zoomToRegion, NaN handling, verification
%   % list: releases up to PlotRoad_v2025_11_06
%
% 2025_11_13 - auto-loading of dependencies, LLA circle fix: release
%   % PlotRoad_v2025_11_13
%
% 2026_02_02 to 2026_02_22 - revision histories to standard form,
%   % plotLLCircle row/column fix, plotTraces output tests: release
%   % PlotRoad_v2026_02_22
%
% 2026_02_23 - plotTraces passes NaN-separated values out correctly:
%   % release PlotRoad_v2026_02_23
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
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_plotRoad
%   % * The demo menu is a figure, fcn_plotRoad_demoMenu, copied from the
%   %   % Templates repo (template v1.6), in place of DebugTools' Command
%   %   % Window menu; answers for a test come from
%   %   % MATLABFLAG_PLOTROAD_DEMO_MENU_RESPONSES (W023, D018)
%   % * Every menu demo plays as panels (fcn_plotRoad_demoPanels), with
%   %   % play, pause, step and panel buttons; menu times updated
%   % * Template v1.6 (W012, D021): the IVSG BOOTSTRAP v1.6 block
%   %   % (copied verbatim from the Templates repo, fingerprint checked);
%   %   % the dependency, GPSClass, is listed in dependencies.json at the
%   %   % repo root, no longer in "Settings for this repo"; header release
%   %   % line v1.6 and main demo v1.7; both debug flags spelled out in
%   %   % the RepoShortName comment; an empty "Settings for installed
%   %   % libraries" section; the switched-off data clean-up block
%   %   % removed; the release check installs DebugTools if missing; the
%   %   % released entries of this history moved to README.md, "Release
%   %   % notes", one line each left above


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
% and in its environment flags (MATLABFLAG_PLOTROAD_...). The bootstrap
% sets the two flags every function reads,
% MATLABFLAG_PLOTROAD_FLAG_CHECK_INPUTS and
% MATLABFLAG_PLOTROAD_FLAG_DO_DEBUG, from this name. (They are spelled
% out here because fcn_DebugTools_testRepoForRelease looks for them as
% text.)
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

% Dependencies: the GitHub repos this repo needs are listed in the file
% dependencies.json at the repo root, not here (see README.md,
% "Dependencies", for its format).


%% Settings for installed libraries (EDIT HERE)
% Uncomment a line only to override. The values shown are examples; the
% live defaults are set by the library named on each line.

% (none: GPSClass, the one library PlotRoad installs, has no settings)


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
% Only the two flag names below carry the repo's short name; replace
% "plotRoad" in both when copying this section.

%%% Clear paths and folders, if needed
if 1==1
	clear flag_plotRoad_Folders_Initialized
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
% Slow: runs every test script in the repo. Use before a release only. It
% needs DebugTools, which a repo with an empty dependency list does not
% install: it is installed here first, only for this check.
if 1==0
	if ~exist('fcn_DebugTools_testRepoForRelease','file')
		fcn_INTERNAL_installLibraries({}, {});
	end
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
% A menu, in its own figure, of the demos in the DemoScripts folder
% (fcn_plotRoad_demoMenu, in Functions): click a demo, or type its
% number. Each says about how long it takes. Each demo is one script that
% plays its work as panels in one figure, named with the demo's number,
% with buttons to play, pause, step and change panel (explained one per
% demo in Documents/Documentation_PlotRoad_DemoExplanation_<topic>.md).
% The menu runs it in the base workspace, so its results are there
% afterward, then prints the one line that runs it outside the menu, so it
% can be copied. Enter runs the next demo not yet shown; "Play all" runs
% every demo not yet shown; "Start over" clears the "shown" marks; "Close"
% (or q) closes the menu. The menu remembers which demos were shown in
% Data/answersSoFar_plotRoad_demo.mat (git-ignored). It needs a person,
% so it is skipped when MATLAB was started with -batch, unless a test
% gives it answers in advance (see below).
% (Copied from the Templates repo, template v1.6, "The demo menu"; only
% demoList and the flag and file names differ.)

% EDIT HERE: false skips the menu (for example, to only install)
flagShowDemoMenu = true;

% EDIT HERE: the demos, one row each: the script's name (in DemoScripts),
% its title, and about how long it takes. This is the only list of demos.
demoList = {
    'script_demo_plotRoad_pointsXY',        'Plotting XY points: format, intensity color, fewer colors', 'about 25 s';
    'script_demo_plotRoad_points3D',        'Plotting points in 3D: height, stretching, color', 'about 25 s';
    'script_demo_plotRoad_maps',            'Plotting on a map: lines, intensity color, rings, the named regions', 'about 40 s';
    'script_demo_plotRoad_traces',          'Plotting traces: starts and ends marked, LLA converted', 'about 25 s';
    'script_demo_plotRoad_lanes',           'Lanes from a path: lane edges and the lane polygon', 'about 20 s';
    'script_demo_plotRoad_animation',       'Animating road data: trail, car outline, comet, rings', 'about 40 s';
    'script_demo_plotRoad_testTrackDrive',  'A Test Track drive: map, radio rings, distance color, replay', 'about 40 s';
    };

if flagShowDemoMenu
    % Under matlab -batch no one can click, so the menu is skipped, unless
    % a test has given the answers in MATLABFLAG_PLOTROAD_DEMO_MENU_RESPONSES
    % (for example '3|q': run demo 3, then close; '' between two bars is
    % Enter). Answers given that way never read or write the memory file,
    % so a test leaves a person's marks as they were.
    menuResponses = getenv('MATLABFLAG_PLOTROAD_DEMO_MENU_RESPONSES');
    if batchStartupOptionUsed && isempty(menuResponses)
        fprintf(1,'The demo menu is skipped: MATLAB was started with -batch, so no one can answer it.\n');
    else
        if isempty(menuResponses)
            menuMemoryFile = fullfile(filepath, 'Data', 'answersSoFar_plotRoad_demo.mat');
        else
            menuMemoryFile = '';
        end
        fcn_plotRoad_demoMenu(demoList, MenuTitle=sprintf('%s demos', repoSettings.RepoShortName), ...
            MemoryFile=menuMemoryFile, Responses=menuResponses);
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

%% IVSG BOOTSTRAP v1.6 (2026-12-16) BEGIN %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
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

% Clear out any path directories under Utilities. pathsep is ';' on
% Windows and ':' on Mac and Linux
path_dirs = regexp(path,pathsep,'split');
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
function [flag_previousInstallFound, func_handle_autoInstallRepos] = fcn_INTERNAL_checkForPriorDebugInstall

% Initialize default outputs
flag_previousInstallFound = false;
func_handle_autoInstallRepos  = [];

% Look in the Utilities folder for installed DebugTools releases: folders
% only, named DebugTools_<date>, such as DebugTools_2026_12_05
utilitiesFolderSearch = fullfile(pwd,'Utilities');
if exist(utilitiesFolderSearch,'dir')
	listing = dir(fullfile(utilitiesFolderSearch,'DebugTools_*'));
	listing = listing([listing.isdir]);

	% Were any DebugTools installs found?
	if ~isempty(listing)
		% Pick the newest by the date in the folder name, not by
		% alphabetical order: an old DebugTools_v2023_01_18 sorts after
		% DebugTools_2026_12_05. A letter after the date (2026_12_04b)
		% counts as newer than the date alone.
		folderNames = {listing.name};
		sortKeys = cell(size(folderNames));
		for ith_name = 1:length(folderNames)
			dateParts = regexp(folderNames{ith_name}, '(\d{4})[_.](\d{2})[_.](\d{2})([a-z]?)', 'tokens', 'once');
			if isempty(dateParts)
				sortKeys{ith_name} = '';
			else
				sortKeys{ith_name} = cat(2, dateParts{:});
			end
		end
		[~, sortOrder] = sort(sortKeys);

		% Use the newest release that holds the installer. An old one (such
		% as a DebugTools_v2023_... folder left by the 2023 zip installer)
		% may not have it; if none has it, Installer/ is used instead.
		for ith_folder = flip(sortOrder)
			mostRecentDebugInstall = fullfile(utilitiesFolderSearch, folderNames{ith_folder}, 'Functions');
			if exist(fullfile(mostRecentDebugInstall,'fcn_DebugTools_autoInstallRepos.m'),'file')
				flag_previousInstallFound = true; % Mark flag that it was found

				currentFolder = pwd; % Save the current folder

				cd(mostRecentDebugInstall); % Move into the utilities folder

				% Create the function handle
				func_handle_autoInstallRepos = @fcn_DebugTools_autoInstallRepos;

				% Return to the root directory
				cd(currentFolder);
				break;
			end
		end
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

%% Check the repo's folder first
% Before the install, so that a folder the installer cannot work in gets a
% clear message, not an error from inside the installer
fcn_INTERNAL_checkWorkingPath(pwd);

%% Install dependencies
% The repos this repo needs are listed in dependencies.json at its root.
% Only direct dependencies are listed there: each library lists its own,
% and the installer installs those too. DebugTools is never listed: when
% the list is not empty, the installer installs DebugTools first, then the
% list. When the list is empty ([]), nothing is installed at all, and the
% repo runs on its own folders and MATLAB (bootstrap v1.6).
[dependencyURLs, dependencySubfolders, dependencyNames] = fcn_INTERNAL_readDependencyList(fullfile(pwd,'dependencies.json'));
if isempty(dependencyNames)
	fprintf(1,'This %s repo needs no libraries (dependencies.json is empty): nothing to install.\n', repoSettings.RepoShortName);
else
	fprintf(1,'This %s repo needs (dependencies.json): %s\n', repoSettings.RepoShortName, ...
		strjoin([{'DebugTools'}, dependencyNames], ', '));
	fcn_INTERNAL_installLibraries(dependencyURLs, dependencySubfolders);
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
if exist('fcn_DebugTools_addSubdirectoriesToPath','file')
	fcn_DebugTools_addSubdirectoriesToPath(pwd,this_project_folders)
else
	% No DebugTools (an empty dependency list): MATLAB's own addpath, each
	% folder with its subfolders
	for ith_folder = 1:length(this_project_folders)
		thisFolder = fullfile(pwd, this_project_folders{ith_folder});
		if exist(thisFolder,'dir')
			addpath(genpath(thisFolder));
		end
	end
end

% Take off the path any folders that could hide this repo's functions
% (other repos' library copies, older releases, same-named functions).
% This session only: restarting MATLAB gives back the usual path. The
% check keeps this working with a DebugTools older than the function.
% Report="oneLine" has DebugTools say in one line what it took off. An
% offline computer may still have a DebugTools older than 2026_12_12,
% which stops with an error on Report before doing anything: then the call
% is made without it. Any other error simply happens again in that call.
% With no DebugTools (an empty dependency list) this step is skipped.
if exist('fcn_DebugTools_cleanPath','file')
	try
		fcn_DebugTools_cleanPath(RepoRoot=pwd, Report="oneLine");
	catch
		fcn_DebugTools_cleanPath(RepoRoot=pwd);
	end
end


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
		fcn_INTERNAL_printRed('Many errors may be introduced by using an older MATLAB version.\n Users of out-of-date versions are far more likely to face additional challenges in running this code.\n');
	else
		warning('Expected MATLAB release %s, but found release %s instead.',expectedRelease,thisVersion);
		fcn_INTERNAL_printRed('Other versions have not been tested yet but should work.\nPlease report any code discrepancies so that the code can remain up-to-date!\n');
	end
	warning(saved);
	fcn_INTERNAL_waitForKey;
end

end % Ends fcn_INTERNAL_setupWorkspace

%% fcn_INTERNAL_installLibraries
function fcn_INTERNAL_installLibraries(dependencyURLs, dependencySubfolders)
% Installs DebugTools, then the listed libraries, with the newest installer
% to hand: the one in the newest Utilities/DebugTools_* release that has
% it, else the copy in Installer/. With empty lists it installs DebugTools
% alone (the release check uses this, as it needs DebugTools).
[flag_previousDebugFound, func_handle_autoInstallReposDebug] = fcn_INTERNAL_checkForPriorDebugInstall;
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

% Clear prior global variable flags
clear global FLAG_*

% Call the function to do the install. Offline (or near GitHub's hourly
% limit), the installer itself uses the newest installed release of each
% library, and stops with one error listing any that are missing.
func_handle_autoInstallRepos(dependencyURLs, dependencySubfolders, (0), (-1));
end % Ends fcn_INTERNAL_installLibraries

%% fcn_INTERNAL_printRed
function fcn_INTERNAL_printRed(messageText)
% Prints a warning's explanation in red with DebugTools' cprintf when it
% is installed; else in plain text (an empty dependency list installs no
% DebugTools)
if exist('fcn_DebugTools_cprintf','file')
	fcn_DebugTools_cprintf('*red', messageText);
else
	fprintf(1, messageText);
end
end % Ends fcn_INTERNAL_printRed

%% fcn_INTERNAL_checkWorkingPath
function fcn_INTERNAL_checkWorkingPath(thisPath)
% Checks the folder the repo is in, before anything is installed, so the
% warning comes first even if something later fails. Uses only MATLAB's
% own functions, because DebugTools may not be installed yet.
% - A minus sign in the path (a plain "git clone" of a repo named
%   ivsg-psu-... gives one in the repo's own folder name) or a space may
%   cause errors in some functions: a warning, then a wait for a key.
%   (Installers older than DebugTools_2026_12_14 stop with "Invalid use of
%   operator." in a folder whose name has a minus sign.)
saved = warning("query","backtrace");
warning("off","backtrace");
if contains(thisPath,'-')
	warning(['A minus sign was found in the path: %s\n' ...
		'Minus signs in folder names can cause errors in some functions, and ' ...
		'installers older than DebugTools_2026_12_14 stop on them. Please ' ...
		'consider renaming the folder (for example, replace each - with _).'], thisPath);
	fcn_INTERNAL_waitForKey;
end
if contains(thisPath,' ')
	warning(['A space was found in the path: %s\n' ...
		'Spaces in folder names can cause errors in some functions. Please ' ...
		'consider moving the repo into a folder that has no spaces in its path.'], thisPath);
	fcn_INTERNAL_waitForKey;
end
warning(saved);
end % Ends fcn_INTERNAL_checkWorkingPath

%% fcn_INTERNAL_waitForKey
function fcn_INTERNAL_waitForKey
% Waits for a key after a warning, so it can be read. Started with -batch,
% MATLAB has no one to press a key (and pause with no arguments stops with
% an error there), so it goes on at once.
if batchStartupOptionUsed
	return;
end
fprintf(1,'Press any key to continue.\n');
pause;
end % Ends fcn_INTERNAL_waitForKey

%% fcn_INTERNAL_readDependencyList
function [dependencyURLs, dependencySubfolders, dependencyNames] = fcn_INTERNAL_readDependencyList(listFile)
% Reads dependencies.json, the list of the repos this repo needs. Uses
% only MATLAB's own jsondecode, because DebugTools may not be installed
% yet. The file holds a list, [] when there are none, such as:
%   [ {"Name": "PathClass",
%      "URL": "https://github.com/ivsg-psu/PathPlanning_PathTools_PathClassLibrary",
%      "Subfolders": ["Functions", "Data"]} ]
% A missing file counts as an empty list.
dependencyURLs = {};
dependencySubfolders = {};
dependencyNames = {};
if ~exist(listFile,'file')
	return;
end

dependencyList = jsondecode(fileread(listFile));

% jsondecode gives a struct array when every entry has the same fields,
% and a cell array of structs when they differ: make both a cell array
if isstruct(dependencyList)
	dependencyList = num2cell(dependencyList);
elseif ~iscell(dependencyList) && ~isempty(dependencyList)
	error('%s must hold a list of entries, [] when there are none.', listFile);
end

for ith_repo = 1:length(dependencyList)
	thisEntry = dependencyList{ith_repo};
	if ~isstruct(thisEntry) || ~all(isfield(thisEntry,{'Name','URL','Subfolders'}))
		error('Entry %d of %s needs the fields Name, URL and Subfolders.', ith_repo, listFile);
	end
	dependencyNames{ith_repo} = thisEntry.Name; %#ok<AGROW>
	dependencyURLs{ith_repo} = thisEntry.URL; %#ok<AGROW>
	% One subfolder decodes as text, several as a cell array: make both a
	% row cell array
	dependencySubfolders{ith_repo} = reshape(cellstr(thisEntry.Subfolders),1,[]); %#ok<AGROW>
end
end % Ends fcn_INTERNAL_readDependencyList

%% IVSG BOOTSTRAP v1.6 (2026-12-16) END %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
