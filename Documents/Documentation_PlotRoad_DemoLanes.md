# Demo: lanes from a path (`DemoScripts/script_demo_plotRoad_lanes.m`)

*What each step of the demo shows, step by step, with the figure at the end of each step. One file like this per menu demo (D012). The menu itself: `script_demo_plotRoad.m`, section "The demo menu".*

**Status:** BUILT, 2026-12-10, Claude (W017, menu demo MD5). Not yet run by Sean.

## Review now
**(Claude to user)**
- The pictures in section 3: one per step, saved from Claude's hidden run of the demo itself (2026-12-10), after the change to the whole recording (Q021 A).

## 1. What it is for
The fifth demo in the menu. From a recorded path, taken as the center of a lane:
- `fcn_plotRoad_calcLaneBoundaries`: the lane's left and right edges, at set distances from the path;
- `fcn_plotRoad_calcLaneBoundingBox`: the two edges joined into one polygon (a MATLAB `polyshape`), for example to test whether a point is in the lane.

**Data:** `Data/SampleCV2XData.mat`, variable `XYdata`: a vehicle's positions at the PSU Test Track (1149 points), in meters East and North of the base station. The recording has gaps (rows of NaN) and points repeated exactly. The demo drops the NaN rows, so the path joins straight across each gap, and then the repeats (a repeated point has no direction to the next one, so its lane edges would be NaN): 1098 points over 1547 m, one lap of the track (Q021 A, D014).

## 2. Assertion-evidence, as used here
As in menu demo 1 (`Documentation_PlotRoad_DemoPointsXY.md`, section 2): each step's title is one claim, starting "Lanes from a path:"; the subtitle (the data) stays the same; the figure is the evidence; the Command Window shows nothing; the legend grows in the order the lines appear. The view is the whole lap in steps 1, 2 and 6, and 40 m across, at the path's middle point (on the west curve), in steps 3 to 5. Pace: 2 s per step (`secondsPerStep`).

## 3. The steps

| Step | Claim (title, after "Lanes from a path:") | Evidence (what changes) |
|---|---|---|
| 1 | taking a recorded path as the center of a lane, plotRoad finds the lane's edges and the area it covers | empty axes in meters East and North |
| 2 | the vehicle's path, 1098 points, is taken as the center of its lane; at this scale a 12-ft lane is thinner than the line | the path in black; legend |
| 3 | zoomed in to 40 m across: by default, `fcn_plotRoad_calcLaneBoundaries(path)` puts the edges 1.83 m (6 ft) to each side, a 12-ft lane | zoomed; left edge blue, right edge red |
| 4 | a [left right] pair can differ (right is negative): [5.49 -1.83] m reaches across the next lane on the left as well (cyan dashes) | a cyan dashed line 5.49 m to the left |
| 5 | `fcn_plotRoad_calcLaneBoundingBox(left, right)` joins the edges into one polygon: its area, 5654 square meters, is close to the path length times the lane width, 5657 | the cyan line hidden; the lane polygon in green |
| 6 | calcLaneBoundaries puts edges at set distances from a path; calcLaneBoundingBox turns them into a polygon, e.g. to test whether a point is in the lane | the whole lap again; subtitle: how to end the demo |

### 3.1 Step by step

**Step 1. The goal.** Empty axes, fixed at the path's range plus 10%, equal scale.

![Step 1: empty axes in meters East and North](../Images/script_demo_plotRoad_lanes_step1.png)

**Step 2. The path.** Drawn with `fcn_plotRoad_plotXY`. At this scale (hundreds of meters), a lane 3.66 m wide would be thinner than the line, so step 3 zooms in.

![Step 2: the vehicle's path in black](../Images/script_demo_plotRoad_lanes_step2.png)

**Step 3. The default edges.** With no distance given, the function projects 6 ft (1.83 m) to each side, at right angles to the path: a standard 12-ft lane. "Left" is to the driver's left: the vehicle here drives south, so its left edge is to the east. The function is called with figure number `-1` (no plot of its own), and the demo draws the edges.

![Step 3: zoomed in; left edge blue, right edge red, 1.83 m from the path](../Images/script_demo_plotRoad_lanes_step3.png)

**Step 4. Different distances.** A pair `[left right]` sets each side; distances to the right are negative (left is positive, by the right-hand rule). Here 18 ft (5.49 m) to the left reaches across the next lane as well.

![Step 4: a cyan dashed left edge 5.49 m from the path](../Images/script_demo_plotRoad_lanes_step4.png)

**Step 5. The lane as a polygon.** `calcLaneBoundingBox` joins the right edge and the reversed left edge into one closed `polyshape`. The evidence that it covers the lane: its area (5654 square meters) is close to the path's length times the lane width (1547 m × 3.66 m, 5657). Both numbers are computed in the run.

![Step 5: the lane polygon in green between the two edges](../Images/script_demo_plotRoad_lanes_step5.png)

**Step 6. The summary.** The whole lap again. The small gap at the east end is where the lap starts and ends. A key press or a click in the figure ends the demo and closes the figure (B002, Q016 A).

![Step 6: the summary claim, and how to end the demo](../Images/script_demo_plotRoad_lanes_step6.png)

## 4. How it is built, and why
- **Both functions are called with figure number `-1`:** each clears the figure it is given (`clf`), which would wipe the demo's figure. So the demo computes first and draws the results itself.
- **The gaps in the data:** the first version used the whole recording with its repeated points, and the lane polygon broke at each repeat, with a warning from `polyshape`. Claude first blamed the gaps and kept only the longest unbroken stretch (539 points); a comparison picture for Q019 then showed the repeats were the cause, so the demo uses the whole lap, repeats dropped (Q021 A).

## 5. Plan
1. Sean's look at the pictures above (T002).

## Tests for the user
- T002 (Sean runs menu demos 2 to 7 and judges them: pace, whether each claim is plain from its figure): its steps are in `Documents/Claude/work_queue.md`, "Waiting on the user".

Code checks (no person needed), Claude's hidden test `C:\Users\snb10\Desktop\Claude\Project_PlotRoad\scratch\claudeRun_W017_testDemos.m`, 2026-12-10: the demo runs without error, prints nothing (no `polyshape` warning), saves exactly 6 step pictures, and leaves one figure, named "Demo: lanes from a path".

## Open questions

### Question list
(none)

## Change log
- 2026-12-10, Q019 (Claude to Sean): keep only the longest unbroken stretch? Sean: "I don't understand this question's context. Would need a plot to be shown. Paste into the chat interface, please." Claude's picture (`C:\Users\snb10\Desktop\Claude\Project_PlotRoad\scratch\W017_Q019_compare.png`) showed the whole recording gives a clean polygon, so Q019 was replaced by Q021: whole recording, or the stretch? Sean: "A: whole recording (Recommended)" (D014). Demo, pictures and this file changed to match.
- 2026-12-10, Claude: file written (W017), with the step pictures from the demo's own run.

## Sources
- Sean, 2026-12-10 15:47 (one step-by-step file per demo), 16:12 ("Start MD2 to MD7").
- The old example sections for `calcLaneBoundaries` and `calcLaneBoundingBox` in `script_demo_plotRoad.m` (removed in this batch, Q014 A).
