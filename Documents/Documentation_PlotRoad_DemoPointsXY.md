# Demo: plotting XY points (`DemoScripts/script_demo_plotRoad_pointsXY.m`)

*What each step of the demo shows, step by step, with the figure at the end of each step. One file like this per menu demo (Sean, 2026-12-10 15:47, after VDClass's `Documentation_VDClass_Demo<name>.md`). The menu itself: `script_demo_plotRoad.m`, section "The demo menu".*

**Status:** BUILT, 2026-12-10, Claude (W017, menu demo MD1). Sean tried it in his MATLAB (T001, 2026-12-10 15:47: "looks good. It demonstrates several key tools in the repo very quickly and clearly. It motivates it well by using a test track data."). Since then: a key press or a click at the end now closes the figure (B002, Q016 A).

## Review now
**(Claude to user)**
- The pictures in section 3: one per step, saved from Claude's hidden run of the demo itself (2026-12-10).
- Section 3, step 6: the closing text and what a key press does (B002).

## 1. What it is for
The first demo in the menu. It shows the three functions a new user needs first, on real data from the PSU Test Track:
- `fcn_plotRoad_plotXY`: XY points in any format;
- `fcn_plotRoad_plotXYI`: XY points colored by a third column, an intensity;
- `fcn_plotRoad_reduceColorMap`: a colormap cut down to a few colors.

**Data:** `Data/Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat`, variable `XY_data`: the centerline of the Test Track's original lane, 15651 points, in meters East and North of the Test Track base station (the ENU origin).

**The intensity** in steps 4 and 5 is each point's distance from the base station, from 124 to 486 m. The demo computes it from the coordinates; it is not a measurement. It was chosen because anyone can check it by eye: the far end of the track is farther away.

## 2. Assertion-evidence, as used here
As in VDClass's demos (VDClass D078):
1. **Each step's title is one claim**, a full sentence, starting with the goal "Plotting XY points:". It names the call being shown, so the title also teaches the syntax.
2. **The subtitle stays the same**: the data used. In the last step it becomes the instruction for ending the demo.
3. **The figure is the evidence**: each step adds or changes one thing, and the view (axis limits) never moves, so the eye goes to what changed.
4. **The legend or color bar** names what is on screen: in steps 2 and 3 a legend with the call that drew each line; in steps 4 and 5 a color bar in meters.
5. **The Command Window** shows nothing from the demo; the menu prints the one command that runs it outside the menu.

Pace: 2 s per step (`secondsPerStep`; set it before running the script to change it).

## 3. The steps

| Step | Claim (title, after "Plotting XY points:") | Evidence (what changes) |
|---|---|---|
| 1 | plotRoad draws road data, in meters, with one call per data set | empty axes in meters East and North of the base station; the subtitle names the data |
| 2 | one call, `fcn_plotRoad_plotXY(XY, 'k.', figNum)`, draws every point of the centerline | the whole centerline, black dots; legend: the call |
| 3 | the format can also be a color [R G B], or a structure of any line property: here, a thick green line on one stretch | a thick green line over the first quarter of the points; legend: the second call |
| 4 | `fcn_plotRoad_plotXYI([X Y I], format, colormap, figNum)` colors each point by a third column: here, its distance from the base station | the black and green lines hidden; every point colored with 256 colors (turbo); color bar in meters |
| 5 | `fcn_plotRoad_reduceColorMap(colormap, 5)` keeps 5 colors, so each band of distance can be read at a glance | the same points in 5 colors; the color bar shows the 5 bands |
| 6 | plotXY sets the format, plotXYI adds a color per point, and reduceColorMap sets how many colors; each returns its plot handles, to change later | the step 5 figure; subtitle: "Press any key or click in this figure to end the demo and close the figure." |

### 3.1 Step by step

**Step 1. The goal.** Empty axes, fixed for the whole demo at the data's range plus 10%, equal scale. Axis labels say where the origin is: the base station.

![Step 1: empty axes in meters East and North of the base station; the goal in the title](../Images/script_demo_plotRoad_pointsXY_step1.png)

**Step 2. One call draws every point.** The format is a string, as in MATLAB's `plot`. The figure number is the demo's own figure: every plotRoad plotting function takes a figure number as its last input and draws into that figure.

![Step 2: the whole Test Track centerline in black dots](../Images/script_demo_plotRoad_pointsXY_step2.png)

**Step 3. The format can be a structure.** The same function, given a structure (`Color`, `LineStyle`, `LineWidth`, `Marker`), draws the first quarter of the points as a thick green line. Any property of a MATLAB line can be set this way.

![Step 3: a thick green line over one stretch, on top of the black dots](../Images/script_demo_plotRoad_pointsXY_step3.png)

**Step 4. A third column colors each point.** `fcn_plotRoad_plotXYI` takes `[X Y I]`. It scales I from its smallest value (first color) to its largest (last color), and draws each color as its own line, so it returns one handle per color. Near the base station (west end) the points are dark blue; at the far east end, dark red.

![Step 4: every point colored by its distance from the base station, 256 colors](../Images/script_demo_plotRoad_pointsXY_step4.png)

**Step 5. Fewer colors make bands.** `fcn_plotRoad_reduceColorMap` keeps 5 evenly spaced colors of the 256. With 5 colors, each band of distance is a stretch of track that can be named at a glance ("the far curve is over 450 m away").

How the bands fall: `plotXYI` gives each point the *nearest* of the N colors. So the first and last colors cover half-width bands (here about 45 m each) and the three middle colors full-width bands (about 90 m). The demo's color bar is drawn to match: its first and last bands are half as wide.

![Step 5: the same points in 5 color bands; the color bar shows the bands](../Images/script_demo_plotRoad_pointsXY_step5.png)

**Step 6. The summary.** The figure from step 5 stays. The title restates what each function does. The demo waits for a key press or a click in the figure, then closes the figure (B002, Sean's Q016 A, 2026-12-10); closing the figure by hand also ends it. Under `matlab -batch`, or with a hidden figure, it waits 5 s and leaves the figure open, so a test can check it.

![Step 6: the summary claim, and how to end the demo](../Images/script_demo_plotRoad_pointsXY_step6.png)

## 4. How it is built, and why
- **The plotRoad functions reset the title and axis labels** each time they plot (`fcn_plotRoad_plotXY` sets `title('XY plot')` and `X [m]`, `Y [m]`). The demo's `fcn_INTERNAL_narrate` therefore puts the claim, the subtitle and the labels back after each step.
- **They draw into the current axes of the figure number given.** The demo makes its own axes first, so the functions do not rescale them, and every step keeps the same view.
- **Hiding instead of deleting:** steps 4 and 5 hide the earlier lines (`Visible` off), so the handles from earlier steps are still there to look at after the demo.
- `fcn_plotRoad_reduceColorMap` is called with `-1` as its last input (fast mode, no plot of its own).
- The three local functions `fcn_INTERNAL_openDemoFigure`, `fcn_INTERNAL_narrate` and `fcn_INTERNAL_waitForUser` come from the Templates repo's demo scripts (`Documentation_Templates_DemoScripts.md` section 4), changed as noted in each.

## 5. Plan
1. Sean's look at the pictures above.
2. Maybe a last step with the same data in latitude-longitude (Sean's T001 note, 2026-12-10 15:47), once the other demos exist; MD3 (maps) shows `plotLL` and `plotLLI` in any case.
3. The other menu demos, MD2 to MD7: built 2026-12-10, each with its own file (`Documentation_PlotRoad_DemoPoints3D.md`, `...DemoMaps.md`, `...DemoTraces.md`, `...DemoLanes.md`, `...DemoAnimation.md`, `...DemoTestTrackDrive.md`).

## Tests for the user
- T001 passed (2026-12-10 15:47), apart from the key press at the end (B002, fixed since; Sean's next run of the demo will show it).

Code checks (no person needed), Claude's hidden test `Project_PlotRoad\scratch\claudeRun_W017_testDemoMenuInRepo.m`, 2026-12-10: ALL CASES PASSED.
- MD1 alone: one figure, named "Demo: plotting XY points"; the 6 pictures above saved from that run.
- The menu section of `script_demo_plotRoad.m`, driven by the scripted answers `1|q`: the figure is named "Demo 1: ..."; the run command is echoed; no "really submit?".
- The same section under `-batch` with no answers: the menu is skipped, no figure opens.
- The menu's memory file is not created by the test.

## Open questions

### Question list
(none)

## Change log
- 2026-12-10, Claude: file written (W017), with the step pictures from the demo's own run.

## Sources
- Sean, 2026-12-10 15:24 (the menu, after Templates and VDClass), 15:47 (T001 result; this file's layout, after VDClass).
- Templates repo: `Documents/Documentation_Templates_DemoScripts.md` (the demo-script and menu rules).
- VDClass repo: `Documents/Documentation_VDClass_DemoWorkZoneGravel.md` (the layout of this file), `DemoScripts/script_demo_VD_trackOneSetting.m` (assertion-evidence titles).
