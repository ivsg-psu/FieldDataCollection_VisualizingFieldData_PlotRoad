# Demo: lanes from a path

*Script `DemoScripts/script_demo_plotRoad_lanes.m`, menu option 5 of `script_demo_plotRoad`. Shows `fcn_plotRoad_calcLaneBoundaries` and `fcn_plotRoad_calcLaneBoundingBox` on a vehicle's path recorded at the PSU Test Track. The rules every demo follows are in the Templates repo, `Documents/Documentation_Templates_DemoScripts.md` (template v1.6).*

**Status:** BUILT as a panel demo, 2026-12-17, Claude (W023, D018), unattended; Sean watched it on screen and passed it (T004, 2026-12-17 03:00, D020). The step-by-step version before it was built 2026-12-10 (W017) and waited on Sean's T002.

## Review now
**(Claude to user)**
- Nothing open: Sean's on-screen review passed (T004, 2026-12-17 03:00); see the Change log.

## How to run it

After `script_demo_plotRoad` has run once (it sets the path), from the repo root, type:
```
script_demo_plotRoad_lanes
```
To open it at a chosen panel, for example the lane polygon (panel 5):
```
demoStartPanel = 5; script_demo_plotRoad_lanes
```
The buttons along the bottom play and pause, step back and forward, change panel and change speed; the arrow keys, space, minus and plus do the same; × (or q) ends the demo.

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 6 | The goal; empty axes over the whole lap, in meters East and North of the base station | The whole-lap view (the path's range plus 10%, equal scale) comes back in panels 2 and 6 |
| 2 of 6 | The setup: the vehicle's path, 1098 points over 1547 m, black; a dashed box on the west curve | At this scale a 12-ft lane is thinner than the line, so panels 3 to 5 zoom in to the box |
| 3 of 6 | Zoomed in to 40 m across: `fcn_plotRoad_calcLaneBoundaries(path)`, left edge blue, right edge red | By default the edges are 1.83 m (6 ft) each side, at right angles to the path; the vehicle drives south here, so its left edge is to the east |
| 4 of 6 | A `[left right]` pair, `[5.49 -1.83]` m: a cyan dashed left edge | Right distances are negative; 18 ft to the left reaches across the next lane as well |
| 5 of 6 | `fcn_plotRoad_calcLaneBoundingBox(left, right)`: the lane polygon, green, between the edges | Its area, 5654 square meters, is close to the path length times the lane width, 5657: it covers the lane |
| 6 of 6 | The summary, on the whole lap again, with the edges and the polygon | The polygon can test whether a point is in the lane (`isinterior`); the small gap at the east end is where the lap starts and ends |

## The idea

`calcLaneBoundaries` projects each point of a path sideways, at right angles to the path's direction, by a set distance to each side; `calcLaneBoundingBox` joins the right edge and the reversed left edge into one closed `polyshape`. A student types:
```
[leftEdgeXY, rightEdgeXY] = fcn_plotRoad_calcLaneBoundaries(pathXY, [], -1);  % [] : 6 ft each side; -1: no plot of its own
[wideLeftXY, ~] = fcn_plotRoad_calcLaneBoundaries(pathXY, [5.49 -1.83], -1);   % [left right] in meters, right is negative
lanePolygon = fcn_plotRoad_calcLaneBoundingBox(leftEdgeXY, rightEdgeXY, -1);   % one polyshape covering the lane
```
Both functions are called with figure number `-1`: given a figure number, each clears that figure (`clf`), which would wipe the demo's figure. So the demo computes every result first and draws them itself.

**The data:** `Data/SampleCV2XData.mat`, variable `XYdata`: a vehicle's positions at the PSU Test Track (1149 rows), in meters East and North of the base station. The recording has gaps (rows of NaN) and points repeated exactly. The demo drops the NaN rows, so the path joins straight across each gap, and then the repeats (a repeated point has no direction to the next one, so its lane edges would be NaN): 1098 points over 1547 m, one lap (Q021 A, D014).

## The picture

The summary (panel 6):

![Panel 6: the whole lap of the Test Track, with the vehicle's path, its left edge in blue, its right edge in red and the lane polygon in green, too thin at this scale to tell apart](../Images/DemoExplanation_lanes_lastPanel.png)

## Try this

- Change `zoomWidth` to 10 and watch the 3.66 m lane fill the zoomed view in panels 3 to 5.
- After the demo, test a point: `isinterior(lanePolygon, pathXY(500,1), pathXY(500,2))` is true (a point on the path), and `isinterior(lanePolygon, 0, 0)` (the base station) is false.

## Where it is tested

`Functions/script_test_fcn_plotRoad_calcLaneBoundaries.m` and `script_test_fcn_plotRoad_calcLaneBoundingBox.m` test the two functions; `script_test_fcn_plotRoad_demoPanels.m` tests the navigator. Claude's hidden check of the demo (2026-12-17, `Project_PlotRoad\scratch\claudeRun_W023_check_lanes.m`, which runs `claudeRun_W023_checkDemos.m`): prints nothing, 6 panels, played through in 19.5 s, the plot box fixed in every panel, nothing left behind stepping forward and back (2 axes at every step), no warnings, the slowest panel 0.36 s to draw. The two `isinterior` answers in "Try this" were checked the same day (`claudeRun_W023_isinterior_lanes.m`: 1 and 0).

## Change log
- 2026-12-10, Claude: first written as `Documentation_PlotRoad_DemoLanes.md` (W017), six timed steps with one picture each; Q019 replaced by Q021 (whole recording, repeats dropped; Sean: "A: whole recording (Recommended)", D014).
- 2026-12-17, Claude (W023, Sean's Q034 A): renamed to the template's name and rewritten for the panel demo, in the template's layout (how to run, panel by panel, the idea, one picture, try this, where tested). The dashed zoom box in panel 2 is new. The six step pictures (`Images/script_demo_plotRoad_lanes_step*.png`) are no longer used; they are not deleted.
- 2026-12-17 03:00, Sean (T004 passed, D020): "New demo format looks fine"; each panel's point is plain (may be refined later). Review items closed, as built: each panel's point and the pace (3 s a panel); panel 2's dashed box marking the zoom, and the zoomed view 40 m by about 33 m.

## Sources
- Templates repo, `Documents/Documentation_Templates_DemoScripts.md` sections 2, 3 and 6 (the panel demo and its explanation file), read 2026-12-17.
- The numbers in the table (1098 points, 1547 m, 5654 and 5657 square meters) are the ones the demo computes and shows in its narration, read from Claude's hidden check pictures, 2026-12-17.
