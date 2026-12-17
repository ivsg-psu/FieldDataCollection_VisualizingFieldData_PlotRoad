# Work queue: PlotRoad
Next IDs: Q037 · S001 · W025 · D019 · T005 · B004 · L008 · R001
<!-- Kit v0.9. Read at session start by the startup hook, so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. Priorities are cards (skill session-handoff, cards.md; converted 2026-12-15). -->

## Goals
- **G1 (draft) Every PlotRoad function does what its header says, in normal and fast mode, and a test shows it.** Done when: the full release test (`fcn_DebugTools_testRepoForRelease`) passes.
- **G2 (draft) A new IVSG student can learn PlotRoad from its demo menu and README alone.** Done when: Sean has reviewed every menu demo, and a test checks the README against the code.
- **G3 (draft) Other IVSG repos install a current PlotRoad release on the current IVSG template.** Done when: a GitHub release built on template v1.4 exists.

## Names
- **Menu demos (MD1–MD7)**: the seven step-by-step demos in `DemoScripts/` that `script_demo_plotRoad` offers in a menu; each has a guide `Documents/Documentation_PlotRoad_Demo<Name>.md`.
- **T-step**: a check only Sean can do (judging look, pace, clarity); listed under "Tests to run".
- **The review**: `Documents/Documentation_PlotRoad_review_2026-12-08.md`, Claude's review of all code, tests and README; its IDs (A = argument bugs, H = headers, X = tests, R = README, T = template) are cited below.
- **Fast mode**: calling a function with figure number -1: no input checks, no plot, fastest run.
- **Template v1.4**: the IVSG MATLAB repo layout (Errata_MATLAB_Templates repo) that the migration card aims at; PlotRoad is on v1.2. The Templates repo is now at v1.6 (release Templates_2026_12_16).
- **Panel demos (template v1.6)**: each demo is a list of panels played in one figure by a navigator with play / pause / step / next-panel buttons (`fcn_Templates_demoPanels`), chosen from a figure menu (`fcn_Templates_demoMenu`); each has an explanation file `Documentation_<Repo>_DemoExplanation_<topic>.md`. Rules: the Templates repo's `Documents/Documentation_Templates_DemoScripts.md`.

## Priorities
*As of: 2026-12-17 02:43*

### #1 PlotRoad's menu and all seven demos play as panel demos, the template v1.6 way
*Sean set this as the first goal on 2026-12-17 01:49 and approved the plan (Q031 A, Q032 A, Q035 A). Built unattended the same night: the figure menu and all seven demos play as panels, each with its explanation file and last-panel picture; Claude's hidden checks pass. Left: Sean's on-screen review (T004) and whether the 44 old step pictures go (Q036).*
- **Status:** Waiting
- **Goal:** G2
- **What:** copy the template's three demo functions into PlotRoad (renamed `fcn_plotRoad_demoPanels`, `_demoMenu`, `_demoIcon`, with tests); convert pointsXY first as a spike; replace the menu in `script_demo_plotRoad.m`; convert the other six demos; rename and rewrite each guide as `Documentation_PlotRoad_DemoExplanation_<topic>.md` with a last-panel picture (Q034 A).
- **Why:** the new navigator lets a student pause, step back and jump, which the old timed `pause` demos cannot; every IVSG repo is moving to it.
- **How:** follow the Templates repo's `Documentation_Templates_DemoScripts.md`; PlotRoad's copy of the navigator also clears map axes (`geoaxes`) left by a step (Q033 A), and the same change goes to Templates as a change request.
- **Then:** Sean reviews the demos on screen (a new T-step written when the work is done); card #3's old review run is replaced by it.
- **Next by:** Sean
- **Next:** Sean runs T004 (the menu and the seven demos on screen) and answers Q036 (remove the old step pictures).
- **Sean's part:** Light: an on-screen review, about 20 minutes, and one answer.
- **Duration:** Claude 1 h for fixes after the review, Sean 20 min
- **Can start:** now
- **Waits on:** T004 and Q036 (Sean).
- **As of:** 2026-12-17 02:43
- **ID:** W023

