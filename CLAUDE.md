# PlotRoad   (project code PLTRD)
<!-- Kit v0.9 (DRAFT), roles per KIT-D029. Made from Claude_BrennanStarterKit profiles: core, matlab on 2026-12-08. Fill in every <...>; delete sections that don't apply. Keep under ~100 lines: this file loads in every session in this repo. -->

**Owner: Sean Brennan (sbrennan@psu.edu)**   <!-- The repo owner (KIT-D029): reviews and merges into main (in branch mode Claude makes its own claude/ branches, KIT-D053; in owner-commits mode the owner makes them), approves exceptions, deletions and copies between repos. Skills say "the repo owner" and mean this person. -->

**Session marker: 🛣️ PlotRoad**   <!-- One icon per project, from the list in the kit README; no two projects share one (KIT-D022). Every message starts with it, then the time. A second session on this project at the same time adds its role: 🛣️ PlotRoad·UI. -->

**This file and `Documents/Claude/` are this project's rules and record.** Nothing else holds project rules (no copies in a Claude app project, no stray how-we-work files). If another document disagrees with this one, say so to the user.

## Never open   <!-- KIT-D042. Files and folders Claude must never read, search, copy or check, even when asked indirectly. Each line here ALSO gets deny rules in .claude/settings.json, so Claude Code enforces it: "Read(/<path>)", "Edit(/<path>)" and "Bash(*<distinctive part of the name>*)" (a single leading / means "from the repo root"; use /<folder>/** for a whole folder). Never "//C:/...": with the colon it matches nothing (sandbox test 2026-12-07). The Read rule stops Claude's file tools and cat; only the Bash rule stops Windows type and Get-Content; the rule in the global CLAUDE.md covers everything else (scripts, MATLAB, wildcard names). Delete this section only if the repo has no such files. -->
- none (Sean, 2026-12-08, Q007 → D009: no private files in PlotRoad; the files in `Data/` are road and radio test logs from the Test Track)

## Git
- **Git mode: branch mode**   <!-- "branch mode" (default: Claude commits and pushes only claude/… branches; the repo owner merges into main) or "owner commits" (opt-out: Claude never commits). The two modes differ in .claude/settings.json. To switch modes, the repo owner runs the kit's update_repo_kit.ps1 -GitMode branch (or owner): it changes this line and the settings together, keeping the repo's own rules. Details: skill git-workflow. -->
- File sizes: under 20 MB may be committed; over 20 MB goes to `LargeData/` (never committed) unless the repo owner approves an exception, recorded in `Documents/Claude/style_exceptions.md` (KIT-D030). (GitHub warns at 50 MB and refuses 100 MB.) `LargeData/` is backed up by the repo owner, by hand: not yet (made empty on 2026-12-08, D009); Claude asks where when the first file goes in, then reminds after major data changes and weekly.

## Purpose
MATLAB functions (`fcn_plotRoad_...`) that plot and animate road and vehicle data collected in the field: XY, XYZ and latitude-longitude (LL) points, with or without an intensity colour, traces, lane boundaries, coverage circles and vehicle rectangles. Built for the PennDOT ADS work-zone project (CV2X data at the PSU Test Track); used by IVSG students and researchers, and installed as a library by other IVSG repos.

## Start here
- State: `Documents/Claude/handoff.md`, `work_queue.md`, `decisions.md` (handoff and queue are printed at session start by the hook in `.claude/settings.json`).
- Paths on this computer (where this repo is, Claude's work folder `Project_PlotRoad`, GitHub Desktop's git, MATLAB version): `CLAUDE.local.md`, one per computer, not committed. If it is missing, ask the user and create it from the kit's template.
- Design and reference docs: `Documents/Documentation_PlotRoad_<topic>.md`.
- Using the Claude app instead of Claude Code: paste `Documents/Claude/claude_app_project_instructions.md` into the app project's instructions.

## Commands
- Demo and install: `script_demo_plotRoad.m` in the repo root. The first run downloads DebugTools and GPSClass into `Utilities/` (internet needed); later runs use what is there. Claude runs it only through a `claudeRun_` script (skill `matlab-from-claude`).
- One function's tests: `Functions/script_test_fcn_plotRoad_<name>.m`.
- Full test suite (slow, before a release): the "Check if repo is ready for release" block in `script_demo_plotRoad.m`, which calls `fcn_DebugTools_testRepoForRelease('_plotRoad_', 999999)`; switched off (`if 1==0`) by default.

