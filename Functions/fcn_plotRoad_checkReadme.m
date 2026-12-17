function [problems, checkCounts] = fcn_plotRoad_checkReadme(repoFolder, options)
% fcn_plotRoad_checkReadme
% Checks a repo's README.md against its code, so the two cannot drift
% apart without a test noticing:
%   1. every function in the Functions folder has a README section (a
%      "####" heading with its name);
%   2. each function's FORMAT call, as written in its header after
%      "% FORMAT:", appears in the README (spaces are ignored);
%   3. every image the README shows (src="./Images/...") exists in the
%      Images folder.
% It returns the problems found as text, one per line, and changes
% nothing.
%
% FORMAT:
%
%       [problems, checkCounts] = fcn_plotRoad_checkReadme(repoFolder, ...
%           (FunctionPrefix=functionPrefix), (FigNum=figNum))
%
%      Optional inputs are given as Name=Value pairs after the required
%      input, in any order. Any option not given takes its default.
%
% INPUTS:
%
%      repoFolder: the folder of the repo, holding README.md, Functions
%      and Images (text)
%
%     (OPTIONAL INPUTS, given as Name=Value pairs)
%
%      FunctionPrefix: the start of the names of the functions to check,
%      in the Functions folder. Default is 'fcn_plotRoad_'.
%
%      FigNum: a figure number to plot a summary of the check: how many
%      functions and images were checked, and how many problems were found.
%      If set to -1, skips any input checking or debugging, no figures will
%      be generated, and sets up code to maximize speed.
%
% OUTPUTS:
%
%      problems: a cell array, one row per problem, each a line of text
%      starting with what is wrong: "NO SECTION: <function>", "NO FORMAT IN
%      HEADER: <function>", "FORMAT DIFFERS: <function> (header: <call>)"
%      or "MISSING IMAGE: <file>". Empty (0 x 1) when there is none.
%
%      checkCounts: a structure with the fields NumFunctions (functions
%      checked) and NumImages (images the README shows).
%
% DEPENDENCIES:
%
%      (none outside base MATLAB)
%
% EXAMPLES:
%
%       See the script:
%       script_test_fcn_plotRoad_checkReadme for a full test suite; it
%       also checks this repo's own README.
%
% This function was written on 2026_12_17 by S. Brennan
% Questions or comments? sbrennan@psu.edu
%
% IVSG template: function v1.2 (2026-12-16)

