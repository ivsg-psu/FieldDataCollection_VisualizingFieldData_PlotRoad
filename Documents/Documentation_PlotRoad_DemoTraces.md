# Demo: plotting traces (`DemoScripts/script_demo_plotRoad_traces.m`)

*What each step of the demo shows, step by step, with the figure at the end of each step. One file like this per menu demo (D012). The menu itself: `script_demo_plotRoad.m`, section "The demo menu".*

**Status:** BUILT, 2026-12-10, Claude (W017, menu demo MD4). Not yet run by Sean.

## Review now
**(Claude to user)**
- The pictures in section 3: one per step, saved from Claude's hidden run of the demo itself (2026-12-10).
- The grey background comes from `fcn_plotRoad_plotTraceXY` itself (it sets it on empty axes). Keep it, or should the demo ask for a white background?

## 1. What it is for
The fourth demo in the menu. A **trace** is an ordered line of points, such as a surveyed lane marking or one lap of a drive: its start and end matter. The demo shows:
- `fcn_plotRoad_plotTraceXY`: one trace, or a cell array of traces, in meters; optionally marking each start and end, through `fcn_plotRoad_plotHeadTailXY`;
- `fcn_plotRoad_plotTraces`: a trace given in LLA, ENU or STH coordinates, converted and drawn in the figures asked for.

`fcn_plotRoad_plotTraceLL` and `fcn_plotRoad_plotHeadTailLL` do the same on a map; menu demo 7 (a Test Track drive) shows them.

**Data:** `Data/ExampleLLAArrays.mat`, variable `LLA_positions_cell_array`: 5 traces of surveyed lane-marking points at the PSU Test Track, 82 points in all, `[latitude longitude altitude]`, converted to meters East and North with the GPS class.

## 2. Assertion-evidence, as used here
As in menu demo 1 (`Documentation_PlotRoad_DemoPointsXY.md`, section 2): each step's title is one claim, starting "Plotting traces:"; the subtitle (the data) stays the same; the figure is the evidence; the Command Window shows nothing. The view stays the same in steps 1 to 3, zooms in for steps 4 and 5, and returns for step 6. Pace: 2 s per step (`secondsPerStep`).

## 3. The steps

| Step | Claim (title, after "Plotting traces:") | Evidence (what changes) |
|---|---|---|
| 1 | a trace is an ordered line of points, such as a surveyed lane marking; plotRoad draws traces and marks where each starts and ends | empty axes in meters East and North |
| 2 | one call, `fcn_plotRoad_plotTraceXY(traces, format, 0, figNum)`, draws a cell array of traces, one line each: here, 5 traces end to end | grey background; the 5 traces as white lines |
| 3 | with the flag set to 1, each trace's start is marked green (a circle and its first segment) and its end red (an x and its last segment) | the same traces with their starts and ends marked |
| 4 | zoomed in to 50 m across: trace 2 ends (red) where trace 3 starts (green), so the order of the traces can be checked by eye | the view zoomed to the end of trace 2 |
| 5 | `fcn_plotRoad_plotTraces(LLA, "LLA", ...)` converts to ENU itself: its line (yellow dashes) lies on trace 2 as converted by the GPS class | a yellow dashed line on top of trace 2 |
| 6 | plotTraceXY draws traces with their starts and ends marked; plotTraces converts LLA, ENU or STH; the LL versions do the same on a map | the full view again; subtitle: how to end the demo |

### 3.1 Step by step

**Step 1. The goal.** Empty axes, fixed at the data's range plus 10%, equal scale.

![Step 1: empty axes in meters East and North](../Images/script_demo_plotRoad_traces_step1.png)

**Step 2. A cell array of traces.** Given a cell array, `plotTraceXY` draws each cell as its own line and returns one handle per trace. The third input, 0, turns off the start and end marks. On empty axes it sets a grey background with a light grid, so white and colored marks stand out.

![Step 2: five traces as white lines on grey](../Images/script_demo_plotRoad_traces_step2.png)

**Step 3. Starts and ends.** With the flag set to 1, each trace gets a green circle at its first point and a green first segment, and a red x at its last point and a red last segment (drawn by `fcn_plotRoad_plotHeadTailXY`). At this scale the marks are small; step 4 zooms in.

![Step 3: each trace's start and end marked](../Images/script_demo_plotRoad_traces_step3.png)

**Step 4. Zoomed in.** 50 m across, centered on the last point of trace 2: its red last segment meets the green first segment of trace 3. This is how a set of traces is checked for order and gaps.

![Step 4: trace 2's end (red) meets trace 3's start (green)](../Images/script_demo_plotRoad_traces_step4.png)

**Step 5. LLA in, ENU out.** `plotTraces` takes the trace in its original latitude, longitude and altitude, with the type `"LLA"`. Its inputs after the format are: a reference direction (used only for STH plots; empty here), the start/end flag, then three figure numbers: an LLA map, an ENU plot and an STH plot. Only the ENU figure is given (the demo's own), so it draws only there. Its dashed yellow line lies exactly on trace 2 as the demo converted it: the two conversions agree.

![Step 5: plotTraces' line (yellow dashes) on top of trace 2](../Images/script_demo_plotRoad_traces_step5.png)

**Step 6. The summary.** The full view again. A key press or a click in the figure ends the demo and closes the figure (B002, Q016 A).

![Step 6: the summary claim, and how to end the demo](../Images/script_demo_plotRoad_traces_step6.png)

## 4. How it is built, and why
- **`plotTraceXY` calls `axis equal` and draws with `plotXY`, which sets the title and labels**, so the demo puts back its view (`fcn_INTERNAL_setView`) and its title and labels (`fcn_INTERNAL_narrate`) after each step.
- **One figure:** `plotTraces` can draw up to three figures; given only the ENU figure number, it uses only the demo's figure. (Given no figure number at all, it draws an LLA map in figure 678532; Q011.)

## 5. Plan
1. Sean's look at the pictures above, and the answer to the background question in "Review now".

## Tests for the user
- T002 (Sean runs menu demos 2 to 7 and judges them: pace, whether each claim is plain from its figure): its steps are in `Documents/Claude/work_queue.md`, "Waiting on the user".

Code checks (no person needed), Claude's hidden test `C:\Users\snb10\Desktop\Claude\Project_PlotRoad\scratch\claudeRun_W017_testDemos.m`, 2026-12-10: the demo runs without error, prints nothing, saves exactly 6 step pictures, and leaves one figure, named "Demo: plotting traces".

## Open questions

### Question list
(none numbered yet; the background question is in "Review now")

## Change log
- 2026-12-10, Claude: file written (W017), with the step pictures from the demo's own run.

## Sources
- Sean, 2026-12-10 15:47 (one step-by-step file per demo), 16:12 ("Start MD2 to MD7").
- The old example sections for `plotTraceXY`, `plotTraceLL`, `plotTraces` and `plotHeadTailXY/LL` in `script_demo_plotRoad.m` (removed in this batch, Q014 A).
