# Demo: plotting points in 3D (`DemoScripts/script_demo_plotRoad_points3D.m`)

*What each step of the demo shows, step by step, with the figure at the end of each step. One file like this per menu demo (D012). The menu itself: `script_demo_plotRoad.m`, section "The demo menu".*

**Status:** BUILT, 2026-12-10, Claude (W017, menu demo MD2). Not yet run by Sean.

## Review now
**(Claude to user)**
- The pictures in section 3: one per step, saved from Claude's hidden run of the demo itself (2026-12-10).
- Step 3: is a 50-times stretch of the Up axis a fair way to show 3 m of height change?

## 1. What it is for
The second demo in the menu. It shows the 3D versions of the point functions in menu demo 1:
- `fcn_plotRoad_plotXYZ`: points at their East, North and Up positions, in any format;
- `fcn_plotRoad_plotXYZI`: the same, colored by a fourth column, an intensity.

**Data:** `Data/ExampleLLAArrays.mat`, variable `LLA_positions_cell_array`: 5 traces of surveyed lane-marking points at the PSU Test Track, 82 points in all, each `[latitude longitude altitude]`. The demo converts them to meters East, North and Up of the Test Track base station with the GPS class (GPSClass library, `WGSLLA2ENU`).

**The intensity** in step 4 is each point's height; in step 5, the number of the trace it belongs to. Both come from the data itself, so they can be checked by eye.

## 2. Assertion-evidence, as used here
As in menu demo 1 (`Documentation_PlotRoad_DemoPointsXY.md`, section 2): each step's title is one claim, starting "Plotting points in 3D:"; the subtitle (the data) stays the same; the figure is the evidence; the Command Window shows nothing. The view (axis limits and viewing angle) is the same in every step; only the vertical stretch changes, in step 3. Pace: 2 s per step (`secondsPerStep`).

## 3. The steps

| Step | Claim (title, after "Plotting points in 3D:") | Evidence (what changes) |
|---|---|---|
| 1 | surveyed points have a height as well as a position; plotRoad draws them in 3D, in meters | empty 3D axes, East, North and Up |
| 2 | `fcn_plotRoad_plotXYZ(XYZ, 'k.-', figNum)` draws each point at its East, North and Up position: here, 5 traces, one call each | the 5 traces in black, end to end; at equal scale they look flat |
| 3 | the height changes by 3.1 m across 528 m, too little to see at equal scale; stretching Up 50 times shows it | the same lines, Up stretched 50 times: the rise and fall can be seen |
| 4 | `fcn_plotRoad_plotXYZI([X Y Z I], format, colormap, figNum)` adds a color per point: here, I is the height, so color repeats what the Up axis shows | the black lines hidden; each point colored by height (turbo); color bar in meters |
| 5 | I can be any value, not only the height: here, the number of the trace each point is in, with 5 colors, one per trace | the same points, one color per trace; color bar: trace number |
| 6 | plotXYZ draws East, North and Up; plotXYZI adds a color per point from any value; stretch the Up axis to see small height changes | the step 5 figure; subtitle: how to end the demo |

### 3.1 Step by step

**Step 1. The goal.** Empty 3D axes, fixed for the whole demo at the data's range plus 10%.

![Step 1: empty 3D axes in meters East, North and Up](../Images/script_demo_plotRoad_points3D_step1.png)

**Step 2. One call per trace.** `fcn_plotRoad_plotXYZ` takes an `[N x 3]` array and a format, as `plotXY` does. Here the 5 traces are drawn with 5 calls into the same figure. At equal scale (1 m up = 1 m across), the 3 m of height over half a kilometer cannot be seen.

![Step 2: five traces end to end, in black, flat at equal scale](../Images/script_demo_plotRoad_points3D_step2.png)

**Step 3. Stretching the Up axis.** Only the axes change (their `DataAspectRatio`): one meter up is drawn 50 times as long as one meter across. The numbers in the title (3.1 m, 528 m) are computed from the data in the run.

![Step 3: the same traces with the Up axis stretched 50 times](../Images/script_demo_plotRoad_points3D_step3.png)

**Step 4. A fourth column colors each point.** `fcn_plotRoad_plotXYZI` takes `[X Y Z I]`, scales I from its smallest value (first color) to its largest (last color), and draws one line per color. With I = Z, the color says the same thing as the height: a check that the colors are right.

![Step 4: every point colored by its height](../Images/script_demo_plotRoad_points3D_step4.png)

**Step 5. Any value can be the color.** With I = the trace number and a colormap of 5 colors (`lines(5)`), each trace has its own color, so the 5 surveyed pieces can be told apart.

![Step 5: one color per trace](../Images/script_demo_plotRoad_points3D_step5.png)

**Step 6. The summary.** The figure from step 5 stays. A key press or a click in the figure ends the demo and closes the figure (B002, Q016 A).

![Step 6: the summary claim, and how to end the demo](../Images/script_demo_plotRoad_points3D_step6.png)

## 4. How it is built, and why
- **`fcn_plotRoad_plotXYZ` sets `axis equal` and the title and labels** each time it plots, so after each step the demo puts back its own limits, vertical stretch and viewing angle (`fcn_INTERNAL_setView`) and its title and labels (`fcn_INTERNAL_narrate`).
- **The color bar** matches the colors the function used: the first and last colors cover half-width bands (as in menu demo 1, section 3.1, step 5).
- Hiding, not deleting: earlier lines are hidden (`Visible` off), so their handles are still there after the demo.

## 5. Plan
1. Sean's look at the pictures above.

## Tests for the user
- T002 (Sean runs menu demos 2 to 7 and judges them: pace, whether each claim is plain from its figure): its steps are in `Documents/Claude/work_queue.md`, "Waiting on the user".

Code checks (no person needed), Claude's hidden test `C:\Users\snb10\Desktop\Claude\Project_PlotRoad\scratch\claudeRun_W017_testDemos.m`, 2026-12-10: the demo runs without error, prints nothing, saves exactly 6 step pictures, and leaves one figure, named "Demo: plotting points in 3D".

## Open questions

### Question list
(none)

## Change log
- 2026-12-10, Claude: file written (W017), with the step pictures from the demo's own run.

## Sources
- Sean, 2026-12-10 15:47 (one step-by-step file per demo), 16:12 ("Start MD2 to MD7").
- The old example sections for `plotXYZ` and `plotXYZI` in `script_demo_plotRoad.m` (removed in this batch, Q014 A).
