# Decisions: PlotRoad
<!-- Kit v0.9. Append-only: add entries at the bottom; never edit an old one. To change a decision, add a new entry that says "supersedes D###". Decisions in the words of the person who made them. -->

## Entry format

```
## D### · YYYY-MM-DD HH:MM ET · <who decided>
<What was decided.>  ← <Q-ID or S-ID it answers, if any>
Why: <reason>
Affects: <W-IDs, files, skills>
```

---

## D001 · 2026-12-08 · Sean Brennan (sbrennan@psu.edu)
Set up this repo from Claude_BrennanStarterKit with profiles core, matlab.
Why: uniform behavior across projects.
Affects: CLAUDE.md, .claude/, Documents/Claude/.

## D002 · 2026-12-08 15:14 ET · Sean Brennan
"B: commit kit first": commit the kit setup files as they are on a claude/ branch first; draft the CLAUDE.md fill-ins (Purpose, Commands, Layout, Related repos) as a second, separate commit.  ← Q001
Why: (not stated; option B as offered.)
Affects: branch claude/2026-12-08-plotroad-kit-setup, CLAUDE.md.

## D003 · 2026-12-08 15:21 ET · Sean Brennan
"Please use GitHub desktop as staging area. It's easiest to see changes for me."
Claude no longer runs git add, commit or push in this repo; it leaves its edits uncommitted so they show in GitHub Desktop's Changes tab, and posts the commit message box; Sean commits and pushes there. Commit 18da2f7 (W001), already pushed, stays as it is. How this maps onto the git mode line is Q002.
Why: "It's easiest to see changes for me."
Affects: git-workflow use in this repo, W002 and later; L001.

## D004 · 2026-12-08 15:23 ET · Sean Brennan
"A: branch mode + note": keep "Git mode: branch mode"; add a line under "Conventions for this repo" in CLAUDE.md: Claude makes the claude/ branch and edits, never commits or pushes; Sean stages, commits and pushes in GitHub Desktop.  ← Q002
Why: (not stated; recommended option.) Then, 15:23: "please see git related skills"; Claude found the skill describes this as owner-commits mode, put to Sean as Q003 before CLAUDE.md is changed.
Affects: CLAUDE.md (Conventions), W002.

## D005 · 2026-12-08 15:24 ET · Sean Brennan
"B: Q002 A + kit request": keep D004 (branch mode + the GitHub Desktop note in CLAUDE.md) in PlotRoad, and send the kit a request to add this as a third git mode with its own settings guard.  ← Q003
Why: (not stated; Q003 noted that owner-commits mode in the skill has Sean make branches, and that D004 alone has no settings guard.)
Affects: CLAUDE.md (Conventions), W003 (kit request REQ_PlotRoad_W003).

## D006 · 2026-12-08 15:28 ET · Sean Brennan
"No, please use branch mode. Claude commits and pushes only to branches. Claude can make branches. Only Sean can merge."
Supersedes D003, D004 and D005. PlotRoad uses the kit's standard branch mode, unchanged; the GitHub Desktop line comes out of CLAUDE.md, and item 1 of REQ_PlotRoad_W003 (a third git mode) is withdrawn. Sean sees Claude's commits in the pull request's "Files changed" tab or GitHub Desktop's History tab.
Why: (not stated.)
Affects: CLAUDE.md (Conventions, Gotchas), W003, W004.

## D007 · 2026-12-08 15:30 ET · Sean Brennan
"The comment about GitHub desktop is that it's the app that I'm using, not to set a mode. The prior commit by PlotRoad went through a git command, bypassing GitHub desktop. Please do not bypass GitHub." Then "A: GitHub Desktop's git.exe": Claude runs every git command in this repo with GitHub Desktop's own bundled git.exe (the newest app-* folder; the path is in CLAUDE.local.md), never the git on Claude's shell path. Branch mode as in D006.  ← Q004, L002
Why: Sean uses GitHub Desktop; commits 18da2f7 and 6b0cb7f went around it.
Affects: CLAUDE.md (Conventions), every git command; permission rules for that git.exe go in .claude/settings.local.json (Sean pastes them).

## D008 · 2026-12-08 16:05 ET · Sean Brennan
"A: use work_queue.md": the living document for the Priorities list is Documents/Claude/work_queue.md (its top section); no second copy. Claude keeps it current and says so after each change.  ← Q006
Why: Sean asked (16:04) for a living Markdown file in the Documents folder to open and review live; this one already is, and one fact has one home.
Affects: work_queue.md.

## D009 · 2026-12-08 16:14 ET · Sean Brennan
Q005: A (fix the argument bugs first, each with a failing test first). Q007: A (no file in PlotRoad is private; the "Never open" list is "none"). Q008: A (LargeData/ not backed up yet; it is empty; Claude asks again when the first file goes in).  ← Q005, Q007, Q008
Then: "After answers are submitted, please work through the options going from high to low in task ordering. Please create commits as appropriate by topic, but hold off on the merge request until hitting either a blocking item or finishing."
Why: recommended options.
Affects: CLAUDE.md (Never open, Git), W007 onward.

