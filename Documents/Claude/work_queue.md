# Work queue: PlotRoad
Next IDs: Q055 · S001 · W031 · D031 · T006 · B009 · L009 · R001
<!-- Kit v0.9. Read at session start by the startup hook, so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. Priorities are cards (skill session-handoff, cards.md; converted 2026-12-15). -->

## Goals
*Status 2026-12-17 12:29: all three goals are met (G2 with the README check's merge, pull request #12). All three are still Claude's drafts (Q025). The open cards below are follow-ups, not steps toward an unmet goal; the next goal is Sean's call.*
- **G1 (draft) Every PlotRoad function does what its header says, in normal and fast mode, and a test shows it.** Done when: the full release test (`fcn_DebugTools_testRepoForRelease`) passes. **Met** 2026-12-17 06:38 (hidden run, 23 of 23).
- **G2 (draft) A new IVSG student can learn PlotRoad from its demo menu and README alone.** Done when: Sean has reviewed every menu demo, and a test checks the README against the code. **Met** 2026-12-17 12:28: demos reviewed (T004, 03:00); the README test merged (pull request #12, 4bad08c).
- **G3 (draft) Other IVSG repos install a current PlotRoad release on the current IVSG template.** Done when: a GitHub release built on template v1.6 exists (v1.4 until Sean's Q040 A, 2026-12-17). **Met**: PlotRoad_v2026_12_17 (06:52).

## Names
- **Menu demos (MD1–MD7)**: the seven demos in `DemoScripts/` that `script_demo_plotRoad` offers in its menu figure (pointsXY, points3D, maps, traces, lanes, animation, testTrackDrive); since 2026-12-17 each is a panel demo with a guide `Documents/Documentation_PlotRoad_DemoExplanation_<topic>.md`.
- **T-step**: a check only Sean can do (judging look, pace, clarity); listed under "Tests to run".
- **The review**: `Documents/Documentation_PlotRoad_review_2026-12-08.md`, Claude's review of all code, tests and README; its IDs (A = argument bugs, H = headers, X = tests, R = README, T = template) are cited below.
- **Fast mode**: calling a function with figure number -1: no input checks, no plot, fastest run.
- **Template v1.4**: the IVSG MATLAB repo layout (Errata_MATLAB_Templates repo) that the migration card aims at; PlotRoad is on v1.2. The Templates repo is now at v1.6 (release Templates_2026_12_16).
- **Panel demos (template v1.6)**: each demo is a list of panels played in one figure by a navigator with play / pause / step / next-panel buttons (`fcn_Templates_demoPanels`), chosen from a figure menu (`fcn_Templates_demoMenu`); each has an explanation file `Documentation_<Repo>_DemoExplanation_<topic>.md`. Rules: the Templates repo's `Documents/Documentation_Templates_DemoScripts.md`.

## Priorities
*As of: 2026-12-17 13:04. Order is Sean's (12:41, card sorter; D026); statuses and comments are Sean's (12:53, card editor; D027). Card W014 (was #1) is done.*

### #1 PlotRoad's 20 older functions follow the newest function template
*They follow function template v1.0 (checked and marked 2026-12-17, Q041 B). Sean, 12:53: "Make sure we are matching to latest template version, which is no longer 1.2. Goal is to have PlotRoad at "best state" possible as we have some new features (next item) to add. We'll do a merge/release after this #2 card is done." Claude checked the Templates copy on this PC at 13:04: its newest function template is still v1.2 (2026-12-16; template release v1.6). The card starts by checking GitHub's Templates release, in case this copy is behind. Template v1.2 checks inputs with MATLAB's own functions instead of DebugTools' checker (much faster, and no library needed for checks), and v1.1 passes the figure and axes handles to every plotting call.*
- **Status:** Waiting on Sean (merge MRG5, then release)
- **Goal:** G1
- **What:** bring each of the 20 functions to the newest function template (v1.2 today): native input checks with their own error IDs, handles on every plotting call, the version line set, and tests for the new error IDs; then a merge and a release (Sean, 12:53).
- **Why:** faster calls and no DebugTools needed for input checks; plots that can never land in another figure (two PlotRoad handle bugs came from that, matlab-ivsg-style MUST 11).
- **How:** one function at a time with its test script, following the Templates repo's fcn_Templates_calculatePathLength.
- **Then:** a release note under "What may break" if any error message changes; merge and release, before card #2's new features.
- **Next by:** Sean
- **Done so far (2026-12-17 15:08):** v1.2 confirmed as the newest function template (D028); old positional calls keep working (D029). Pattern: fcn_plotRoad_plotXY and its test converted. Only FigNum= is added as a Name=Value option: a probe showed MATLAB reads a shortened option name, so a PlotFormat= option would turn an old call fcn(XY,'p',5) into PlotFormat=5 (test 20009 guards it). Test script passes hidden (3.4 s); 17 functions in all call the DebugTools checker.
- **Done (2026-12-17 15:46):** Sean approved the pattern (Q052 A, D030). The other 19 converted in four parallel groups and committed (433d2c4, abb392e, a26944d, 8008116); README calls updated (48c104d). Full suite hidden: 24 scripts, 564 sections, 3.0 min, all pass after the README fix. All 7 menu demos played and stepped hidden with no error, print or warning. plotTraces has no FigNum= (three figure numbers; Q053). Old IDs changed: fcn_plotRoad_plotLL:badLLdata, fcn_plotRoad_plotTraces:unknownCoordinateType, fcn_plotRoad_animateHandlesOnOff:badXYdata; too few inputs now MATLAB:minrhs.
- **Next:** Sean merges MRG5 (pull request from claude/2026-12-17-after-merge13), then makes the release with the notes Claude posts.
- **Sean's part:** the merge and release.
- **Duration:** Sean 15 min
- **Can start:** now
- **As of:** 2026-12-17 15:46
- **ID:** W025

### #2 PlotRoad has a general "drive on a map" plot and animation that VDClass can call
*VDClass asked (request REQ_VDClass_W097, 2026-12-12) that PlotRoad take over the general part of its new function fcn_VD_plotDriveOnMap: a trace colored by a value with a panel below, a camera that follows a vehicle outline over a satellite map, saved as PNG or GIF, also hidden. The request reports that Sean chose this in VDClass (its Q145 A) and asks PlotRoad to confirm with Sean. Not urgent: VDClass uses its own copy until a PlotRoad release has it.*
*Sean, 2026-12-17 12:53 (status Waiting to Next): "This may evolve into several functions. The one shared by VDClass is a good one. Other functions that would be nice would be: * an XY to LLA converter for vehicle body lines, so that when we plot a vehicle in geoplots, there's lines on the map that outline the vehicle correctly. This is tricky because LLA is not globally cartesian nor scale-preserving across large translations on Earth, so this conversion is just a local approximation. * A plotting toolset that allows fixed-magnification calls to geoplot using offline stored satellite libraries along a known travel route * A confirmation tool that compares different data sources - OSM, satellite, and field-measured data - to confirm a road centerline, lane location, etc. as shown on the map matches likely location. * A tool to extract image in geoplot of a driving area and use it to background - with correct scaling and position - the XY plot of the same area. And if this works, perhaps even two more subtools: ** use close-ups of the geoplot images to infer lane markings that can be used to place lane-lines correctly in the XY plots. As well, texturize the road surface of a travel road so that cracks/markings/etc. of XYZ road match, visually, the real road. ** use the geoplot images as a low-res overlay atop a low-res mesh of the environment, so that near-road features (hills, mountains) "look" right. (many of these functions will evolve over time, and thus this would be a significant feature addition to the toolset). NOTE: these functions would span multiple Cards, after we sort get the first "drive on a map" functionality added. Each Card would be a new release."*
- **Status:** Next
- **Goal:** request from VDClass
- **What:** a new PlotRoad function (name and inputs PlotRoad's choice) with VDClass's general map drawing, without any VDClass dependency (vehicle sizes, reference line, credit text and units become plain inputs).
- **Why:** the drawing is general road plotting, which belongs in PlotRoad; VDClass then keeps a short wrapper.
- **How:** read VDClass's working copy and its test, port the general part as a new fcn_plotRoad_ function with its own test script, keep VDClass's colorbar fix (its bug B012: a colorbar beside geographic axes makes a moving map jump unless its position is fixed); ship it in a release.
- **Then:** VDClass replaces its function with a call to PlotRoad's after the release; Claude writes Done in the receipt with the release name. Then Sean's further map tools, each its own card and release (made after this first function lands).
- **Next by:** Sean
- **Next:** after card #1's release: Sean approves reading `C:\Users\snb10\Desktop\Claude\Project_VDClass\scratch\repro_W097\` (not on this repo's approved-folder list; Claude has not opened it). Sean's Next status counts as the confirmation that PlotRoad takes this on.
- **Sean's part:** Light: one folder approval; later a look at the new function's pictures.
- **Duration:** Claude 4 h, Sean 20 min
- **Can start:** after card #1's release
- **Waits on:** card #1 (release first, Sean 12:53) and the folder approval.
- **As of:** 2026-12-17 13:04
- **ID:** W021

### #3 Demo 7 closes without hanging MATLAB, and the Play button never goes blank
*Two on-screen bugs Sean found in T005b and confirmed in T005c (2026-12-17 06:09): B007, demo 7 hangs MATLAB at its end, and B006, the Play button turns blank white after a click (seen in demo 4). One fix each was tried and did not work; neither shows in Claude's hidden runs. Moved to someday so the branch could be merged (D024).*
- **Status:** Someday
- **Goal:** G2
- **What:** find and fix the causes of B007 and B006 (details and what was tried: Bugs, B006 and B007).
- **Why:** a demo that hangs MATLAB, or a main button that vanishes, is what a new student meets first.
- **How:** both need a visible MATLAB: with Sean's OK, a run of demo 7 and demo 4 on screen with timing printed (which call blocks; whether the button's CData is still set when it shows white). A quick way round B007 meanwhile: `flagReplayOnMap = false` in demo 7 (the replay in meters), not yet tried on screen.
- **Then:** the fixes go to Templates too (card #5).
- **Next by:** Sean
- **Next:** Sean decides when to look at it, and whether Claude may run demos visibly on his screen for it.
- **Sean's part:** Heavy: on-screen runs and reports.
- **Duration:** Claude 2 h, Sean 30 min
- **Can start:** someday
- **As of:** 2026-12-17 06:09
- **ID:** W028

### #4 DebugTools' release check stops warning about dependencies PlotRoad does not have
*The release test (2026-12-17 06:38) warned about dependencies.json: it counted other repos' function prefixes found only in comments and revision histories, and said GPSClass is never called, though PlotRoad uses it through its class `GPS(...)`. A false alarm in DebugTools' check, not a PlotRoad problem. Request REQ_PlotRoad_W030 sent to DebugTools 2026-12-17 12:02 (Sean's Q049 A).*
- **Status:** Blocked
- **Goal:** G3
- **What:** DebugTools' check skips comments when looking for other repos' prefixes, and counts a library's class (GPSClass's `GPS`) as a use.
- **Why:** a warning that is always wrong teaches everyone to ignore it, and every IVSG repo runs this check.
- **How:** change request through the shared requests folder (skill change-requests), with the warning text and every line it matched.
- **Then:** when DebugTools' receipt says Done, rerun the release check on its new release.
- **Next by:** DebugTools
- **Next:** DebugTools' session takes the request.
- **Sean's part:** Unattended: nothing here.
- **Duration:** Claude 5 min to check the receipt
- **Can start:** after DebugTools' receipt
- **Waits on:** DebugTools (REQ_PlotRoad_W030).
- **As of:** 2026-12-17 12:05
- **ID:** W030

### #5 The Templates demo tools stop on Close, open demos beside the menu, and number panels as the navigator does
*Sean found problems in the v1.6 demo tools (bugs B004, B005, B006, B007, 2026-12-17); PlotRoad fixed its copies. Requests sent to Templates: REQ_PlotRoad_W026 (04:12, Q045 A: labels, the menu's Close, placement) and REQ_PlotRoad_W027 (05:48: panel tiles, the Play button's redraw); W027 is tracked on this card too. Sean, 12:53: "Need to send this to Templates agent now, if not already done." Checked 13:04: both requests are in the Templates mailbox (sent), with no receipt yet; no Templates session was open to ring (Sean, 13:02: "Templates is closed"), so its next session start lists them.*
- **Status:** Blocked
- **Goal:** G3
- **What:** Templates makes the same fixes in its demo menu, navigator, tests, demo rules and example demos, in a release.
- **Why:** every repo copying the template would otherwise get demos that cannot be stopped and labels that disagree with the navigator.
- **How:** change request through the shared requests folder (skill change-requests).
- **Then:** when the receipt says Done, check the release; PlotRoad's copies then match the template again.
- **Next by:** Templates
- **Next:** Templates' session takes the request.
- **Sean's part:** Unattended: nothing here.
- **Duration:** Claude 5 min to check the receipt
- **Can start:** after Templates' receipt
- **Waits on:** Templates (REQ_PlotRoad_W026, REQ_PlotRoad_W027).
- **As of:** 2026-12-17 05:48
- **ID:** W026

### #6 The Templates navigator clears map-axes tiles too, as PlotRoad's copy does
*PlotRoad's copy of the demo navigator deletes leftover map axes (geoaxes) between steps; the template's own copy deletes only Cartesian axes (Sean's Q033 A). Request REQ_PlotRoad_W024 sent to Templates 2026-12-17 02:16. Sean, 12:53: "Need to send this to Templates agent now, if not already done." Checked 13:04: in the Templates mailbox, no receipt yet; its next session start lists it.*
- **Status:** Blocked
- **Goal:** G3
- **What:** the Templates repo adds the same two-line change and test to `fcn_Templates_demoPanels`.
- **Why:** later copies into other repos would otherwise lose PlotRoad's fix, and the copies would differ.
- **How:** change request through the shared requests folder (skill change-requests).
- **Then:** when Templates' receipt says Done, check the release; PlotRoad's copy then matches the template again.
- **Next by:** Templates
- **Next:** Templates' session takes the request.
- **Sean's part:** Unattended: nothing here.
- **Duration:** Claude 5 min to check the receipt
- **Can start:** after Templates' receipt
- **Waits on:** Templates (REQ_PlotRoad_W024).
- **As of:** 2026-12-17 02:16
- **ID:** W024

## Someday (kit-wide, listed for sight only)
- SD010 (Sean heavy) rename plotRoad → PlotRoad, SD011 Name=Value both-form functions (kit's someday list; listed here for sight only)

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
- Q053 (asked 2026-12-17 15:46, card #1 W025) fcn_plotRoad_plotTraces takes three figure numbers (LLA, ENU, STH), so it has no FigNum= option, against matlab-ivsg-style MUST 3 ("options.FigNum = [] last"). (A) Record an exception for it in Documents/Claude/style_exceptions.md; (B) add three options (LLAFigNum=, ENUFigNum=, STHFigNum=) in a later W-item; (C) leave it unrecorded.
- Q054 (asked 2026-12-17 15:46, bug B008) fcn_plotRoad_plotLL(LLdata) with data and no figure number stops with an error (figure([])). What should it do? (A) Plot nothing, as other PlotRoad functions do with no figure number; (B) open a new figure, as it does with no inputs; (C) leave it as it is.
*Self-contained: files, items, options (recommended first), what each leads to.*
- Q011 (asked 2026-12-09 while Sean was away; Claude went ahead on A) fcn_plotRoad_plotTraces.m: when no figure number is given, it plots the trace in latitude-longitude into figure 678532 (review A6). Should that stay? (A) *Recommended, applied for now:* keep it; DEMO case 10001 and users rely on "plot without naming a figure". (B) Plot nothing unless a figure number is given, like the other functions; changes what users see, so every caller must be listed first. Fast mode (-1) no longer plots either way.
- Q025 (asked 2026-12-15, at the change to cards) The work queue's three goals are Claude's drafts, marked (draft): G1 every PlotRoad function does what its header says, in normal and fast mode, and a test shows it; G2 a new IVSG student can learn PlotRoad from its demo menu and README alone; G3 other IVSG repos install a current PlotRoad release on the current IVSG template. (A) *Recommended:* keep all three as written; the (draft) marks come off. (B) Sean rewords, adds or drops goals; each card's Goal field follows.
- Q027 (asked 2026-12-15 00:57) Bug B001 (hidden test figures showed on Sean's screen) was fixed with `-noFigureWindows`, and the full rerun on 2026-12-09 passed 20 of 20. Close it? (A) *Recommended:* close it; no window was reported since. (B) Keep it open; Sean saw a window during or after that rerun.


### Tests to run
*T-step ranges and the design file they are in.*
- T003 (the three README pictures: the rings GIF, the two head-and-tail pictures) passed 2026-12-17 07:01 (Sean: "T003 is pass. All are clear").
- T005 (owner runs of template v1.6: T005 03:43, T005b 04:57, T005c 06:09) closed 2026-12-17 06:09 (D024): the install works; B004 and B005 fixed; B006 and B007 moved to someday (W028).
- T004 (the panel demos on screen) passed 2026-12-17 03:00 (D020).
- T001 (MD1 look and pace) passed 2026-12-10 15:47.

## Bugs (open)
- B008 fcn_plotRoad_plotLL(LLdata), with data and no figure number, stops with an error (found 2026-12-17 15:32 by the W025 conversion, G2; was there before W025).
  - Repro: fcn_plotRoad_plotLL([40.86 -77.83; 40.87 -77.84]) (one input, data given).
  - Expected: as the other PlotRoad functions, no figure number means no plot (or, as this function does with no inputs, a new figure); not an error.
  - Actual: flag_do_plots is 1 and figNum stays [], so figure([]) errors. Seen in the code at cff5042 (Claude read it); the converted function keeps it on purpose (D029, identical behaviour for old calls).
  - Fix: not started; for Sean to choose what no figure number should do.
*Full B-items are kept here until closed (skill debugging).*
- B007 Demo 7 locks MATLAB at its end (Sean, T005b, 2026-12-17 04:57: "The entire demo screen seems to lock at the end of Demo 7. Have a very hard time closing this demo down - seems to cause MATLAB to freeze for quite a while, even when trying to bypass Demo 7 and shutting down the main menu GUI.")
  - Repro: on screen only (a hidden run draws no window): run demo 7 through its replay (panel 7).
  - Cause (likely, from the code; not seen by Claude): each of the replay's 58 frames made a new satellite map (geoaxes and basemap); on screen each loads its images, which can keep MATLAB busy long after.
  - Fix (Q047 C, D023): fcn_plotRoad_demoPanels keeps axes tagged 'demoPanels_panelTile' between a panel's steps; demo 7's replay makes its map once and redraws only the dots. Guard: script_test_fcn_plotRoad_demoPanels TEST 20016; hidden check: one map tile, median step 143 ms (was 195–267).
  - T005c (Sean, 06:09): "Demo 7 is still hanging up". Not fixed; moved to someday (W028, D024). The cause is not the map made per frame alone.
- B006 The Play button turns blank white after a click, seen in demo 4 (Sean, T005b, 2026-12-17 04:57: "the play button becomes white if I click it from play/pause or pause/play ... a redraw sometimes returns the button visibility")
  - Repro: on screen only; demo 4, click Play/Pause.
  - Cause: not found. Neither demo 4 nor plotTraceXY touches the controls; the icon is a fixed RGB image. Guess: a Windows repaint glitch when the image changes while the button is pressed.
  - Fix tried (Q046 A, D023): the icon is changed only when it must change, then the button is redrawn (drawnow).
  - T005c (Sean, 06:09): "white button still not fixed". Moved to someday (W028, D024).
- B005 (CLOSED 2026-12-17 06:09, D024: fixed in 99dc301, not reported again in T005b or T005c) The demo menu cannot stop running demos (Sean, 2026-12-17 04:06: "every time I try to close an individual demo's figure, it auto-advances into the next one, locking me out of the ability to stop anything ... The main demo's Quit "X" should always be active, even when demo scripts are running."; 04:08: "I can close the main demo screen and it leaves the subscreen figures open ... it allows each demo figure to be plotted on top of the main demo panel, and so there's no way to get to the main demo panel")
  - Repro: script_demo_plotRoad, Play all; close a demo's figure: the next demo starts; the menu's Close is greyed out; the menu window's own × leaves the demo open; each demo opens over the menu.
  - Expected: the menu's Close (q, Escape, and its window's ×) works while a demo runs: it ends the running demo and Play all, and closes the menu; demo figures open beside the menu, not over it.
  - Actual (from the code, fcn_plotRoad_demoMenu, copied from Templates v1.6): while a demo runs, render() sets Close, Play all and Start over to Enable 'off'; Play all runs each demo in a loop that reads no stop request; the menu's window has no close handler; fcn_plotRoad_demoPanels opens each new figure at MATLAB's default place, which the menu also uses.
  - Reproduced: script_test_fcn_plotRoad_demoMenu TEST 20007 (expects Close on) failed at 04:10; new TEST 20010 (Close pressed during Play all).
  - Fixed 2026-12-17: fcn_plotRoad_demoMenu (Close always on; Close, q, Escape or the window's x during a demo closes that demo, stops Play all and closes the menu; the menu's figure on groot while open) and fcn_plotRoad_demoPanels (a demo run from the menu opens beside it). Guard: TEST 20007, 20010, 20011, 20012 pass. Closes when Sean's retest (T005b) shows it on screen. Sent to Templates (W026).
- B004 (CLOSED 2026-12-17 06:09, D024: fixed in 99dc301, not reported again in T005b or T005c) The panel demos' narration says "Step k" where the navigator says "Panel k+2" (Sean, T005, 2026-12-17 03:51: "It is in panel 6 of 7 of demo 2 The title is referring to step 4, which doesn't agree with the panel number.")
  - Repro: run script_demo_plotRoad_points3D; go to panel 6 of 7.
  - Expected: the narration's label matches the navigator's "Panel 6 of 7"; "step" means only a step within a panel.
  - Actual: the narration starts "Step 4:". Cause: the demos (and the template's rule, demo script v2.0) label panels Goal, Setup, Step 1..k, Summary, so Step k sits on panel k+2. Same in all seven demos (screenshots: demo 2 panel 6, demo 3 panel 3).
  - Fix (Q044 A, D022): every narration line starts "Panel n:" with the navigator's number, "(goal)", "(setup)", "(summary)" added to the first, second and last. Template change request W026 (Q045 A).
  - Fixed 2026-12-17 in all seven demos (51 labels, by script, checked against each demo's panel count). Guard: Claude's hidden demo check asserts each panel's narration starts with "Panel <n>" (claudeRun_W023_checkDemos; all seven pass). Closes with Sean's retest (T005b).
- B001 Claude's hidden test run showed figures on Sean's screen (Sean, 2026-12-08 16:17: "Test plots are bleeding through into user visibility.")
  - Repro: `matlab -batch "claudeRun_plotRoadTests" -sd "<Project_PlotRoad>\scratch"`; the runner sets `DefaultFigureVisible` 'off', then runs the 20 test scripts.
  - Expected: no window on Sean's screen.
  - Actual: figures appeared. Cause (from reading the code): the functions call `figure(figNum)` on a figure that already exists (a test plots twice into one number), and `figure(n)` on a hidden figure makes it visible (skill matlab-from-claude §5). So `DefaultFigureVisible` cannot keep IVSG tests hidden.
  - Done: run stopped (it had already finished at 16:17); its MATLAB processes exited. The three animate tests that failed with "Invalid or deleted object" may have failed because windows were closed during the run (a guess; rerun after the fix).
  - Fixed (D010): the test MATLAB is started with `-noFigureWindows`; Sean saw no window in a 5-second check (Q010b A). Kit request REQ_PlotRoad_W015 (W015). Full rerun 2026-12-09 00:59–01:03: 20 of 20 passed (testResults_2026-12-09_0103.txt), so the three animate failures came from windows closed mid-run. Closes unless Sean saw a window during that rerun.

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- L001 (Sean, 2026-12-08 15:21) "Please use GitHub desktop as staging area. It's easiest to see changes for me." Context: Claude had committed and pushed W001 from the command line, so the files never showed in GitHub Desktop's Changes tab and Sean could not find them. → proposed layer: skill (git-workflow: in branch mode, leave changes uncommitted for the owner to see and commit in GitHub Desktop), D003, Q002. Superseded 15:28 by D006 (Sean: "No, please use branch mode. Claude commits and pushes only to branches."); what remains for the kit is the wording: a merge request says where Claude's committed files are seen (W003 item 2).
- L002 (Sean, 2026-12-08 15:29) "The comment about GitHub desktop is that it's the app that I'm using, not to set a mode. The prior commit by PlotRoad went through a git command, bypassing GitHub desktop. Please do not bypass GitHub." Commits 18da2f7 and 6b0cb7f were both made with the git on Claude's shell path. How to follow it: Q004 A → D007 (GitHub Desktop's own git.exe for every git command). → proposed layer: skill (git-workflow)
- L003 (Sean, 2026-12-08 16:08) "In priority list, after each box and before the W item listing, please indicate if the item can be run offline, with little input from Sean, or significant Sean input. For example (box) (Offline) WNNN <description>" Done here as (Offline) / (Light Sean) / (Heavy Sean), key under the Priorities heading. → proposed layer: global (Docs and state, "The priorities list") and the kit's work_queue template
- L004 (Sean, 2026-12-10 14:11) "Please set up a project rule to echo merge messages into copy-paste text boxes in the chat. I thought that was in the Kit rules, but maybe not?" Context: the kit rule exists (global CLAUDE.md, Git: every commit or merge request comes with ONE copy/paste box), but Claude's 2:10 PM merge reminder only pointed back to the 2:01 AM box and the PASTE_THIS file. Done here as a line in CLAUDE.md, Conventions: every later request or reminder repeats the whole box. → proposed layer: global (Git: "every request, reminder or repeat")
- L005 (Sean, 2026-12-10 14:14) "Whenever doing merges, Sean prefers that there be no changes open. It's too easy to make a mistake with uncommitted changes." Context: Data/SampleCV2XData.mat, re-saved by a test (W016), was the one open change at merge time; Claude copied it to Project_PlotRoad\scratch\W016_SampleCV2XData_testResaved_2026-12-10.mat and Sean discarded it. Done here as a line in CLAUDE.md, Conventions. → proposed layer: global (Git: before any merge request, the working tree is clean)
- L006 (Sean, 2026-12-11 02:52) "Please run all W items that would not require Sean's input. If a question, permission, or other blocking item arises, please switch to a different W. The goal is to finish as many items as possible in unattended mode, as Sean will be away." Done here: the (Unattended) items were run in priority order on one branch; nothing blocked. → proposed layer: global (Time, "When idle, keep working on the queue": when a question or permission blocks an item while the user is away, record it and switch to the next unattended item)
- L007 (Sean, 2026-12-15 00:48) "Commit as skill git-workflow section 1 says: check the branch is a claude/ branch, write the message to your commits folder's PASTE_THIS file, then git commit -F <that file>. Never -m." Context: during the handoff Claude tried `git commit -m …` for the card conversion; Sean refused the prompt, nothing was committed, and the commit was then made with `-F` from the PASTE_THIS file (a38cb49). The rule already exists (git-workflow §1); the slip was not reading it again before a quick records commit. → proposed layer: skill (git-workflow §1: say "never -m" in so many words) and the kit's settings (a deny rule for `git commit -m` would stop the slip before the prompt)
- L008 (Sean, 2026-12-17 12:00) "Instead of referring to W items, can Claude - when possible - use card numbering in to-do list questions such as Q048? Please make this an L item here." Context: Q048 named its choices by W-ID (W029, W030) with the card number only in brackets, and listed only cards #2 and #3, so Sean could not see where card #1 stood. How to follow it: a question about to-do items names each by its card number and title first ("card #2, hidden test runs skip the animation pauses"), the W-ID only after it, and says where every card above the ones asked about stands. → proposed layer: skill (session-handoff cards.md: how questions refer to cards) and the global rules (Questions from Claude)

## Item notes
*The old priorities list's text, kept unchanged when it became cards on 2026-12-15 (cards.md §4).*
- (old "Now" section) Unattended batch (Sean, 2026-12-11 02:52) on claude/2026-12-11-unattended: W016, W009 (with B003), W011, W010 — done when: pushed, Sean has looked at T003 and merged it
- W017 (Sean heavy) A demo menu for script_demo_plotRoad (Sean, 2026-12-10 15:24), template v1.4 menu, demos in DemoScripts/ told in assertion-evidence style, one Documents/Documentation_PlotRoad_Demo<Name>.md each with a picture per step — done when: MD1 to MD7 are in the menu and the 25 example sections have moved into them (Q014 A) — links: D011, D012, B002
  - Done 2026-12-10: the menu; MD1 script_demo_plotRoad_pointsXY (T001 passed); its doc. Then (16:12 "Start MD2 to MD7"): MD2 points3D, MD3 maps, MD4 traces, MD5 lanes, MD6 animation, MD7 testTrackDrive, each with its doc and step pictures (map demos as JPEG); menu list of 7; the 25 example sections removed (Q014 A). Hidden test Project_PlotRoad\scratch\claudeRun_W017_testDemos.m: ALL CASES PASSED (each demo runs, prints nothing, saves its step pictures, leaves one figure).
  - Merged 2026-12-10 (pull request #6, 00ce7cc), after Sean's answers Q017, Q018, Q020, Q021, Q023 (D013 to D015). Then Sean's idea (17:02): demo 3 shows all the named regions; prototype, then Q024 A (D016): step 5 tours the 8 regions, new step 6 shows an overview and one panel each. Merged by Sean 2026-12-11 (pull request #7, origin/main 94097f9).
  - Left: T002 (now on main); the design notes (Project_PlotRoad\scratch\Documentation_PlotRoad_demoMenu_DRAFT.md) are now covered by the 7 docs, so they stay in scratch as history.
  - Held: an LLA last step for MD1 (Sean's T001 note); MD3 and MD7 now show the same kind of data on a map, so it may not be needed.
- W020 (Sean light) Keep the README check as a test in the repo: every function has a README section, its FORMAT line matches the header, every image exists (today a scratch script, Project_PlotRoad\scratch\claudeRun_W010_checkReadme.m; review section 7 item 4, "later: a test that compares them") — done when: the check lives in the repo and runs with the test suite; where it lives is Sean's call (Q at that time)
- W012 (Sean light) Template migration v1.2 → v1.4, T1–T4 (review section 2; skill repo-migration: Sean approves the change list and runs the owner test) — done when: dependencies.json, version lines, bootstrap v1.3, test section names, all tests pass
- W013 (Sean light) Release: run fcn_DebugTools_testRepoForRelease (hours, unattended), README release notes, then Sean makes the GitHub release — done when: Sean has made the release
- W014 (Sean heavy) plotHeadTailXY/LL: make figNum optional and last, like every other function (review A3, interface change) — done when: every caller in this and other repos listed and moved

## Done (last two weeks)
*Finished items, newest first.*
- 2026-12-17 13:04 W014 (was card #1; Sean 12:53: "This is fast and very minor. Let's just finish it and move on.") plotHeadTailXY and plotHeadTailLL take figNum last, `(data, (plotFormat), (figNum))`; the old order still works (both-form, KIT-D031), so no caller in any repo has to change and no cross-repo search was needed. Callers here (plotTraceXY, plotTraceLL) and the README use the new order. TEST 20004/20006 (XY) and 20005/20007 (LL): both orders draw the same 4 marks; no figNum plots nothing. 6 affected test scripts pass hidden, README check included. Merged by Sean 13:22, pull request #13 (origin/main 61f5508).
- 2026-12-17 12:37 W022 (was card #1; Sean's DONE EDITING 12:35) The review document lists A14–A21 and B003, each with its fix, test case and commit, and says where A1–A13 stand (all fixed except A3's interface change, W014, and A6's default plot, Q011). Taken from the commit messages of pull requests #5 and #8.
- 2026-12-17 12:28 W020 (was card #1) The README check runs as a test in Functions: fcn_plotRoad_checkReadme and script_test_fcn_plotRoad_checkReadme, with the README fixes of 09:13 and the animation pause change (W029). Merged by Sean, pull request #12 (origin/main 4bad08c). Goal G2 met.
- 2026-12-17 12:05 W029 (was card #2; Sean's Q049 A) The three animation test scripts pause only when MATLAB's desktop is open (`pause(0.02*usejava('desktop'))`, 39 lines), on branch claude/2026-12-17-after-release. Hidden, measured with claudeRun_W013_suiteTiming: animateHandlesDataSlide 62.9 to 32.8 s, animateHandlesOnOff 60.8 to 17.1 s, animatePlot 45.6 to 49.2 s (unchanged: its time is drawing frames and saving GIFs, not pauses); the whole suite about 3.9 to 3.0 min; every section passes. Not done: fewer frames in the TEST cases (animatePlot is now the slowest script). On Sean's desktop the pauses still run as before.
- 2026-12-17 07:01 T003 passed (Sean: "T003 is pass. All are clear"): the rings GIF (fcn_plotRoad_animateHandlesOnOff.gif, 1.7 MB) and the head-and-tail pictures (plotHeadTailXY, plotHeadTailLL) stay as they are. W010's README work is fully closed.
- 2026-12-17 06:51 W013 Release PlotRoad_v2026_12_17 made by Sean (tag on origin/main 4601fbc, pull request #11), from Claude's notes. Release test passed hidden 06:34–06:38 (23 of 23 test scripts, 3.8 min; log Project_PlotRoad\scratch\W013_releaseTest_2026-12-17_0634.txt). Known problems named in the notes: B006, B007 (card #8). Goal G3's "Done when" (a release on template v1.6) is met.
- 2026-12-17 06:13 W012 (PlotRoad on IVSG template v1.6) merged by Sean with the panel demos (pull request #10, origin/main 3b3b9e1; checked: main's script_demo_plotRoad.m has the IVSG BOOTSTRAP v1.6 block and the release line v1.6). Branch claude/2026-12-15-template-migration is done.
- 2026-12-17 06:09 T005 (Sean's owner runs of template v1.6: T005, T005b, T005c) closed (D024): the install worked; bugs B004 and B005, found in the first run and fixed (99dc301), were not reported again, so they close; B006 and B007 moved to someday (card #10, W028). Sean's T005b notes on demos 2, 3 and 7 were done (efe5bd4).
- 2026-12-17 03:00 W023 (the menu and all seven demos as panel demos, template v1.6), T004 (Sean's on-screen review: "New demo format looks fine"; each panel's point is plain, may be refined later) and W017 (the demo-menu task) closed (D020). Built on branch claude/2026-12-15-template-migration (29efee1, 193a4ee, d5c8f3a, 90a2bea); not yet merged: the template migration (card #1) joins the same pull request.
- 2026-12-17 Q036 A (D019): the 44 unused old demo step pictures removed with git rm (90a2bea, branch claude/2026-12-15-template-migration).
- 2026-12-17 T002 (Sean's look at the old step-by-step demos 2 to 7) replaced by T004: the demos it reviewed were rebuilt as panel demos (W023), and T004 reviews all seven. Its card came off; nothing was answered under it.
- 2026-12-17 B002 (a key press at MD1's end did not close the figure) closed as superseded: the code it concerned (fcn_INTERNAL_waitForUser) is gone from every demo; the panel demos end with the navigator's Close button, q or Escape, tested in script_test_fcn_plotRoad_demoPanels (TEST 20010, passed 2026-12-17). Sean's T004 run shows it on screen.
- 2026-12-17 W023 built (it stayed open for Sean's T004 until 03:00): figure menu and all seven demos as panel demos, explanation files and last-panel pictures (29efee1, 193a4ee, d5c8f3a); full suite 23 of 23 passed. Change request REQ_PlotRoad_W024 to Templates (its own card, W024).
- 2026-12-15 The priorities list became cards (kit W084), on claude/2026-12-15-handoff (a38cb49): 7 open items → 7 cards, SD010 kept in its own Someday section, old texts under Item notes. Goals G1–G3 are drafts for Sean (Q025).
- 2026-12-15 Unattended batch merged by Sean (pull request #8, origin/main 9d64856): W009, W010, W011, W016, B003. T003 (the README pictures' look) was not answered with the merge, so it stays open as card #3.
- 2026-12-15 Request REQ_VDClass_W097 taken as W021 (card #7); receipt RCPT_PlotRoad_for_VDClass_W097 written to VDClass's mailbox (Taken, waiting on Sean's confirmation).
- 2026-12-11 W010 README fixes R1–R10 (review section 6), on claude/2026-12-11-unattended: R1 sections for plotHeadTailXY/LL with new pictures (from their tests' DEMO 10001); R2 the missing fcn_plotRoad_animateHandlesOnOff.gif made from its test case 20002 (one steady 40-step cycle, 1.6 MB; animateHandlesDataSlide.gif was already there); R3 plotLLCircle name; R4 FORMAT outputs; R5 figNum/zoomLevel names; R6 caption; R7 table-of-contents links; R8 the in-progress release entry; R9 `./Images/` paths; R10 typos. Also: the demo menu (Installation step 4, DemoScripts folder, Usage), and the two head-and-tail headers' one-line purpose and DEPENDENCIES. Check: claudeRun_W010_checkReadme, 20 functions and 28 images, 0 problems. Sean's look: T003.
- 2026-12-11 W011 Header fixes H1–H9 (review section 3), on claude/2026-12-11-unattended: H1, H5, H6, H9 and H8's two files were already fixed by W007/W008; fixed H2 (calcLaneBoundaries DEPENDENCIES), H3 (animatePlot: 3rd input and output named h_animatedPlot), H4 (plotLLI FORMAT LLIdata), H7 (plotLLCircle FORMAT LLcenter), and the same "cyan" comment as H8 in plotTraceXY and plotTraceLL. DEPENDENCIES of animatePlot, plotLLI and plotLLCircle now list the functions they call (they named plotXY, which only animatePlot calls).
- 2026-12-11 W009 Missing test sections X1–X6, on claude/2026-12-11-unattended (5bf174f): X2, X3 and four of X1's ten scripts were already done by W007/W008; added FAST cases 80001/80002 to the other six (animateHandlesDataSlide, animateHandlesOnOff, animatePlot, plotLLCircle, plotTraceLL, plotTraceXY), fail-condition cases to plotTraces, plotTraceXY and plotLL (X4, X6), handle count and type checks for cell input (X5; the `nan` array holds working handles). All 20 scripts have the five sections.
- 2026-12-11 B003 plotTraceXY and plotTraceLL stopped with an error in fast mode (found by Claude 03:04 while adding W009's FAST cases; not in the review). Repro: `fcn_plotRoad_plotTraceXY(cellArray, [], 0, -1)`. Actual: "Single input must be an existing figure handle…" at `figure(-1)`. **Cause:** in fast mode the figure-number parsing still ran and `flag_do_plots` stayed 1. **Fix:** fcn_plotRoad_plotTraceXY.m, fcn_plotRoad_plotTraceLL.m: fast mode sets `flag_do_plots = 0` and skips the parsing, as plotLL does (A9). **Guard:** FAST case 80002 in both test scripts (failed before, passes after). No new rule needed. (5bf174f)
- 2026-12-11 W016 The lane-boundary test no longer re-saves Data/SampleCV2XData.mat: test case 20001 checks that the committed file holds the same values as its array (checked identical, 1149 × 2, NaNs alike) and never writes into Data/ (b8e91e0).
- 2026-12-11 W019 closed: the Templates receipt says Done; checked in the Templates repo's DemoScripts\script_demo_Templates_findHalfway.m (the figure closes after the key press). B002 still closes on Sean's next run of MD1 (T002).
- 2026-12-11 Kit requests answered: receipts RCPT_PlotRoad_for__Kit_W078 (Done: no such rule here) and RCPT_PlotRoad_for__Kit_W064 (survey answers) in the kit's mailbox.
- 2026-12-11 On main after merge #7: CLAUDE.local.md and Documents/Claude/permission_requests.tsv were staged as new though git-ignored (never committed anywhere); unstaged with `git rm --cached -f`, both kept on disk.
- 2026-12-11 W017's demo 3 region tour and grid merged by Sean (pull request #7, 94097f9).
- 2026-12-10 W018 closed: project code PLTRD merged by Sean (pull request #6, origin/main 00ce7cc); the kit's receipt says Done (a7122e8).
- 2026-12-10 W002, W007, W008 merged by Sean (pull request #5, squash, origin/main ebef08e). A14–A21 still wait for Sean's DONE EDITING on Documents/Documentation_PlotRoad_review_2026-12-08.md (they are listed in commit history: 7a833f1, 1d2da6d).
- 2026-12-10 15:35 W015 closed: the kit's Done receipt checked in the installed global CLAUDE.md ("Running code" line has `-noFigureWindows`).
- 2026-12-09 02:01 W003, W004, W005 closed: the kit's Done receipts checked in the installed files (git-workflow SKILL.md has "Files changed tab" and "where the repo has one"; user settings.json denies `git push * --force*` in both forms). Kit commit d648959.
- 2026-12-08 W006 Review all PlotRoad code, tests and README: Documents/Documentation_PlotRoad_review_2026-12-08.md — links: Q005
- 2026-12-08 W001 Commit the kit setup files on a claude/ branch: 18da2f7, merged by Sean (origin/main 0a2786f) — links: Q001, D002
- 2026-12-08 Project set up from Claude_BrennanStarterKit (core, matlab).
