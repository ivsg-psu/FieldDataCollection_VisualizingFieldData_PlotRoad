# Design: PlotRoad review for release form, 2026-12-08

**Status:** DESIGN (review findings), 2026-12-08, Claude for Sean Brennan. **Updated 2026-12-17:** every argument bug A1–A21 is fixed, each with a test case that failed before its fix, except two parts left open on purpose: A3's "make figNum optional and last" and A6's default plot into figure 678532 (see the note under section 3). Bugs found after the review, A14–A21 and B003, were added to section 3.

## Review now

- Section 1 (summary) and section 7 (plan, in order).
- Q005 in "Open questions": which work to start with.

---

Read-only review of every function, test script, the demo script and `README.md`, against the IVSG MATLAB style rules (kit skill `matlab-ivsg-style`, template release v1.4) and against the code itself. Drafted by Claude for Sean Brennan.

**How it was checked:** each finding below was found by reading the file (Claude's Read and Grep tools), with the line number given. **No MATLAB code was run.** Items marked *(to confirm by test)* are read from the code but not yet shown failing; the first step of any fix is a test case that fails before the fix (skill `debugging`).

**Scope:** 20 functions and 20 test scripts in `Functions/`, `script_demo_plotRoad.m`, `README.md`, `.gitignore`, `Images/`. Not reviewed: `Data/` contents, `Installer/` (verbatim copy, MUST 6), `Utilities/` (installed libraries).

---

## 1. Summary

| Area | State | Worst finding |
|---|---|---|
| Repo layout and template | On template **v1.2** (bootstrap v1.2); current is **v1.4** (bootstrap v1.3) | No `dependencies.json`, no `DemoScripts/`, no release line |
| Argument handling | 7 functions with real argument bugs | `calcLaneBoundingBox` reads figNum as a distance; `plotHeadTailXY/LL` fast mode can never trigger; `plotTraces` accepts any coordinate type |
| MUST rules | MUST 11 broken in 4 places (`set(gca, …)`) | `plotLL`, `plotLLCircle`, `plotTraceXY` |
| Tests | Every function has a test script (MUST 2 met) | 10 scripts have no FAST cases; 2 duplicate figure numbers; 1 script has no TEST cases |
| README | 2 functions missing, 2 broken images, several outdated FORMAT lines | `plotHeadTailXY/LL` not documented |

Good news first: every function has its test script beside it; every function's debug flags carry the right `MATLABFLAG_PLOTROAD_` prefix (MUST 4); `.gitignore` has `Utilities/`, `LargeData/` and `~$*` (MUST 9); no code zips (MUST 8).

---

## 2. Template compliance (repo level)

| ID | Rule | Finding | Fix |
|---|---|---|---|
| T1 | Template release | `script_demo_plotRoad.m:17` says `main demo v1.2 (2026-11-29)`; bootstrap block is `v1.2` (`:1880`). Current: release v1.4, bootstrap v1.3. | Migration as its own work item (skill `repo-migration`). |
| T2 | Dependencies (v1.3+) | Dependencies are listed in the demo (`:200-211`); v1.3+ puts them in `dependencies.json` at the root. | Part of T1. |
| T3 | SHOULD 3, version lines | No `% IVSG template release: vX.Y` line in the demo; no `% IVSG template: function vX.Y` line in any function or test. | Part of T1. |
| T4 | SHOULD 7 | No "Settings for installed libraries (EDIT HERE)" section in the demo. | Part of T1. |
| T5 | Layout v1.4 | No `DemoScripts/` folder. Not needed until there is a second demo. | Optional. |
| T6 | MUST 3 / SHOULD 1 | All 20 functions use positional `varargin`, no `arguments` block. Allowed for existing functions; conversion is SD011 (Name=Value, both-form, KIT-D031). | Leave until SD011. |
| T7 | MUST 5 | Function revision histories mix styles (`2025_10_31 - Aneesh Batchu`, `2024_08_14 by Sean Brennan`); the template form is `YYYY_MM_DD by <Name>, <email>` then `- In fcn_...`. | Fix only in files changed for other reasons. |

---

## 3. Bugs in argument handling

| ID | File:line | What is wrong | Effect | Fix |
|---|---|---|---|---|
| A1 | `fcn_plotRoad_calcLaneBoundingBox.m:120-127` | Reads `varargin{1}` as `projectionDistance` (a leftover copied from `calcLaneBoundaries`). The function's only optional input is `figNum`. | With 3 inputs, `projectionDistance` is set to the figure number. The variable is not used later, so today it is dead code, but it misleads readers. | Delete the block. |
| A2 | `fcn_plotRoad_calcLaneBoundingBox.m:106` | `narginchk(1,MAX_NARGIN)`, but 2 inputs are required. | Calling with 1 input fails with MATLAB's "Not enough input arguments" instead of the check's message. | `narginchk(2,MAX_NARGIN)`. |
| A3 | `fcn_plotRoad_plotHeadTailXY.m:75`, `fcn_plotRoad_plotHeadTailLL.m:76` | `figNum` is the **2nd** (required) input, but fast mode tests `varargin{end}`, which is the 3rd input, `plotFormat`. | `figNum = -1` never turns on fast mode; input checks still run. Passing `plotFormat = -1` would. *(to confirm by test)* | Test `isequal(figNum,-1)`. Longer term: make `figNum` optional and last, like every other function (interface change: list callers first). |
| A4 | `fcn_plotRoad_plotHeadTailXY.m:156`, `…LL.m` same place | `flag_do_plots = 1` always; the figNum parsing is commented out. | Fast mode (`-1`) still plots. | Set `flag_do_plots = 0` when `figNum` is `-1` or empty. |
| A5 | `fcn_plotRoad_plotTraces.m:280-337` | `input_coordinates_type` is never checked: anything other than exactly `"LLA"`, `"ENU"`, `"STH"` (e.g. `'enu'`) falls through every branch. | `LLA_positions_cell_array` is then undefined at `:358`, so the call stops with "Unrecognized variable". *(to confirm by test)* | Check the input (`validatestring` or a plain `error`) in the input-check section. |
| A6 | `fcn_plotRoad_plotTraces.m:211, 242-244` | `flag_do_plots = 1` always, and with no figure numbers it plots into figure 678532. | No way to get the outputs without a plot; fast mode (`-1`) still plots. | Plot only when a figure number is given and not `-1`; document the default. |
| A7 | `fcn_plotRoad_plotTraces.m:591-595` (internal `convertSTtoXY`) | Input check runs only when `flag_max_speed == 1`, the reverse of the template. Figure-number parsing is done twice (`:604-614` and `:623-630`). | Checks never run in normal use. | `if 0 == flag_max_speed`; delete the first parsing block. |
| A8 | `fcn_plotRoad_plotTraces.m:753` (internal `convertENUtoSTH`) | Fast mode tests `nargin==12`; the function takes 2 or 3 inputs. | Fast mode can never trigger. | `nargin==3`. |
| A9 | `fcn_plotRoad_plotLL.m:117-125, 176-195` | No check of `LLdata` at all (only `narginchk`). In fast mode `figNum` is cleared and a new figure is opened. | Bad data fails deep inside `geoplot`; `-1` opens a figure instead of skipping plots. | Add the `2or3column_of_mixed` check; in fast mode skip plotting. |
| A10 | `fcn_plotRoad_animateHandlesOnOff.m:136-141` vs header `:25-31` | Header says `Xdata`, `Ydata` are `[MxN]` matrices; the check demands one column. | Matrix inputs error when checks are on. *(to confirm by test)* | Make the check match the header (or the header match the use). |
| A11 | `fcn_plotRoad_animateHandlesOnOff.m:157-165` | `figNum` is in FORMAT and INPUTS but never read (code commented out). | The 6th input is ignored silently. | Read it, or remove it from FORMAT and INPUTS. |
| A12 | `fcn_plotRoad_animateHandlesDataSlide.m:147-153` vs header | Same as A10: header describes `[KxN]` matrices; check demands one column (`1column_of_mixed`). | As A10. *(to confirm by test)* | As A10. |
| A13 | `fcn_plotRoad_animateHandlesDataSlide.m:178-180` | `figNum = gcf` when none given. | `gcf` opens a new, visible figure if none exists (MUST 11 spirit; pops a window in hidden runs). | Use the figure of `handleList(1)` (`ancestor(h,'figure')`). |

**Found after the review** (added 2026-12-17; each was found while fixing A1–A13, shown failing by a test case first, then fixed):

| ID | File | What was wrong | Effect | Fix, test and commit |
|---|---|---|---|---|
| A14 | `fcn_plotRoad_plotXY.m` | `figNum` was read from the 3rd input even when that input was `plotFormat`. | A call with `plotFormat` but no `figNum` stopped with "Argument must be a Figure object or a positive integer". | `figNum` read only when given. TEST 20004. Pull request #5 (ebef08e). |
| A15 | `fcn_plotRoad_plotXYI.m` | `colorMap` and `figNum` were read whether given or not. | A call with only the data stopped with "Index exceeds array bounds"; without `figNum`, the colorMap was used as the figure number. | Each read only when given. TEST 20007. Pull request #5 (ebef08e). |
| A16 | `fcn_plotRoad_plotXYZ.m` | As A14. | As A14. | As A14. TEST 20004. Pull request #5 (ebef08e). |
| A17 | `fcn_plotRoad_plotXYZI.m` | As A15. | As A15. | As A15. TEST 20009. Pull request #5 (ebef08e). |
| A18 | `fcn_plotRoad_plotXY.m` | A `try/catch` around the `XYdata` check replaced the check's message. | Bad data gave "Not enough input arguments" instead of the real reason. | `try/catch` removed. TEST 20005. Commit 7a833f1, in pull request #5. |
| A19 | `fcn_plotRoad_plotXYI.m`, `plotXYZI`, `plotLLI`, `plotLLCircle` | A colormap given by name was looked up with `colormap(name)`. | A figure opened even when nothing was plotted. | Colormaps looked up by their function (256 colors). TEST 20008 (plotXYI), 20010 (plotXYZI), 20006 (plotLLI), 20007 (plotLLCircle). Commits 7a833f1 and 1d2da6d, in pull request #5. |
| A20 | `fcn_plotRoad_plotXYI.m`, `plotXYZI`, `plotLLI`, `plotLLCircle` | The default color came from `gca`/`gcf`; a `plotFormat` with neither Color nor colorMap stopped with "Unrecognized ... colors". | A figure opened even when nothing was plotted; that `plotFormat` failed. | Default color from the target figure's axes, else MATLAB's first default color. Same tests and commits as A19. |
| A21 | `fcn_plotRoad_plotLLI.m`, `plotLLCircle` | With no `plotFormat`, plotting into a figure that already held a plot used `flag_make_new_plot` before setting it. | The second plot stopped with "Unrecognized function or variable 'flag_make_new_plot'". | Variable set on every path. TEST 20005 (plotLLI), 20006 (plotLLCircle). Commit 1d2da6d, in pull request #5. |
| B003 | `fcn_plotRoad_plotTraceXY.m`, `plotTraceLL` | Fast mode (`figNum = -1`) still reached `figure(-1)`. | Every fast-mode call stopped with an error. | Fast mode plots nothing and opens no figure, as `plotXY` and `plotLL` do. FAST 80002. Commit 5bf174f, in pull request #8 (9d64856). |

**Where A1–A13 stand** (2026-12-17): all fixed in pull request #5 (ebef08e), each with a test case that failed first, except two parts left open on purpose: **A3's** longer-term change (make `figNum` optional and last in `plotHeadTailXY/LL`) changes callers in other repos and waits on Sean (work-queue W014); **A6's** default plot into figure 678532 when no figure number is given is kept for now (work-queue Q011, recommended A, not yet answered). A6's fast-mode part is fixed.

**Header and FORMAT mismatches** (no behaviour change; fix while editing):

| ID | File | Header says | Code says |
|---|---|---|---|
| H1 | `calcLaneBoundingBox` | output `boundingBoxXY` | `boundingBoxPolyshape` |
| H2 | `calcLaneBoundingBox`, `calcLaneBoundaries` | DEPENDENCIES `fcn_geometry_calcOrthogonalVector` | never called; GeomClass is not a dependency |
| H3 | `animatePlot` | 3rd input `handleList` | `h_animatedPlot` |
| H4 | `plotLLI` | FORMAT `LLdata` | `LLIdata` |
| H5 | `plotXYZI` | output `h_geoplot` | `h_plot` |
| H6 | `plotXYZ` | INPUTS line "h_plot = XYZdata:" | typo |
| H7 | `plotLLCircle` | FORMAT `LL_center` | `LLcenter` |
| H8 | `plotHeadTailXY`, `plotTraces` | "Default is cyan" for `[1 0 1]` | that colour is magenta |
| H9 | `plotTraces:366` | "Ends main function for fcn_PLOTROAD_plotTraces" | name case |

---

## 4. MUST 11: `set` calls must name their target

| ID | File:line | Call | Fix |
|---|---|---|---|
| M1 | `fcn_plotRoad_plotLL.m:283` | `set(gca,'MapCenter',…)` | `set(h_parent,…)` (the geoaxes of `h_tempGeoplot`, already found at `:286`) |
| M2 | `fcn_plotRoad_plotLLCircle.m:383` | `set(gca,'MapCenter',…)` | the geoaxes handle of the plot |
| M3 | `fcn_plotRoad_plotTraceXY.m:224, 226` | `set(gca,'Color',…)`, `set(gca,'GridColor',…)` | `set(h_axis,…)`; `h_axis` is already defined at `:222` |
| M4 | SHOULD (other calls) | `get(gca,'ColorOrder')` in `plotLLCircle:252`, `plotLLI:230`, `plotXYI:221`, `plotXYZI:257`; `colormap(gca,…)` in `reduceColorMap:174,180`; `h_axis = gca` in `zoomToRegion:185`; `temp_fig_handle = gca/gcf` in `plotLL:236`, `plotLLCircle:248`, `plotLLI:226`, `plotTraceLL:216` | take the axes from `figure(figNum)` once, then pass the handle |

---

## 5. Tests

| ID | Test script | Finding |
|---|---|---|
| X1 | `animateHandlesDataSlide`, `animateHandlesOnOff`, `animatePlot`, `plotHeadTailLL`, `plotHeadTailXY`, `plotLL`, `plotLLCircle`, `plotTraceLL`, `plotTraceXY`, `plotTraces` | **No FAST (8XXXX) cases.** MUST 2: every section shown, even empty; fast mode is where A3, A4, A6, A8, A9 would have shown. |
| X2 | `calcLaneBoundingBox` | **No TEST (2XXXX) cases**: only one DEMO, then FAST. |
| X3 | `animateHandlesDataSlide` | Figure 20001 used twice (`:151`, `:291`). |
| X4 | `plotLL` | Figure 20005 used twice (`:290`, `:315`); no fail-condition figure (9XXXX). |
| X5 | `plotTraceXY` (5 asserts), `plotTraceLL` (9), `animateHandles*` (8 each) | Thin: no checks of handle type or count for cell-array inputs (`plotTraceXY:233-238` stores handles in a `nan` array, *to confirm by test*). |
| X6 | `plotTraces`, `plotTraceXY` | No fail-condition cases (`if 1==0` block with 9XXXX). |
| X7 | All | Test cases needed **before** fixing A1–A13: one failing case per bug (skill `debugging`). |

Section names are the older style (`%% Code demos start here`, `%% Test cases start here`, `%% Fast Mode Tests`); the current template names them DEMO / TEST / FAST / BUG / fail conditions. Renaming is part of T1.

---

## 6. README

| ID | Where | Finding | Fix |
|---|---|---|---|
| R1 | Functions | `fcn_plotRoad_plotHeadTailXY` and `fcn_plotRoad_plotHeadTailLL` are not documented. | Add both (FORMAT, picture). |
| R2 | `:302`, `:336` | Images `fcn_plotRoad_animateHandlesOnOff.gif` and `fcn_plotRoad_animateHandlesDataSlide.gif` do not exist in `Images/`. | Make the GIFs from the tests, or remove the image lines. |
| R3 | `:77`, `:506` | Name written `fcn_plotRoad_plotLLcircle`; the file is `fcn_plotRoad_plotLLCircle`. | Fix the name (and the anchor `#fcn_plotroad_plotllcircle` still works). |
| R4 | `:192`, `:230`, `:268` | FORMAT shows one output for `plotXYI`, `plotXYZI`, `plotLLI`; each returns `[h_plot, indiciesInEachPlot]`. | Copy FORMAT from each function header. |
| R5 | all FORMAT lines | `fig_num`, `zoom_level`, `LLA_fig_num`; the code uses `figNum`, `zoomLevel`, `LLA_figNum`. | Copy FORMAT from headers. |
| R6 | `:568` | zoomToRegion picture captioned "Example of fcn_plotRoad_reduceColorMap". | Fix caption. |
| R7 | Table of contents `:48`, `:84`, `:85` | Links `#directories`, `#general-usage`, `#examples` point to headings that do not exist ("Top-Level Directories", "Usage"; no "Advanced Examples"). | Fix anchors; drop "Advanced Examples". |
| R8 | `:601` | Release notes: "2026_11_29 (in progress): IVSG template v1.1"; the repo is now on bootstrap v1.2 (merged PR #3), and kit setup (PR #4) followed. | Update the in-progress release entry. |
| R9 | `:19` and all images | Image paths use backslashes (`.\Images\…`). GitHub expects `/`; some viewers fail on `\`. | Use `./Images/…`. |
| R10 | `:105`, `:57`, `:59` | Typos: "represenat", "intensiy". | Fix. |

---

## 7. Plan: suggested work, in order (for Sean to approve)

Each is its own W-item on a `claude/` branch; Sean merges. Sizes are guesses.

1. **Bug fixes with tests first** (A1–A13, X7): one failing test case per bug, then the fix, then the function's test script run hidden. Small interface-safe fixes only; A3's "make figNum optional" is listed separately because it changes callers. *Medium.*
2. **MUST 11** (M1–M3), and M4 while in those files. *Small.*
3. **Missing test sections** (X1–X6): FAST cases for the 10 scripts, TEST cases for `calcLaneBoundingBox`, unique figure numbers. *Medium.*
4. **README** (R1–R10), FORMAT lines copied from the headers so they cannot drift (later: a test that compares them). *Small.*
5. **Header fixes** (H1–H9). *Small; fold into 1 where files overlap.*
6. **Template migration to v1.4** (T1–T4, section renames): `dependencies.json`, version lines, bootstrap v1.3, per skill `repo-migration`. *Medium.*
7. **Release**: run `fcn_DebugTools_testRepoForRelease` (slow, hours), update README release notes, then Sean makes the GitHub release.
8. **Later, separate:** A3 interface change; SD010 rename `plotRoad` → `PlotRoad`; SD011 Name=Value (both-form). Each needs every caller in other repos listed first (Laps installs PlotRoad).

## Tests for the user

None yet. Every finding above is checked by code: a test case in the function's `script_test_fcn_plotRoad_<name>.m` (section 7, step 1). Only the README pictures (R2) may need Sean's eye, once made.

## Open questions

Key: **Q###** from Claude, options lettered, recommended first. (Answers in parentheses.)

### Question list

**Q005.** Which work from section 7 should Claude start first, on a new `claude/` branch?
(A) *Recommended:* step 1, bug fixes A1–A13 with a failing test case first for each, plus M1–M3 (step 2) in the same files.
(B) Step 4 first, the README fixes R1–R10: quick, no code change.
(C) Step 6 first, the template migration to v1.4, so every later fix is made in the new layout.

## Change log

- 2026-12-08 3:47 PM, Sean: "as a first task, please scan all the codes in PlotRoad. Assess compliance with template, look for bugs in argument listings, missing test cases, and out-of-date or incorrect README items. Please suggest improvements." Claude wrote this review the same afternoon (read-only; no code run).
- 2026-12-17 12:36 PM, Claude (work-queue W022; Sean's DONE EDITING at 12:35 PM): added A14–A21 and B003, found after the review, to section 3, each with its fix, test case and commit, from the commit messages of pull requests #5 and #8; noted where A1–A13 stand, and the Status line. No other section changed.

## Sources

- Kit skill `matlab-ivsg-style` (SKILL.md and reference.md, kit v0.9, template release v1.4).
- PlotRoad `main` at `0a2786f` plus branch `claude/2026-12-08-plotroad-claudemd-fillins` (no code changes on it).