## D010 · between 2026-12-08 16:17 and 2026-12-09 00:58 ET (answer times not read from a clock) · Sean Brennan
After "Test plots are bleeding through into user visibility." (16:17, B001): Q009 "A: Run it now" (a one-figure check of MATLAB's -noFigureWindows option); Q010 "C: Wasn't watching"; Q010b "A: Nothing appeared" after a 5-second hold. Claude's test MATLAB is always started with -noFigureWindows: `matlab -batch "claudeRun_<what>" -noFigureWindows -sd "<Project_PlotRoad>\scratch"`.  ← Q009, Q010, B001
Why: PlotRoad's functions call figure(n) on a figure that already exists, which shows a hidden figure; DefaultFigureVisible 'off' cannot stop that. The command still fits the kit's pre-approved rule `matlab -batch "claudeRun_*`.
Affects: every MATLAB test run by Claude; kit request REQ_PlotRoad_W015 (skill matlab-from-claude).

## D011 · 2026-12-10 approx. 15:36 ET (answer time not read from a clock) · Sean Brennan
The demo menu for script_demo_plotRoad (W017; Sean, 15:24: "develop an appropriate menu system for the demo", after the template, DebugTools and VDClass's "assertion/evidence format - a very good approach for complex demos"): Q013 "A: 7 topic demos" (MD1 points XY, MD2 3D, MD3 maps, MD4 traces, MD5 lanes, MD6 animation, MD7 a Test Track CV2X drive told end to end); Q014 "A: move into demos" (the 25 example sections of script_demo_plotRoad move into the demo scripts; the main demo keeps setup and menu, as in template v1.4); Q015 "A: menu + MD1 first" (Sean tries MD1, then the rest in one batch).  ← Q013, Q014, Q015
Why: recommended options.
Affects: W017, script_demo_plotRoad.m, DemoScripts/.

## D012 · 2026-12-10 15:47 and approx. 15:53 ET · Sean Brennan
After trying MD1 (T001: "looks good. It demonstrates several key tools in the repo very quickly and clearly."):
- "the press any key option does not seem to be working to close the figure", then Q016 "A: key closes the figure": a key press or a click at a demo's end closes its figure (B002). The Templates rule leaves it open; a change request goes to Templates.  ← Q016, B002
- "it would be good to follow the structure of the template even when reviewing": demos under review go in the repo's DemoScripts/ on a claude/ branch, not in Claude's scratch folder.
- "in the documentation folder, there's expected to be a panel-by-panel explanation of what the demonstration is supposed to show ... Documentation_VDClass_Demo<nameOfDemo>.md ... would also help, especially on this review step where the images being seen go by rather quickly": one Documents/Documentation_PlotRoad_Demo<Name>.md per menu demo, with a picture of each step.
- "whether or not we want to show the LLA version of this as the last item": held until the other demos exist (TO-DO in MD1).
Affects: W017, DemoScripts/, Documents/, Templates (change request).

## D013 · 2026-12-10 approx. 16:34 ET · Sean Brennan
- Q017 "A: keep Pendulum (Recommended)": menu demos 3 and 7 keep the radio rings at the Large Impact Pendulum, labeled "for illustration".  ← Q017
- Q018 "A: keep the grey (Recommended)": menu demo 4 keeps the grey background that fcn_plotRoad_plotTraceXY sets.  ← Q018
- Q019: "I don't understand this question's context. Would need a plot to be shown. Paste into the chat interface, please." The plot Claude made then showed the question's premise was wrong (the whole recording gives a clean lane polygon once NaN rows and repeats are dropped), so Q019 is withdrawn and replaced by Q021, asked with the picture.
Why: Sean's answers; the picture for Q019, per Sean's request.
Affects: W017, Documentation_PlotRoad_DemoMaps.md, Documentation_PlotRoad_DemoTraces.md, Documentation_PlotRoad_DemoLanes.md (Review now).

## D014 · 2026-12-10 approx. 16:37 ET · Sean Brennan
Q021 "A: whole recording (Recommended)", after Claude's comparison picture (Project_PlotRoad\scratch\W017_Q019_compare.png): menu demos 5 (lanes) and 6 (animation) use the whole recorded drive of SampleCV2XData, with NaN rows and exact repeats dropped, not only its longest unbroken stretch.  ← Q021 (replaces Q019)
Why: the picture showed the whole recording gives a clean lane polygon once those rows are dropped; the stretch threw away half the data for no reason.
Affects: W017, DemoScripts/script_demo_plotRoad_lanes.m, script_demo_plotRoad_animation.m and their docs and pictures.

## D015 · 2026-12-10 approx. 16:43 ET · Sean Brennan
Q020 "A: keep computed (Recommended)": menu demo 7 keeps coloring the drive by its computed distance to the radio (SampleCV2XData holds positions only).  ← Q020
Q022 (how to clear the open PNGs before the merge): "Question is confusing, there's 32 PNG's listed as changed". Q022 withdrawn; asked again as Q023 with the files counted plainly (31 PNGs and work_queue.md).
Q023 "A: discard all 31 (Recommended)": Sean discards the 31 unneeded PNGs in GitHub Desktop (18 re-saved with the same picture go back to their committed copies; 13 large map PNGs go to the Recycle Bin).  ← Q023
Affects: W017, Documentation_PlotRoad_DemoTestTrackDrive.md.

## D016 · 2026-12-10 approx. 17:15 ET · Sean Brennan
At 17:02: "For the demo maps, I'm wondering whether or not we want to show via another panel or even two the ability to relocate on different named zoom to regions. For example, having a bunch of subplots that show those different zoom in locations. by region name. ... Maybe we should prototype that image before committing to it." After Claude's prototype picture (Project_PlotRoad\scratch\W017_regionsPrototype.jpg), Q024 "A: tour, then the grid (Recommended)": menu demo 3's step 5 tours all 8 named regions of fcn_plotRoad_zoomToRegion on the one map (1 s each), and a new step 6 shows an overview with the 8 regions numbered beside one zoomed panel per region.  ← Q024
Affects: W017, DemoScripts/script_demo_plotRoad_maps.m, Documentation_PlotRoad_DemoMaps.md, script_demo_plotRoad.m (menu line).

## D017 · 2026-12-15 approx. 01:44 ET (answer time not read from a clock; recorded 01:45) · Sean Brennan
- Q029 "A: Plain git (Recommended)": Claude runs git in PlotRoad with plain `git` (Git for Windows, on the PATH), as the kit's skill git-workflow §4 says since 2026-12-15; GitHub Desktop's own git.exe only where plain `git` is missing. **Supersedes D007.** GitHub Desktop still shows every branch and commit, so this does not go around it (the concern behind L002).  ← Q029, supersedes D007
- Q028 "A: template-migration (Rec.)": the card edits of 2026-12-15 (W012's Next by, card W022, Q026, Q027) are the first commit on claude/2026-12-15-template-migration; the template migration (W012) follows on the same branch, one pull request.  ← Q028
Why: recommended options; the skill and CLAUDE.md disagreed, and Sean chose the skill.
Affects: CLAUDE.md (Conventions, Gotchas), CLAUDE.local.md (GitHub Desktop git line, now unused), every git command; W012.

## D018 · 2026-12-17 approx. 01:52 ET (answers not timed; recorded 01:56) · Sean Brennan
At 01:49: "Let's set up work tonight to fix demos, to run unattended. Please see the updated tool for demos for both the demo level implementation (play/pause/step/next panel) and for the demo menu itself. Let's shift over to this format as our first goal."
- Q030: the tool is in the Templates repo, `C:\Users\snb10\Desktop\GitHubRepos\IVSG\Errata\MATLAB\Templates` (template v1.6, release Templates_2026_12_16; read-only, approved for every session by the kit's folder-access skill).  ← Q030
- Q031 "A: Menu + all 7 demos": tonight's unattended run moves the menu and all seven demos to panel demos, with explanation files and pictures; T-steps for Sean in the morning.  ← Q031
- Q032 "A: New #1, W012 next": the move is card #1 (W023); the template migration (W012) moves to #2, same branch.  ← Q032
- Q033 "A: Fix copy + request": PlotRoad's copy of the navigator also clears map axes (geoaxes) tagged as tiles; the change is noted in its header and sent to Templates as a change request.  ← Q033
- Q034 "A: Template names": each guide is renamed (git mv) to `Documentation_PlotRoad_DemoExplanation_<topic>.md` and rewritten in the template's form (panel table, one last-panel picture). **Supersedes the guide-naming part of D012.**  ← Q034
- Q035 "A: Go": Claude runs the plan unattended; a demo the spike shows a problem with is stopped and recorded, not patched around.  ← Q035
Why: recommended options throughout.
Affects: W023, W012, T002, W017; DemoScripts/, script_demo_plotRoad.m, Functions/ (three new demo functions), Documents/ (guides), Images/.

## D019 · 2026-12-17 02:52 ET · Sean Brennan
- Q036 "A: Remove them": the 44 old step pictures of the menu demos (`Images/script_demo_plotRoad_<topic>_step<n>.png/.jpg`), unused since the panel demos' explanation files show one last-panel picture each, are removed with `git rm` in the same pull request.  ← Q036
Why: recommended option; a search found no file that uses them.
Affects: W023, Images/.

## D020 · 2026-12-17 03:00 ET (answers at about 03:01; recorded 03:02) · Sean Brennan
At 03:00: "Main points are fine. We may refine them later, but let's move on as they are clear now. New demo format looks fine. (Card #1)"
- Q037: "Main points" means card #2 (T004), "...said whether each panel's point is plain": each panel's point is plain; may be refined later.  ← Q037
- Q038 "A: Yes, T004 passed": Sean watched the panel demos on screen. T004 passes; W023 (card #1, the move to panel demos) and W017 (card #4, the demo-menu task) close. The choices Claude made unattended, listed under "Review now" in each explanation file (32-color maps, the hidden color bar, points3D's base station on the floor, zooms keeping the view's shape, the animation's frame count, the replay on the map, the maps grid's size, the grey traces legend), stand as built.  ← Q038
Affects: W023, T004, W017; the seven Documents/Documentation_PlotRoad_DemoExplanation_<topic>.md.

## D021 · 2026-12-17 approx. 03:16 ET (answers not timed; recorded 03:17) · Sean Brennan
At 03:13 "Start W012 here", then, on Claude's survey and change list:
- Q039 "A: Approve all": the template migration's change list CL1–CL12 as posted at 3:14 AM (bootstrap v1.6 block; dependencies.json with GPSClass; demo header with the release line and a new how-to paragraph; released history moved to the README; the switched-off data clean-up block removed; the v1.6 release-check block; both debug flags spelled out; settings sections; 21 test plot checks to the test script v1.2 form; Images/README_IMAGES.md; README dependencies and release notes; revision entries), then the full suite and one owner run.  ← Q039
- Q040 "A: v1.6 (current)": PlotRoad moves to template v1.6 (Templates_2026_12_16), not v1.4; card W012 and goal G3 say v1.6.  ← Q040
- Q041 "B: Add v1.0 lines": Claude checks each of the 20 older functions against function template v1.0 and adds "IVSG template: function v1.0 (2026-11-29)" where it holds; the move to function v1.2 (native input checks) is a later item.  ← Q041
Also (03:13): Sean, not an agent, ran script_demo_plotRoad while testing the demo menu, and that run updated Installer/fcn_DebugTools_autoInstallRepos.m (Claude had guessed wrongly that an agent did).
Affects: W012, G3, script_demo_plotRoad.m, dependencies.json, README.md, Images/README_IMAGES.md, three test scripts, the 20 older functions.

## D022 · 2026-12-17 approx. 04:04 ET (answers not timed; recorded 04:05) · Sean Brennan
At 03:43 "T005 failed"; at 03:51, with two screenshots: "It is in panel 6 of 7 of demo 2 The title is referring to step 4, which doesn't agree with the panel number. ... Suggests also avoiding the word step perhaps and use panel. Because the word of step is already reserved to step through the image ... Let's just use panels in the title so that there is direct correspondence between the navigation of the figure and the titling of the figure." (bug B004)
- Q044 "A: Panel n (goal) ...": every panel's narration line starts with its panel number as the navigator counts it: "Panel 1 (goal):", "Panel 2 (setup):", "Panel n:", "Panel N (summary):". "Step" is used only for steps within a panel.  ← Q044
- Q045 "A: Yes, send request": the same rule goes to the Templates repo as a change request (REQ_PlotRoad_W026).  ← Q045
Affects: B004, T005, W026; the seven DemoScripts, their explanation files.

## D023 · 2026-12-17 approx. 05:00 ET (answers not timed; recorded 05:48) · Sean Brennan
T005b notes, 04:57: "The end of demo 2 would work much better as a summary by showing the elevation rather than trace number plot ... the main point of the plot is really the results of panel 5, and these should reappear in the summary of panel 7." "In Demo 3, the rings that show up in panel 5 should only be in panel 5". "In Demo 4, the play button becomes white if I click it" (bug B006). "In Demo 7, panel 7, the choice of colors is horrible. Suggest a dark blue that becomes increasingly grey, representing a signal whose strength is fading with distance ... I like how the road point colors match the signals' colors, so keep that." "The entire demo screen seems to lock at the end of Demo 7" (bug B007).
- Q046 "A: Not sure; seen in 4": Claude adds a forced redraw of the Play button after each icon change (a guess at a repaint glitch); Sean watches for it in the retest.  ← Q046
- Q047 "C: One map, reused": the navigator keeps a 'demoPanels_panelTile' between a panel's steps, so demo 7's replay makes its satellite map once and redraws only the dots.  ← Q047
Affects: B006, B007, T005b; script_demo_plotRoad_points3D, _maps, _testTrackDrive; fcn_plotRoad_demoPanels and its test.

## D024 · 2026-12-17 06:09 ET · Sean Brennan
T005c, 06:09: "Demo 7 is still hanging up, and white button still not fixed. Suggest we move to someday item so we can wrap up."
- Bugs B006 (the Play button turns blank white) and B007 (demo 7 hangs MATLAB at its end) stay open as a someday item (W028), with what was tried; the branch is merged without their fix. The rest of T005c was not reported as failing, so the owner test is closed as passed for the template migration.
Why: the same fixes failed twice on screen; Claude cannot see either bug in a hidden run.
Affects: B006, B007, W028, T005, W012 (ready to merge).

## D025 · 2026-12-17 12:01 ET · Sean Brennan
Q049 A: Claude does card #2 (hidden test runs skip the animation tests' pauses, W029) and card #3 (a request to DebugTools about its false dependencies.json warning, W030); the pause change joins the README-check branch, so one merge (MRG3) covers both. Q048, asked before it with the same choices named by W-ID, was not answered; Sean asked instead (12:00) that to-do questions name cards by number (L008) and that card #1's status be shown.
Why: the two follow-ups from the release that Claude can do alone.
Affects: W029 (done 12:05), W030 (request sent 12:02), W020 (its branch also holds W029), L008.

## D026 · 2026-12-17 12:41 ET · Sean Brennan
From the card sorter Claude made for it (12:39): "New card order: #1 plotHeadTailXY/LL take the figure number last and optional (W014); #2 The 20 older functions follow function template v1.2 (W025); #3 A general "drive on a map" plot and animation that VDClass can call (W021); #4 Demo 7 closes without hanging MATLAB; the Play button never goes blank (W028); #5 DebugTools' release check stops its false dependency warning (W030); #6 Templates demo tools stop on Close, open beside the menu, number panels (W026); #7 Templates navigator clears map-axes tiles too (W024)"
- The cards take this order, replacing Claude's order of 12:29. No card's status changed: #1 and #2 are still Someday until Sean says go.
Why: Sean's own priorities.
Affects: the priorities list in work_queue.md.

## D027 · 2026-12-17 12:53 ET · Sean Brennan
From the card editor Claude made for it (12:42), Sean's changes, word for word in the work queue's cards: W014 Someday to Now ("This is fast and very minor. Let's just finish it and move on."); W025 Someday to Next (match the newest template version; "We'll do a merge/release after this #2 card is done."); W021 Waiting to Next (taken on; it may grow into several map functions, each its own card and release, after the first "drive on a map" function); W026 and W024: "Need to send this to Templates agent now, if not already done."
- W014 done the same turn as a both-form change (old argument order still works, KIT-D031), so no caller in another repo changes. W025 and W021 become cards #1 and #2; W021 starts after W025's release. The Templates requests were already sent (02:16, 04:12, 05:48); no Templates session was open to ring.
Why: Sean's own priorities: PlotRoad in its best state, released, before the new map features.
Affects: W014 (done), W025, W021, W026, W024.

## D028 · 2026-12-17 13:53 ET · Sean Brennan
Q050 "C: other", then at 13:53: "We're going to pivot to 1.2, but wanted to confirm that we're trying to deprecate the input checking that relies on debug tools." Card #1 (W025) brings PlotRoad's older functions to function template v1.2 (Templates_2026_12_16). Claude confirmed from Templates' own record (its decision for Q033, Sean: "plan now is to deprecate DebugTools input checking also"; Q039: input checks only, the release check stays on DebugTools): v1.2 replaces fcn_DebugTools_checkInputsToFunctions with MATLAB's own checks, each error with its own ID.  ← Q050
Why: much faster calls, and no library needed for input checks.
Affects: W025 and the 20 older functions and their tests.

## D029 · 2026-12-17 15:04 ET · Sean Brennan
Q051 "A: Keep old calls": the v1.2 conversion keeps every existing positional call working (both-form, as W014 did, KIT-D031); Name=Value options may be added but never replace the old inputs.  ← Q051
Why: callers in other repos do not change.
Affects: W025, the 20 older functions.

## D030 · 2026-12-17 15:21 ET · Sean Brennan
Q052 "A: Yes, convert the rest": fcn_plotRoad_plotXY (commit b1020ea) is the pattern; the other 19 functions are converted the same way (arguments block, old positional inputs kept, FigNum= the one new option, native checks with error IDs, handles on plotting calls), each with its test.  ← Q052
Why: Sean reviewed the pattern.
Affects: W025, the 19 remaining functions and their tests.

## D031 · 2026-12-17 approx. 15:50 ET (answers not timed; recorded 16:07) · Sean Brennan
- Q053 "A: Record exception": fcn_plotRoad_plotTraces keeps its 8 positional inputs with no FigNum= option (it takes three figure numbers); the MUST 3 exception is one row in Documents/Claude/style_exceptions.md.  ← Q053
- Q054 "A: Plot nothing": fcn_plotRoad_plotLL(LLdata) with data and no figure number plots nothing and opens no figure, as the other PlotRoad functions do (bug B008); fixed on the MRG5 branch before the merge.  ← Q054, B008
Why: options as offered.
Affects: fcn_plotRoad_plotTraces, fcn_plotRoad_plotLL and its test, style_exceptions.md, release notes PlotRoad_v2026_12_17b.

## D032 · 2026-12-17 18:14 ET · Sean Brennan
- Q057 "A, yes": a small non-MATLAB ingest step is acceptable for the OSM work (the osmium command-line tool plus one short Python script, run as separate programs that write table files MATLAB reads), with the study's week-1 gate experiment deciding whether it holds.  ← Q057
- Q055 "A: Approve, read only" (17:20) and Q056 "A: Yes, I'll give the path" (17:24): read-only folder approvals for the study; their one home is the Approved folders list in CLAUDE.local.md.  ← Q055, Q056
Why: option as offered (Q057 A was the study's recommendation; B, MATLAB only, would own a text parser at state scale).
Affects: Documents/Documentation_PlotRoad_OSMPlacementStudy_2026-12-17.md (sections 1, 4, 8); no PlotRoad code. The OSM repo itself is not PlotRoad's to create.

## D033 · 2026-12-18 00:07 and 00:34 ET · Sean Brennan
- Q059 (both): "Can we do both? The reason: the drive structure can show the car drifting, spinning, steering, etc. whereas the plain array basically makes a car act like an icon". Primitives take arrays; the drive-level function takes a structure with general field names (design file section 5.1).  ← Q059
- Q060 "(A)": with FigNum empty and a GIF or PNG asked for, draw in a hidden figure, write the files, close it. Rule, agreed 00:34 ("Yes, totally agree."): a function with a file output (GifFile=, PngFile=) draws in a hidden figure of its own when FigNum is empty and closes it at the end; every other function keeps "empty FigNum, no plot".  ← Q060
Why: options as offered; the rule answers Sean's question whether to adopt Q060 A elsewhere.
Affects: W021's new functions and their headers; release notes.

## D034 · 2026-12-18 00:34 ET · Sean Brennan
- Q061 "(A), then (B) if time permits tonight": release A first (section 6 of Documents/Documentation_PlotRoad_DriveOnMap.md), then release B.  ← Q061
- Q062 "(B)": Axes= is added to fcn_plotRoad_plotLL and fcn_plotRoad_plotLLI too, in this card.  ← Q062
- Q063 "(A) - there are other libraries we have that already do this (Path, for example)": PlotRoad takes distance along a path as an input.  ← Q063
- P2 (vehicle outline in XY): "this exact item is already completed in another repo. And it's simply a matter of standardizing the format so that it can be ingested here." Sean arranges a handoff copy with that repo's session; PlotRoad builds only the ingestion.
Why: Sean's review of the design file, 00:34.
Affects: W021, design file sections 3, 5, 6; plotLL and plotLLI (new Axes= option, both-form kept, D030/Q051).

## D035 · 2026-12-18 approx. 00:40 ET (recorded 00:41) · Sean Brennan
Q064 "Options A, B, and C exposed as optional inputs, with A as default": the object-to-map helper (P3) takes an optional input for its zoomed-out behaviour: marker (default, below a caller-set pixel size), hide, or nothing.  ← Q064
Why: Sean's choice; all three kept as options.
Affects: W021, design file section 9.3, the P3 helper and its test.

## D036 · 2026-12-18 approx. 00:55 ET (recorded 00:56) · Sean Brennan
Asked before Sean stepped away for the night (00:54: "I'm planning to step away from the computer for the rest of the night").
- Q065 "A: Yes, separate branch": after release A, Claude writes the card #2 fix the background check proposed (demo 7's replay draws once then moves handles; a guard so a click cannot start a second redraw; drawing moved out of the button's callback) on its own claude/ branch, with hidden tests; Sean checks B006 and B007 on screen.  ← Q065
- Q066 "A: Go on to B": after release A's tests pass, Claude starts release B on the same branch; Sean reviews both in the morning.  ← Q066
Why: options as offered.
Affects: W021 (releases A and B), card #2 (B006, B007).

## D037 · 2026-12-18 23:38 ET · Sean Brennan
Defaults of live play in fcn_plotRoad_plotDriveOnMap, from Sean's on-screen trials (T006 step 4, 22:34 to 23:37).
- Q067 "A: Inf, by the clock": FramePixels defaults to Inf; the option stays for a cap. Sean, 22:55, on caps of 3 to 16 pixels: smooth but "driving in slow motion", and at 16 "doesn't seem like car is "speeding up""; Inf "seems smooth in comparison to all of the above, and seems like it is speeding up."  ← Q067
- Q068 "A: 1, real time": PlaySpeed defaults to 1 (was 4). Sean, 23:37: "The 1.0 ratio visual was quite realistic - very smooth." The ratio was "Steady" with the play clock on screen (ShowPlayClock).  ← Q068
- Kept from 22:41: the drive is filled in so trail dots are at most TrailPixels (default 4) apart on the camera map.
Why: realism; Sean's guess (22:55) that a changing drive-to-wall ratio spoils it, checked with the clock.
Affects: W021, fcn_plotRoad_plotDriveOnMap and its header, the design file's T006 record; VDClass's wrapper should pass PlaySpeed=4 if it wants its old pace.

## D038 · 2026-12-18 approx. 23:41 ET · Sean Brennan
Sean, 23:40: "it would be possible for a user to select this in, for example, a replay speed setting on one of the demo menus." 
- Q069 "A: New demo 8, after MRG6": a new menu demo "A drive on a map", on a new branch after the drive-on-map branch is merged.  ← Q069
- Q070 "A: Navigator speed button": the replay is a panel played by the navigator, whose speed button sets the replay speed; plotDriveOnMap gains drawing into given axes and a quick draw-at-time handle.  ← Q070
Why: options as offered.
Affects: W031 (card #6), fcn_plotRoad_plotDriveOnMap, script_demo_plotRoad's demo list.

## D039 · 2026-12-19 approx. 01:10 ET (answers not timed; recorded 02:03) · Sean Brennan
Sean, 01:04: "our goal should be to try to finish out cards 1 and 2. Once that's done, we should merge and probably restart the session fresh, before doing anything on 6." Cards reordered as he said (demo 8 to #3; the DebugTools and Templates cards to #4 to #6).
- Q071 "A, but Sean will need to give a "go" to start this": Claude may run demo 7 and demo 4 overnight in a MATLAB with windows on screen, clicking buttons from code and timing; only after Sean's "go".  ← Q071
- Q072 "A: Yes, window area only": screen pictures of only the demo figure's rectangle (java.awt.Robot), kept in Project_PlotRoad\scratch, not committed.  ← Q072
- Q073 "B: In the morning": Sean merges the release-notes branch and makes the release in the morning.  ← Q073
- Q074 "A: Sean reviews evidence": if Claude's on-screen runs show neither bug, Claude's timings and pictures go in a review file; Sean merges MRG7 on that evidence without rerunning T007.  ← Q074
- Q075 "A: Yes, then stop": at most two more fix attempts per bug, each tested the same way; then stop and write a new plan.  ← Q075
- Q076 "A: One, if #2 is ready": one release in the morning with both cards if card #2's evidence satisfies Sean; otherwise card #1 alone.  ← Q076
Sean, 02:02: "When you are ready to start unattended mode, please state so clearly and wait for Sean to give "go" confirmation."

## D040 · 2026-12-19 between 12:47 and 15:11 ET (answers not timed; recorded 15:11) · Sean Brennan
Card #1, W031 (menu demo 8, "A drive on a map"):
- Q077 "A: Synthetic drive": the demo replays the made-up curving drive (speed and steering) from plotDriveOnMap's test, rebuilt in the demo script; no new data file.  ← Q077
- Q078 "A: View "all"": the replay panel plays the route map, follow camera and speed panel together.  ← Q078
- Q079 (Parent=/Position=/AxesTag= options and a DrawAtTime output in plotDriveOnMap, or a demo-only scene): Sean asked for a fuller explanation; asked again.

## D041 · 2026-12-19 between 15:24 and 15:28 ET (answers not timed; recorded 15:28) · Sean Brennan
Card #1, W031. Sean first asked for a test (about 15:11): "Let's try a single test panel for A, to answer this question [...] Based on the results, we may then decide A or B." Claude's scratch spike (Project_PlotRoad\scratch\claudeRun_W031_spikePanel.m) drew View "all" in the navigator's 608 x 296 px panel area: maps built once (1.7 s), each step 0.09 to 0.17 s, labels overlapping and the speed panel 45 px tall; the crowding comes from the area, so B would need the same fixes.
- Q079 "A: Yes, as drafted": plotDriveOnMap gains Parent=, Position=, AxesTag= and the output plotInfo.DrawAtTime, documented and tested.  ← Q079
- Q080 "C: Both": demo 8 opens a somewhat larger navigator window, and plotDriveOnMap uses a compact layout (smaller text, fewer axis labels, a taller speed panel) when its drawing area is small.  ← Q080
Affects: W021 (release), W028 (card #2, T007, B006, B007).

## D042 · 2026-12-19 between 22:56 and 23:11 ET (answers not timed; recorded 23:11) · Sean Brennan
Card #1, W031, after T008 (Sean, 22:54: the synthetic drive goes "through" buildings, "very (very) unrealistic"; 0.25x "jumping from position to position more slowly ... a 2 out of 10"; 4x "an 8 or 9").
- Q081 "B: Ask VDClass": demo 8's saved drive (Reber Building to the Berkey Creamery, on roads, saved in advance, not queried live) comes from VDClass's session as a .mat of its dt7dof drive, by a change request (W033). Supersedes Q077 A (D040).  ← Q081
- Q082, Sean's words: "Let's try A, and then evaluate this before trying C. The main point of trying C is to establish a method that can be used by others. Our goal is not to get the demo, specifically, working well. The goal is to demonstrate a process that would work well for others, generally." So: the navigator draws frames by the clock within a step (A), built as a general method other demos and repos can use; Sean evaluates it before any draw-time work (C).  ← Q082
Affects: W031, W033, T008.

## D043 · 2026-12-19 23:16 to 2026-12-20 00:43 ET (answers not timed; recorded 00:43) · Sean Brennan
Card #1, W031. VDClass answered REQ_PlotRoad_W033 (Done, 23:14): the Reber Building to Berkey Creamery drive, 59.3 s at 0.05 s, from VDClass commit af1d5b3; top speed 91.4 mph (the fastest the tires allow; posted limit 15 mph).
- Q083 "B: Use 91 mph drive": demo 8 replays the file as sent; the narration says it is a simulation of the fastest the tires allow against a 15 mph limit, and the speed panel shows the limit.  ← Q083
- Q084 "A: Yes, copy it": the file is copied into PlotRoad's Data/ (committed, 85 kB) as Data/DriveOnMap_ReberToCreamery.mat, listed in Data/README_DATA.md with its source and the OpenStreetMap ODbL credit (a copy between repos, approved by the repo owner).  ← Q084
Affects: W031, W033.

## D044 · 2026-12-20 between 01:48 and 01:51 ET (answer not timed; recorded 01:51) · Sean Brennan
Card #1, W031, after T008b passed (01:47, "T008b pass overall").
- Q086 "B" (send Templates the FrameFcn request after the merge), Sean's words: "let's see if and how we can speed up the animation. It may be that we find something that is helpful for kit to copy as standard practice. Sending a change request now could require us sending another change soon later, for basically the same features and issues." So the Templates request waits until the draw-time question is settled, and then carries both.  ← Q086
- Q085 not answered: Sean asked for an effort estimate and a short test first ("is this a 10+ hour run?"); asked again as Q087 with Claude's estimate (3 to 6 h, a guess from the code, with a 30-minute profile first).
- Q087 "A: Profile now, decide": Claude profiles DrawAtTime now (hidden) and reports where the time goes, with a fix and estimate per part; Sean then decides go or stop.  ← Q087
Affects: W031.

## D045 · 2026-12-20 between 02:18 and 02:31 ET (answer not timed; recorded 02:31) · Sean Brennan
After the profile (PlotRoad's drawing about 5 ms a frame; MATLAB's graphics about 90 ms; fresh tiles cause the jumps):
- Q088 "B": preload the camera's tiles along the route (about 1.5 to 2 h), then try trimming MATLAB's per-frame layout work (uncertain, 2 to 4 h more), on a new branch after card #1's merge. New card W034.  ← Q088
Affects: W031, W034.

## D046 · 2026-12-20 between 02:39 and 02:41 ET (answers not timed; recorded 02:41) · Sean Brennan
Card W034, for unattended work overnight (Sean, 02:39: "Sean is heading to sleep soon").
- Q089, Sean's words: "B, but add a waitbar at start of demo to warn user of how long the load delay might be (approximately)". So plotDriveOnMap always loads the camera's tiles ahead when a replay handle (DrawAtTime) or Animate is used, with a waitbar saying about how long it takes (hidden in hidden runs, as SHOULD 9 says).  ← Q089
- Q090 "B: Yes, everywhere": a per-frame trim that saves 10% or more of a frame's time is kept in every view, even if the plain function window loses its toolbar buttons; each trim is listed in the morning report.  ← Q090
- Q092 "A: Yes, fix tonight": the route map's place labels are kept inside the map (limits widened, or a label moved inside when it would be cut), with a test case, on the W034 branch.  ← Q092
- Q091 "A: Push, report, stop": commit and push claude/2026-12-20-w034-frames with tests passing, write the morning report (merge box and a T-step for the replay on screen), and stop; a trim that fails twice is dropped and reported; nothing merged or sent to Templates without Sean.  ← Q091
Affects: W034.

## D047 · 2026-12-20 21:47 ET · Sean Brennan
Merge requests are only for material people on other computers need: "Please stop requesting merges for minor items. Sean's expectation is that merges are used to stage material that others may need, people who are not using this computer. Others do not benefit from handoff updates, work queue updates, etc. They don't even need or expect minor code updates. Rapid merges are meant for large code changes, hot fixes, or obvious bug issues." So records and minor code changes are committed and pushed on a claude/ records branch without a merge request; the next code branch stacks on it, and its one merge request carries both.  ← L009
Affects: every later commit; CLAUDE.md, Conventions.

## D048 · 2026-12-23 between 22:38 and 22:52 ET (answers not timed; recorded 22:54) · Sean Brennan
Closing the three cards that waited on DebugTools and Templates.
- Q094, Sean's words: "Sean just re-ran the installer. The latest version of DebugTools is now installed inside the Utilities folder of PlotRoad" (DebugTools_2026_12_23c); Claude reran the release check on it.  ← Q094
- Q095 "A: Close both, new card": cards #2 and #3 close; a new card brings Templates' newer navigator and its tests into PlotRoad, which also fixes B009.  ← Q095
- Q096 "A: List DebugTools" in dependencies.json, rather than PlotRoad having its own versions of the two helpers it calls (extractPlotFormatFromString, breakArrayByNans).  ← Q096
- Q097 "B: Change PlotRoad's test", so the release check does not take its made-up function name for another repo's; no request to DebugTools. Done by renaming it myTest_addOne (no fcn_ at the start), simpler than the two pieces the option described.  ← Q097
Affects: W024, W026, W027, W030, W032, W035, W037, W038.

## D049 · 2026-12-23 between 23:35 and 23:40 ET (answers not timed; recorded 23:44) · Sean Brennan
The open questions, answered.
- Q098 "A: Send it": B010 goes to Templates as a change request, with the fix and its test.  ← Q098
- Q011, Sean's words: "See DebugTools and Template. Sean seems to remember that the recommendation is to explicitly pass handles. This may change the desired choice here." Found: Templates asks for handles in every plotting call, and both repos plot nothing unless given a figure number. So Q011 (Claude had recommended keeping the default plot) was asked again as Q099, reversed: "A: Plot nothing, fix now".  ← Q011, Q099
- Q025 "A: Keep all three": the goals G1 to G3 stay as written; the (draft) marks come off.  ← Q025
- Q027 "A: Close it": bug B001 (hidden test figures on Sean's screen) is closed.  ← Q027
Affects: W039, W040, B001, the Goals section.

## D050 · 2026-12-24 about 12:02 AM ET (recorded 01:43) · Sean Brennan
Stopping hidden MATLABs that blocked Sean's MATLAB update.
- Q100 "A: Stop all three": Claude stopped three idle hidden MATLABs it had not started: 68728 (a BoundaryXP3D run), 98452 (a Greedy run) and 24776 (the MATLAB shared by Claude desktop sessions). It also stopped 24776's leftover helper process, 91500, which the question had not named; Sean was told. Anything those runs had not saved is lost.  ← Q100
- One-time approval, for that update only. The update is done: MATLAB R2025b Update 7.
Affects: none in PlotRoad; the BoundaryXP3D and Greedy sessions may need to repeat their runs.