% REVISION HISTORY:
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - wrote the code, from Claude's scratch check of 2026_12_11 (W010),
%   % so the README check runs with the repo's tests and its release test
%   % (W020; Sean, 2026-12-17: "Put the README check in Functions as a
%   % test script")

% TO-DO:
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu
% - (fill in items here)



% Declare the inputs. This block only names the inputs and sets the
% option defaults: it has no class, size, or validator checks, so it
% adds little time to each call. The real input checks are in the
% gated section below, which can be skipped with FigNum=-1 or with
% the MATLABFLAG_PLOTROAD_FLAG_CHECK_INPUTS environment variable.
arguments
    repoFolder
    options.FunctionPrefix = 'fcn_plotRoad_' % Start of the names of the functions to check
    options.FigNum = []                      % Figure to plot into; [] for no plot, -1 for fast mode
end

%% Debugging and Input checks

% Check if flag_max_speed set. This occurs if the FigNum option is given
% a value of -1, which is not a valid figure number.
flag_max_speed = 0; % The default. This runs code with all error checking
if isequal(options.FigNum,-1)
    flag_do_debug = 0; % Flag to plot the results for debugging
    flag_check_inputs = 0; % Flag to perform input checking
    flag_max_speed = 1;
else
    % Check to see if we are externally setting debug mode to be "on"
    flag_do_debug = 0; % Flag to plot the results for debugging
    flag_check_inputs = 1; % Flag to perform input checking
    MATLABFLAG_PLOTROAD_FLAG_CHECK_INPUTS = getenv("MATLABFLAG_PLOTROAD_FLAG_CHECK_INPUTS");
    MATLABFLAG_PLOTROAD_FLAG_DO_DEBUG = getenv("MATLABFLAG_PLOTROAD_FLAG_DO_DEBUG");
    if ~isempty(MATLABFLAG_PLOTROAD_FLAG_CHECK_INPUTS) && ~isempty(MATLABFLAG_PLOTROAD_FLAG_DO_DEBUG)
        flag_do_debug = str2double(MATLABFLAG_PLOTROAD_FLAG_DO_DEBUG);
        flag_check_inputs  = str2double(MATLABFLAG_PLOTROAD_FLAG_CHECK_INPUTS);
    end
end

% flag_do_debug = 1;

if flag_do_debug % If debugging is on, print on entry/exit to the function
    st = dbstack; %#ok<*UNRCH>
    fprintf(1,'STARTING function: %s, in file: %s\n',st(1).name,st(1).file);
    debug_figNum = 999978; %#ok<NASGU>
else
    debug_figNum = []; %#ok<NASGU>
end

%% check input arguments?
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
    if flag_check_inputs
        % The number of inputs and the option names are checked by the
        % arguments block above. The checks below are MATLAB's own
        % (function template v1.2): fast, and no library is needed.

        % Check the repoFolder input: a folder that holds README.md
        if ~(ischar(repoFolder) || (isstring(repoFolder) && isscalar(repoFolder))) || ~isfolder(repoFolder)
            error('plotRoad:checkReadme:badFolder', 'repoFolder must be the name of an existing folder.');
        end
        if ~isfile(fullfile(repoFolder, 'README.md'))
            error('plotRoad:checkReadme:badFolder', 'repoFolder must hold a README.md file: none in %s.', char(repoFolder));
        end

        % Check the FunctionPrefix option
        if ~(ischar(options.FunctionPrefix) || (isstring(options.FunctionPrefix) && isscalar(options.FunctionPrefix))) || strlength(options.FunctionPrefix)==0
            error('plotRoad:checkReadme:badOption', 'The FunctionPrefix option must be text, for example ''fcn_plotRoad_''.');
        end
    end
end

% Does user want to show the plots?
flag_do_plots = 0; % Default is to NOT show plots
if (0==flag_max_speed)
    temp = options.FigNum;
    if ~isempty(temp) % Did the user NOT give an empty figure number?
        figNum = temp;
        flag_do_plots = 1;
    end
end

%% Main code
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%   __  __       _
%  |  \/  |     (_)
%  | \  / | __ _ _ _ __
%  | |\/| |/ _` | | '_ \
%  | |  | | (_| | | | | |
%  |_|  |_|\__,_|_|_| |_|
%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

repoFolder = char(repoFolder);
readmeText = fcn_INTERNAL_readText(fullfile(repoFolder, 'README.md'));
readmeNoSpaces = regexprep(readmeText, '\s+', '');
problems = cell(0,1);

% 1 and 2: each function's section and FORMAT call
listing = dir(fullfile(repoFolder, 'Functions', [char(options.FunctionPrefix) '*.m']));
for ith_function = 1:numel(listing)
    [~, functionName] = fileparts(listing(ith_function).name);

    % 1. A section heading for the function, with or without bold marks
    if isempty(regexp(readmeText, ['####\s+(\*\*)?' functionName '(\*\*)?\s'], 'once'))
        problems{end+1,1} = sprintf('NO SECTION: %s', functionName); %#ok<AGROW>
    end

    % 2. The header's FORMAT call: the lines after "% FORMAT:", up to the
    % first line that ends the call with ")" or ");"
    callText = fcn_INTERNAL_formatCall(fullfile(listing(ith_function).folder, listing(ith_function).name));
    if isempty(callText)
        problems{end+1,1} = sprintf('NO FORMAT IN HEADER: %s', functionName); %#ok<AGROW>
        continue
    end
    callNoSpaces = regexprep(callText, '\s+', '');
    callNoSpaces = regexprep(callNoSpaces, ';$', '');
    if ~contains(readmeNoSpaces, callNoSpaces)
        problems{end+1,1} = sprintf('FORMAT DIFFERS: %s (header: %s)', functionName, callText); %#ok<AGROW>
    end
end

% 3. Every image the README shows exists
imageNames = regexp(readmeText, 'src="\./Images/([^"]+)"', 'tokens');
for ith_image = 1:numel(imageNames)
    if ~isfile(fullfile(repoFolder, 'Images', imageNames{ith_image}{1}))
        problems{end+1,1} = sprintf('MISSING IMAGE: %s', imageNames{ith_image}{1}); %#ok<AGROW>
    end
end

checkCounts.NumFunctions = numel(listing);
checkCounts.NumImages = numel(imageNames);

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

    % Prep the figure. Every plotting call below is given the figure or
    % axes handle, so nothing can land in another figure
    figHandle = figure(figNum);
    clf(figHandle);
    axesHandle = axes('Parent',figHandle);
    hold(axesHandle,'on');
    grid(axesHandle,'on');

    % A bar for each count: functions checked, images checked, problems
    barLabels = categorical({'Functions checked','Images checked','Problems found'});
    barLabels = reordercats(barLabels, {'Functions checked','Images checked','Problems found'});
    bar(axesHandle, barLabels, [checkCounts.NumFunctions checkCounts.NumImages numel(problems)]);
    ylabel(axesHandle,'Count');
    if isempty(problems)
        title(axesHandle,'README check: no problems', 'Interpreter','none');
    else
        title(axesHandle,{sprintf('README check: %.0f problems', numel(problems)); problems{1}}, 'Interpreter','none');
    end

end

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

%% fcn_INTERNAL_readText
function fileText = fcn_INTERNAL_readText(fileName)
% Reads a text file whole, as UTF-8 (README files hold characters such as
% the multiplication sign that a plain read can mangle)
fileID = fopen(fileName, 'r', 'n', 'UTF-8');
fileText = fread(fileID, '*char')';
fclose(fileID);
end % Ends fcn_INTERNAL_readText

%% fcn_INTERNAL_formatCall
function callText = fcn_INTERNAL_formatCall(functionFile)
% Returns a function's FORMAT call from its header, as one line of text:
% the lines after "% FORMAT:", without their "%", joined until a line
% ends with ")" or ");" ('' when the header has no FORMAT)
headerLines = splitlines(fcn_INTERNAL_readText(functionFile));
callText = '';
% The heading is a line holding only "% FORMAT:" (a line that only
% mentions it, as this function's own header does, is not the heading)
formatStart = find(strcmp(strtrim(headerLines), '% FORMAT:'), 1);
if isempty(formatStart)
    return
end
for ith_line = formatStart+1:min(formatStart+12, numel(headerLines))
    thisLine = strtrim(erase(headerLines{ith_line}, '%'));
    if isempty(thisLine)
        if isempty(callText)
            continue % blank comment lines before the call
        else
            break    % a blank line after the call ends it
        end
    end
    callText = [callText thisLine]; %#ok<AGROW>
    if endsWith(thisLine, ')') || endsWith(thisLine, ');')
        break
    end
end
end % Ends fcn_INTERNAL_formatCall