### #2 PlotRoad is on IVSG template v1.4
*PlotRoad uses template v1.2. The review's section 2 lists four changes (T1–T4) to reach v1.4, made through the repo-migration skill. Moved up from #5 by Sean's Q032 A (2026-12-17); same branch as card #1.*
- **Status:** Now
- **Goal:** G3
- **What:** move PlotRoad from template v1.2 to v1.4: dependencies.json, version lines, bootstrap v1.3, test section names.
- **Why:** the installer and other IVSG repos expect the current layout; a release should be on it.
- **How:** skill repo-migration: Claude drafts the change list, Sean approves it, Claude makes the changes on a branch, Sean runs the owner test.
- **Then:** the release (card #7). The VDClass function (card #8) can ride in the same release.
- **Next by:** Claude
- **Next:** after card #1, Claude drafts the change list (skill repo-migration) for Sean to approve.
- **Sean's part:** Light: approve the change list, run one owner test.
- **Duration:** Claude 2 h, Sean 20 min
- **Can start:** after card #1
- **As of:** 2026-12-17 01:56
- **ID:** W012

### #3 Sean has watched menu demos 2 to 7 and said whether each step's point is plain
*Demos 2–7 are merged on main and pass Claude's hidden test, which checks that they run, not how they look. Only Sean can judge pace, colors and whether each picture makes its point. The same run checks that a key press at the end closes the figure (bug B002).*
- **Status:** Waiting
- **Goal:** G2
- **What:** Sean runs `script_demo_plotRoad`, picks menu options 2 to 7 one at a time, and notes any step that is unclear, too fast or too slow.
- **Why:** the demos are what new students see first; a hidden test cannot judge whether a picture makes its point.
- **How:** steps and setup are in the T002 entry under "Tests to run".
- **Then:** Claude fixes what Sean notes, and closes the demo-menu task (W017) and bug B002.
- **Next by:** Sean
- **Next:** none until card #1 is done: the demos change to panel demos tonight, so this review runs on the new demos (a retest, T002b) or is replaced by card #1's review.
- **Sean's part:** Light: about 15 minutes of watching and notes.
- **Duration:** Sean 15 min, Claude 30 min for fixes
- **Can start:** after card #1
- **Waits on:** card #1 (W023), the move to panel demos.
- **As of:** 2026-12-17 01:56
- **ID:** T002

### #4 The demo menu task is closed, with every demo reviewed
*The menu and all seven demos with their guides are on main (pull requests #6, #7). What is left is Sean's review run (card #3) and any fixes it brings.*
- **Status:** Waiting
- **Goal:** G2
- **What:** close the demo-menu work once Sean's review run is done and its fixes are merged.
- **Why:** keeps the task open until the demos are judged by a person, not only by the hidden test.
- **How:** see the W017 item note for its history and held ideas (an LLA last step for MD1, probably not needed).
- **Then:** nothing further; the demos are maintained with their functions.
- **Next by:** Sean
- **Next:** Sean's review run (card #3, T002, after card #1).
- **Sean's part:** Heavy: design judgment on every demo (old tag "Sean heavy").
- **Duration:** Claude 30 min, Sean 15 min
- **Can start:** after T002
- **Waits on:** T002 (card #3)
- **As of:** 2026-12-17 01:56
- **ID:** W017

### #5 Sean has looked at the three new README pictures
*The README gained a GIF of expanding rings and two pictures of head-and-tail markers, now on main (Sean merged pull request #8 on 2026-12-15 without a comment on them, so this look is still open). Code checked that every image exists and every FORMAT line matches its header; only the look is left.*
- **Status:** Now
- **Goal:** G2
- **What:** Sean looks at the three pictures in the README on GitHub.
- **Why:** whether a picture reads clearly, and whether a 1.6 MB GIF is acceptable, is a person's call.
- **How:** steps in the T003 entry under "Tests to run".
- **Then:** Claude remakes any picture Sean flags.
- **Next by:** Sean
- **Next:** open README.md on GitHub (main) and look at the three pictures.
- **Sean's part:** Light: about 3 minutes.
- **Duration:** Sean 3 min
- **Can start:** now
- **As of:** 2026-12-15 00:48
- **ID:** T003

### #6 The README check runs as a test inside the repo
*Claude wrote a script that checks every function has a README section with a FORMAT line matching its header, and that every README image exists. It lives in Claude's scratch folder, so nobody else runs it.*
- **Status:** Now
- **Goal:** G2
- **What:** move the README check into the repo so it runs with the tests.
- **Why:** the README drifted from the code before (review section 6); a test stops that happening again.
- **How:** copy `claudeRun_W010_checkReadme.m` into the repo as a test script; Sean decides where it lives.
- **Then:** the release test runs it too.
- **Next by:** Sean
- **Next:** Sean picks where the check lives (a question for Sean, not yet asked).
- **Sean's part:** Light: one answer.
- **Duration:** Claude 30 min, Sean 2 min
- **Can start:** now
- **As of:** 2026-12-15 00:37
- **ID:** W020

### #7 A new PlotRoad release is on GitHub
*Many fixes and the demo menu are merged since the last release (2026_02_23). The release test takes hours and runs unattended.*
- **Status:** Waiting
- **Goal:** G3
- **What:** run the release test, finish the README release notes, then Sean makes the GitHub release.
- **Why:** other repos get PlotRoad's fixes only through a release.
- **How:** `fcn_DebugTools_testRepoForRelease` in a hidden MATLAB; release notes per skill git-workflow.
- **Then:** other repos move to the release.
- **Next by:** Claude
- **Next:** after the template migration is merged, start the release test.
- **Sean's part:** Light: make the release from Claude's notes.
- **Duration:** Claude 1 h plus the test's hours, Sean 10 min
- **Can start:** after the template migration (card #2) is merged
- **Waits on:** the template migration, card #2 (W012). Claude set this card to Waiting, not Now as its old "Sean light" tag would give, because a release should be built on v1.4.
- **As of:** 2026-12-17 01:56
- **ID:** W013

### #8 PlotRoad has a general "drive on a map" plot and animation that VDClass can call
*VDClass asked (request REQ_VDClass_W097, 2026-12-12) that PlotRoad take over the general part of its new function fcn_VD_plotDriveOnMap: a trace colored by a value with a panel below, a camera that follows a vehicle outline over a satellite map, saved as PNG or GIF, also hidden. The request reports that Sean chose this in VDClass (its Q145 A) and asks PlotRoad to confirm with Sean. Not urgent: VDClass uses its own copy until a PlotRoad release has it.*
- **Status:** Waiting
- **Goal:** request from VDClass
- **What:** a new PlotRoad function (name and inputs PlotRoad's choice) with VDClass's general map drawing, without any VDClass dependency (vehicle sizes, reference line, credit text and units become plain inputs).
- **Why:** the drawing is general road plotting, which belongs in PlotRoad; VDClass then keeps a short wrapper.
- **How:** read VDClass's working copy and its test, port the general part as a new fcn_plotRoad_ function with its own test script, keep VDClass's colorbar fix (its bug B012: a colorbar beside geographic axes makes a moving map jump unless its position is fixed); ship it in a release.
- **Then:** VDClass replaces its function with a call to PlotRoad's after the release; Claude writes Done in the receipt with the release name.
- **Next by:** Sean
- **Next:** Sean confirms PlotRoad should take this on, and approves reading `C:\Users\snb10\Desktop\Claude\Project_VDClass\scratch\repro_W097\` (not on this repo's approved-folder list; Claude has not opened it).
- **Sean's part:** Light: one confirmation and one folder approval; later a look at the new function's pictures.
- **Duration:** Claude 4 h, Sean 20 min
- **Can start:** after Sean's confirmation
- **Waits on:** Sean's confirmation and the folder approval.
- **As of:** 2026-12-15 00:48
- **ID:** W021

### #9 plotHeadTailXY and plotHeadTailLL take the figure number last and optional, like every other function
*Today the figure number is their required 2nd input. Changing that changes every caller, in this repo and in others.*
- **Status:** Someday
- **Goal:** G1
- **What:** make figNum the last, optional input of the two head-and-tail functions.
- **Why:** every other PlotRoad function works that way; the odd order caused bug A3 in the review.
- **How:** list every caller in this and other repos first, then change all together.
- **Then:** a release note under "What may break".
- **Next by:** Sean
- **Next:** Sean decides whether it is worth the caller changes.
- **Sean's part:** Heavy: work across repos.
- **Duration:** Claude 2 h, Sean 30 min
- **Can start:** someday
- **As of:** 2026-12-15 00:37
- **ID:** W014

### #10 The review document lists every bug found since it was written
*The review (Documents/Documentation_PlotRoad_review_2026-12-08.md) stops at A13. Argument bugs A14–A21 (fixed in pull request #5) and the fast-mode bug B003 (fixed in #8) are recorded only in commit history and the work queue. Sean has the file open, so Claude waits for Sean's DONE EDITING before writing to it. This task had no ID until 2026-12-15.*
- **Status:** Waiting
- **Goal:** G1
- **What:** add A14–A21 and B003, each with its fix and commit, to the review document.
- **Why:** the review is the one list of PlotRoad's known bugs; a reader of it today misses nine fixed bugs.
- **How:** copy the entries from commits 7a833f1, 1d2da6d and 5bf174f into the review's argument-bug section.
- **Then:** nothing further; Sean merges it with the next branch.
- **Next by:** Sean
- **Next:** Sean says DONE EDITING for the review document.
- **Sean's part:** Light: one message.
- **Duration:** Claude 20 min, Sean 1 min
- **Can start:** after Sean's DONE EDITING
- **Waits on:** Sean's DONE EDITING for Documents/Documentation_PlotRoad_review_2026-12-08.md
- **As of:** 2026-12-15 00:56
- **ID:** W022

### #11 The Templates navigator clears map-axes tiles too, as PlotRoad's copy does
*PlotRoad's copy of the demo navigator deletes leftover map axes (geoaxes) between steps; the template's own copy deletes only Cartesian axes (Sean's Q033 A). Request REQ_PlotRoad_W024 sent to Templates 2026-12-17 02:16.*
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
- Q036 (W023, written 2026-12-17 02:43 while Sean was away; not yet asked) The panel demos' explanation files show one last-panel picture each, so the 44 old step pictures `Images/script_demo_plotRoad_<topic>_step<n>.png/.jpg` are no longer used anywhere in the repo (checked by a search). Remove them? (A) *Recommended:* yes, `git rm` them in the same pull request, so the repo carries no unused pictures. (B) Keep them for now.
*Self-contained: files, items, options (recommended first), what each leads to.*
- Q011 (asked 2026-12-09 while Sean was away; Claude went ahead on A) fcn_plotRoad_plotTraces.m: when no figure number is given, it plots the trace in latitude-longitude into figure 678532 (review A6). Should that stay? (A) *Recommended, applied for now:* keep it; DEMO case 10001 and users rely on "plot without naming a figure". (B) Plot nothing unless a figure number is given, like the other functions; changes what users see, so every caller must be listed first. Fast mode (-1) no longer plots either way.
- Q025 (asked 2026-12-15, at the change to cards) The work queue's three goals are Claude's drafts, marked (draft): G1 every PlotRoad function does what its header says, in normal and fast mode, and a test shows it; G2 a new IVSG student can learn PlotRoad from its demo menu and README alone; G3 other IVSG repos install a current PlotRoad release on the current IVSG template. (A) *Recommended:* keep all three as written; the (draft) marks come off. (B) Sean rewords, adds or drops goals; each card's Goal field follows.
- Q027 (asked 2026-12-15 00:57) Bug B001 (hidden test figures showed on Sean's screen) was fixed with `-noFigureWindows`, and the full rerun on 2026-12-09 passed 20 of 20. Close it? (A) *Recommended:* close it; no window was reported since. (B) Keep it open; Sean saw a window during or after that rerun.


### Tests to run
- T004 (W023, the panel demos; Sean judges what code cannot: whether each panel's point is plain, the pace at 1.0x, the animations' smoothness, the menu's look). Code already checked, hidden: every demo prints nothing, keeps its plot box fixed, leaves nothing behind stepping forward and back; the menu runs a demo from answers given in advance. Setup: in GitHub Desktop, branch `claude/2026-12-15-template-migration`; in MATLAB, `cd` to the repo root, then `script_demo_plotRoad`. Steps: (1) the menu figure: press Enter to run the next demo, through all seven; (2) in demo 6 (animation), try the step buttons and a click on a blue mark; (3) note any panel that is unclear, too fast or too slow, by its number ("demo 3, panel 5 of 9"). Answer: pass, or the notes.
*T-step ranges and the design file they are in.*
- T002 (W017, menu demos 2 to 7; Sean judges what code cannot: pace, whether each step's claim is plain from its figure, colors, the animation's smoothness). Setup: in GitHub Desktop, branch main (demo 3's region tour is merged, #7); in MATLAB, `cd` to the repo root and run `script_demo_plotRoad`. Steps: (1) in the menu, run options 2 to 7, one at a time; (2) at each demo's end, press a key in the figure: it should close (B002); (3) note any step whose claim is not plain from its picture. Each demo's steps, with pictures: Documents/Documentation_PlotRoad_Demo<Name>.md (Points3D, Maps, Traces, Lanes, Animation, TestTrackDrive). Answered: Q017 A, Q018 A, Q021 A, Q020 A (D013 to D015).
- T003 (W010; Sean judges the look of three new README pictures, which code cannot). Setup: open README.md on GitHub, branch main (merged in #8). Steps: (1) fcn_plotRoad_animateHandlesOnOff: does the GIF read as "rings expanding from a center", and is 1.6 MB acceptable? (2) fcn_plotRoad_plotHeadTailXY and fcn_plotRoad_plotHeadTailLL: are the green head and red tail plain to see?
- T001 (MD1 look and pace) passed 2026-12-10 15:47.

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

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- L001 (Sean, 2026-12-08 15:21) "Please use GitHub desktop as staging area. It's easiest to see changes for me." Context: Claude had committed and pushed W001 from the command line, so the files never showed in GitHub Desktop's Changes tab and Sean could not find them. → proposed layer: skill (git-workflow: in branch mode, leave changes uncommitted for the owner to see and commit in GitHub Desktop), D003, Q002. Superseded 15:28 by D006 (Sean: "No, please use branch mode. Claude commits and pushes only to branches."); what remains for the kit is the wording: a merge request says where Claude's committed files are seen (W003 item 2).
- L002 (Sean, 2026-12-08 15:29) "The comment about GitHub desktop is that it's the app that I'm using, not to set a mode. The prior commit by PlotRoad went through a git command, bypassing GitHub desktop. Please do not bypass GitHub." Commits 18da2f7 and 6b0cb7f were both made with the git on Claude's shell path. How to follow it: Q004 A → D007 (GitHub Desktop's own git.exe for every git command). → proposed layer: skill (git-workflow)
- L003 (Sean, 2026-12-08 16:08) "In priority list, after each box and before the W item listing, please indicate if the item can be run offline, with little input from Sean, or significant Sean input. For example (box) (Offline) WNNN <description>" Done here as (Offline) / (Light Sean) / (Heavy Sean), key under the Priorities heading. → proposed layer: global (Docs and state, "The priorities list") and the kit's work_queue template
- L004 (Sean, 2026-12-10 14:11) "Please set up a project rule to echo merge messages into copy-paste text boxes in the chat. I thought that was in the Kit rules, but maybe not?" Context: the kit rule exists (global CLAUDE.md, Git: every commit or merge request comes with ONE copy/paste box), but Claude's 2:10 PM merge reminder only pointed back to the 2:01 AM box and the PASTE_THIS file. Done here as a line in CLAUDE.md, Conventions: every later request or reminder repeats the whole box. → proposed layer: global (Git: "every request, reminder or repeat")
- L005 (Sean, 2026-12-10 14:14) "Whenever doing merges, Sean prefers that there be no changes open. It's too easy to make a mistake with uncommitted changes." Context: Data/SampleCV2XData.mat, re-saved by a test (W016), was the one open change at merge time; Claude copied it to Project_PlotRoad\scratch\W016_SampleCV2XData_testResaved_2026-12-10.mat and Sean discarded it. Done here as a line in CLAUDE.md, Conventions. → proposed layer: global (Git: before any merge request, the working tree is clean)
- L006 (Sean, 2026-12-11 02:52) "Please run all W items that would not require Sean's input. If a question, permission, or other blocking item arises, please switch to a different W. The goal is to finish as many items as possible in unattended mode, as Sean will be away." Done here: the (Unattended) items were run in priority order on one branch; nothing blocked. → proposed layer: global (Time, "When idle, keep working on the queue": when a question or permission blocks an item while the user is away, record it and switch to the next unattended item)
- L007 (Sean, 2026-12-15 00:48) "Commit as skill git-workflow section 1 says: check the branch is a claude/ branch, write the message to your commits folder's PASTE_THIS file, then git commit -F <that file>. Never -m." Context: during the handoff Claude tried `git commit -m …` for the card conversion; Sean refused the prompt, nothing was committed, and the commit was then made with `-F` from the PASTE_THIS file (a38cb49). The rule already exists (git-workflow §1); the slip was not reading it again before a quick records commit. → proposed layer: skill (git-workflow §1: say "never -m" in so many words) and the kit's settings (a deny rule for `git commit -m` would stop the slip before the prompt)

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
