# Work queue: PlotRoad   (updated 2026-12-10)
Next IDs: Q025 · S001 · W020 · D017 · T003 · B004 · L007 · R001
<!-- Kit v0.9. Read at session start by the startup hook (first ~120 lines), so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. -->

## Now
*What Claude is actively doing; at most two items, each with what "done" looks like.*
- W017 demo menu: all 7 demos merged (pull request #6, origin/main 00ce7cc). Demo 3's region tour and grid (Q024 A, D016) on claude/2026-12-10-demo-maps-regions — done when: Sean has run T002 and merged that branch

## Priorities
*W- and T-items, highest first, grouped High / Medium / Low / Someday. Redrawn after each finished item; finished items are ticked and struck through: `- [x] ~~W031 Title~~`. Format: `- [ ] (Input) W### Title — done when: … — links: Q/D/B IDs`*
*Input tag (L003, Sean 2026-12-08): **(Offline)** Claude can do it alone, while Sean is away; Sean only reviews at merge. **(Light Sean)** a few clicks or answers from Sean (a merge, a question, one look). **(Heavy Sean)** Sean's time and judgment throughout (design choices, testing by hand, work across repos).*
*Order of W007–W013 follows the review's plan (Documents/Documentation_PlotRoad_review_2026-12-08.md, section 7) and Claude's recommended answer to Q005; Sean's answer may reorder it.*
### High
- [ ] (Heavy Sean) W017 A demo menu for script_demo_plotRoad (Sean, 2026-12-10 15:24), template v1.4 menu, demos in DemoScripts/ told in assertion-evidence style, one Documents/Documentation_PlotRoad_Demo<Name>.md each with a picture per step — done when: MD1 to MD7 are in the menu and the 25 example sections have moved into them (Q014 A) — links: D011, D012, B002
  - Done 2026-12-10: the menu; MD1 script_demo_plotRoad_pointsXY (T001 passed); its doc. Then (16:12 "Start MD2 to MD7"): MD2 points3D, MD3 maps, MD4 traces, MD5 lanes, MD6 animation, MD7 testTrackDrive, each with its doc and step pictures (map demos as JPEG); menu list of 7; the 25 example sections removed (Q014 A). Hidden test Project_PlotRoad\scratch\claudeRun_W017_testDemos.m: ALL CASES PASSED (each demo runs, prints nothing, saves its step pictures, leaves one figure).
  - Merged 2026-12-10 (pull request #6, 00ce7cc), after Sean's answers Q017, Q018, Q020, Q021, Q023 (D013 to D015). Then Sean's idea (17:02): demo 3 shows all the named regions; prototype, then Q024 A (D016): step 5 tours the 8 regions, new step 6 shows an overview and one panel each.
  - Left: T002; the design notes (Project_PlotRoad\scratch\Documentation_PlotRoad_demoMenu_DRAFT.md) are now covered by the 7 docs, so they stay in scratch as history.
  - Held: an LLA last step for MD1 (Sean's T001 note); MD3 and MD7 now show the same kind of data on a map, so it may not be needed.
- [ ] (Offline) W016 script_test_fcn_plotRoad_calcLaneBoundaries.m:1256 re-saves Data/SampleCV2XData.mat on every run (input data changed by a test; shows as modified in git) — done when: the test no longer writes into Data/ and the .mat is back to its committed copy (Sean restores it in GitHub Desktop, Discard changes, or Claude asks). Q012 A (Sean, 2026-12-10 14:10): Sean discards the re-saved .mat; it stays out of the merge.
### Medium
- [x] ~~(Offline) W009 Missing test sections X1–X6~~ — done 2026-12-11 on claude/2026-12-11-unattended: X2, X3 and four of X1's ten scripts were already done by W007/W008; added FAST cases to the other six (animateHandlesDataSlide, animateHandlesOnOff, animatePlot, plotLLCircle, plotTraceLL, plotTraceXY), fail-condition cases to plotTraces, plotTraceXY and plotLL (X4, X6), handle count and type checks for cell input (X5). Found and fixed B003. All 20 scripts have the five sections; the changed scripts pass.
- [ ] (Light Sean) W010 README fixes R1–R10 (review section 6); Sean looks at the two new GIFs — done when: every function documented, FORMAT lines match the headers, no broken image or link
- [ ] (Offline) W011 Header fixes H1–H9 (review section 3) — done when: each header matches its code (fold into W007 where files overlap)
- [ ] (Light Sean) W012 Template migration v1.2 → v1.4, T1–T4 (review section 2; skill repo-migration: Sean approves the change list and runs the owner test) — done when: dependencies.json, version lines, bootstrap v1.3, test section names, all tests pass
### Low
- [ ] (Light Sean) W013 Release: run fcn_DebugTools_testRepoForRelease (hours, offline), README release notes, then Sean makes the GitHub release — done when: Sean has made the release
- [ ] (Offline) W019 Waiting on Templates: REQ_PlotRoad_W019 (a demo's key press at the end should close its figure; B002) — done when: Done receipt checked
### Someday
- [ ] (Heavy Sean) W014 plotHeadTailXY/LL: make figNum optional and last, like every other function (review A3, interface change) — done when: every caller in this and other repos listed and moved
- [ ] (Heavy Sean) SD010 rename plotRoad → PlotRoad, SD011 Name=Value both-form functions (kit's someday list; listed here for sight only)

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- Q011 (asked 2026-12-09 while Sean was away; Claude went ahead on A) fcn_plotRoad_plotTraces.m: when no figure number is given, it plots the trace in latitude-longitude into figure 678532 (review A6). Should that stay? (A) *Recommended, applied for now:* keep it; DEMO case 10001 and users rely on "plot without naming a figure". (B) Plot nothing unless a figure number is given, like the other functions; changes what users see, so every caller must be listed first. Fast mode (-1) no longer plots either way.


### Tests to run
*T-step ranges and the design file they are in.*
- T002 (W017, menu demos 2 to 7; Sean judges what code cannot: pace, whether each step's claim is plain from its figure, colors, the animation's smoothness). Setup: in GitHub Desktop, branch claude/2026-12-10-demo-maps-regions (main plus demo 3's region tour); in MATLAB, `cd` to the repo root and run `script_demo_plotRoad`. Steps: (1) in the menu, run options 2 to 7, one at a time; (2) at each demo's end, press a key in the figure: it should close (B002); (3) note any step whose claim is not plain from its picture. Each demo's steps, with pictures: Documents/Documentation_PlotRoad_Demo<Name>.md (Points3D, Maps, Traces, Lanes, Animation, TestTrackDrive). Answered: Q017 A, Q018 A, Q021 A, Q020 A (D013 to D015).
- T001 (MD1 look and pace) passed 2026-12-10 15:47.

## Blocked
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- B001 Claude's hidden test run showed figures on Sean's screen (Sean, 2026-12-08 16:17: "Test plots are bleeding through into user visibility.")
  - Repro: `matlab -batch "claudeRun_plotRoadTests" -sd "<Project_PlotRoad>\scratch"`; the runner sets `DefaultFigureVisible` 'off', then runs the 20 test scripts.
  - Expected: no window on Sean's screen.
  - Actual: figures appeared. Cause (from reading the code): the functions call `figure(figNum)` on a figure that already exists (a test plots twice into one number), and `figure(n)` on a hidden figure makes it visible (skill matlab-from-claude §5). So `DefaultFigureVisible` cannot keep IVSG tests hidden.
  - Done: run stopped (it had already finished at 16:17); its MATLAB processes exited. The three animate tests that failed with "Invalid or deleted object" may have failed because windows were closed during the run (a guess; rerun after the fix).
  - Fixed (D010): the test MATLAB is started with `-noFigureWindows`; Sean saw no window in a 5-second check (Q010b A). Kit request REQ_PlotRoad_W015 (W015). Full rerun 2026-12-09 00:59–01:03: 20 of 20 passed (testResults_2026-12-09_0103.txt), so the three animate failures came from windows closed mid-run. Closes unless Sean saw a window during that rerun.
- B002 MD1's last step: a key press did not close the figure (Sean, 2026-12-10 15:47: "the press any key option does not seem to be working to close the figure at the end")
  - Repro: run script_demo_plotRoad_pointsXY in a desktop MATLAB; at the end, press a key in the figure.
  - Expected (Q016 A): the demo ends and the figure closes.
  - Actual: the demo ended but the figure stayed open. Cause (from reading the code): fcn_INTERNAL_waitForUser, copied from the Templates demo scripts, only waits; the Templates rule keeps the figure open.
  - Fixed 2026-12-10: after the key press or click, the figure is closed; the closing text says so. Not checkable in a hidden run (waitforbuttonpress needs a person); closes on Sean's next run of MD1. Templates request W019.
- B003 plotTraceXY and plotTraceLL stop with an error in fast mode (found by Claude, 2026-12-11 03:04, while adding W009's FAST cases; not in the review)
  - Repro: `fcn_plotRoad_plotTraceXY(ENU_positions_cell_array, [], 0, -1)` (and the same for plotTraceLL); FAST case 80002 in each test script.
  - Expected: fast mode, as in the header: no input checks, no figure, no error (as plotXY and plotLL do).
  - Actual: "Single input must be an existing figure handle or a scalar integer from 1 to 2147483646" at plotTraceXY line 218 (plotTraceLL line 213): `flag_do_plots` stays 1, so the function calls `figure(-1)`.
  - Closed 2026-12-11. **Cause:** in fast mode the figure-number parsing still ran and `flag_do_plots` stayed 1. **Fix:** fcn_plotRoad_plotTraceXY.m, fcn_plotRoad_plotTraceLL.m: fast mode sets `flag_do_plots = 0` and skips the parsing, as plotLL does (A9). **Guard:** FAST case 80002 in both test scripts (failed before the fix, passes after). No new rule needed.

## Parked / Someday
- 

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- L001 (Sean, 2026-12-08 15:21) "Please use GitHub desktop as staging area. It's easiest to see changes for me." Context: Claude had committed and pushed W001 from the command line, so the files never showed in GitHub Desktop's Changes tab and Sean could not find them. → proposed layer: skill (git-workflow: in branch mode, leave changes uncommitted for the owner to see and commit in GitHub Desktop), D003, Q002. Superseded 15:28 by D006 (Sean: "No, please use branch mode. Claude commits and pushes only to branches."); what remains for the kit is the wording: a merge request says where Claude's committed files are seen (W003 item 2).
- L002 (Sean, 2026-12-08 15:29) "The comment about GitHub desktop is that it's the app that I'm using, not to set a mode. The prior commit by PlotRoad went through a git command, bypassing GitHub desktop. Please do not bypass GitHub." Commits 18da2f7 and 6b0cb7f were both made with the git on Claude's shell path. How to follow it: Q004 A → D007 (GitHub Desktop's own git.exe for every git command). → proposed layer: skill (git-workflow)
- L003 (Sean, 2026-12-08 16:08) "In priority list, after each box and before the W item listing, please indicate if the item can be run offline, with little input from Sean, or significant Sean input. For example (box) (Offline) WNNN <description>" Done here as (Offline) / (Light Sean) / (Heavy Sean), key under the Priorities heading. → proposed layer: global (Docs and state, "The priorities list") and the kit's work_queue template
- L004 (Sean, 2026-12-10 14:11) "Please set up a project rule to echo merge messages into copy-paste text boxes in the chat. I thought that was in the Kit rules, but maybe not?" Context: the kit rule exists (global CLAUDE.md, Git: every commit or merge request comes with ONE copy/paste box), but Claude's 2:10 PM merge reminder only pointed back to the 2:01 AM box and the PASTE_THIS file. Done here as a line in CLAUDE.md, Conventions: every later request or reminder repeats the whole box. → proposed layer: global (Git: "every request, reminder or repeat")
- L005 (Sean, 2026-12-10 14:14) "Whenever doing merges, Sean prefers that there be no changes open. It's too easy to make a mistake with uncommitted changes." Context: Data/SampleCV2XData.mat, re-saved by a test (W016), was the one open change at merge time; Claude copied it to Project_PlotRoad\scratch\W016_SampleCV2XData_testResaved_2026-12-10.mat and Sean discarded it. Done here as a line in CLAUDE.md, Conventions. → proposed layer: global (Git: before any merge request, the working tree is clean)

## Done (last two weeks)
*Finished items, newest first.*
- 2026-12-10 W018 closed: project code PLTRD merged by Sean (pull request #6, origin/main 00ce7cc); the kit's receipt says Done (a7122e8).
- 2026-12-10 W002, W007, W008 merged by Sean (pull request #5, squash, origin/main ebef08e). A14–A21 still wait for Sean's DONE EDITING on Documents/Documentation_PlotRoad_review_2026-12-08.md (they are listed in commit history: 7a833f1, 1d2da6d).
- 2026-12-10 15:35 W015 closed: the kit's Done receipt checked in the installed global CLAUDE.md ("Running code" line has `-noFigureWindows`).
- 2026-12-09 02:01 W003, W004, W005 closed: the kit's Done receipts checked in the installed files (git-workflow SKILL.md has "Files changed tab" and "where the repo has one"; user settings.json denies `git push * --force*` in both forms). Kit commit d648959.
- 2026-12-08 W006 Review all PlotRoad code, tests and README: Documents/Documentation_PlotRoad_review_2026-12-08.md — links: Q005
- 2026-12-08 W001 Commit the kit setup files on a claude/ branch: 18da2f7, merged by Sean (origin/main 0a2786f) — links: Q001, D002
- 2026-12-08 Project set up from Claude_BrennanStarterKit (core, matlab).