## Layout (only what differs from the profile's standard)
- `Installer/`: `fcn_DebugTools_autoInstallRepos.m`, a copy from DebugTools that the demo uses to install dependencies; it updates itself when it runs (commit that change without a warning, skill `git-workflow` L006).
- `Utilities/`: made by the installer, one folder per library and release date; git-ignored.
- `Data/`: `.mat` inputs for the tests and demo (see `Data/README_DATA.md`).
- `Images/`: README figures and animated GIFs, one per function.

## Single sources ("one list in one place")
- Dependencies and folders put on the path: `script_demo_plotRoad.m`, "Settings for this repo (EDIT HERE)".
- ENU origin and geoplot alignment shifts (`MATLABFLAG_PLOTROAD_...` environment flags): `script_demo_plotRoad.m`, "Settings for this library (EDIT HERE)".

## Conventions for this repo
- Units and coordinates: ENU in meters, with the origin at the Test Track base station (set by the `MATLABFLAG_PLOTROAD_REFERENCE_...` flags); LL in degrees.
- Short name is `plotRoad` (lower-case p); renaming it to `PlotRoad` is deferred (SD010 on the kit's someday list).
- Git commands run with plain `git` (Git for Windows), as skill git-workflow §4 says; GitHub Desktop shows the same branches and commits, so this does not go around it (D017, which supersedes D007; L002).
- Every message that asks Sean for a commit or a merge shows the whole message in ONE copy/paste box in the chat. That includes a reminder or a repeat of an earlier request, and any message after a change to the branch. Never only a pointer to an earlier message or to the `PASTE_THIS` file (Sean, 2026-12-10 14:11: "Please set up a project rule to echo merge messages into copy-paste text boxes in the chat."; L004). The kit's rule (global `CLAUDE.md`, Git) covers the first request; this rule adds every later one.
- Before asking Sean for a merge, `git status` shows no open changes. A change that should not be committed is copied to `Project_PlotRoad\scratch\`, and Sean discards it in GitHub Desktop (Sean, 2026-12-10 14:14: "Whenever doing merges, Sean prefers that there be no changes open. It's too easy to make a mistake with uncommitted changes."; L005).
- Merge requests only for what people on other computers need: large code changes, hot fixes, obvious bugs. Records (work queue, handoff, decisions, demo notes) and minor code changes are committed and pushed on a `claude/` records branch with no merge request; the next code branch starts from that branch (git-workflow §3 step 1, stacking), so one merge carries both. The checkout stays on the records branch meanwhile, so the next session's start-up text reads the current records (Sean, 2026-12-20 21:47: "Please stop requesting merges for minor items. Sean's expectation is that merges are used to stage material that others may need, people who are not using this computer."; L009, D047).
- Each menu demo in `DemoScripts/` has its own `Documents/Documentation_PlotRoad_Demo<Name>.md`, explaining it step by step with a picture of each step from the demo's own run (in `Images/`). Demos under review live in the repo on a `claude/` branch, as the template lays them out, never only in scratch (D012).
## Related repos
- Change requests to any repo go to the shared folder `%USERPROFILE%\Desktop\Claude\Requests\<that repo>\`, never into that repo (skill `change-requests`, KIT-D052).   <!-- kit line: update_repo_kit.ps1 keeps it current -->
- Errata_Tutorials_DebugTools: installer, input checking, the release test; installed into `Utilities/` from its latest release.
- FieldDataCollection_GPSRelatedCodes_GPSClass: conversions between ENU, LLA and ECEF; installed into `Utilities/` from its latest release.
- A fix to either goes to that repo as a change request and reaches PlotRoad only through its next release.

## Glossary
- ENU: East-North-Up coordinates, in meters, from a reference point.
- LL / LLA: latitude, longitude (and altitude).
- I (as in `plotXYI`, `plotLLI`): an intensity value per point, shown as colour.
- CV2X: cellular vehicle-to-everything radio; the data this repo was first built to plot.

## Gotchas
- Commits made by Claude never show in GitHub Desktop's Changes tab; every merge request says where to see them: the pull request's "Files changed" tab, or GitHub Desktop's History tab (L001, D006).