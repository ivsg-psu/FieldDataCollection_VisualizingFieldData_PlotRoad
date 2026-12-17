# Demo: plotting XY points

*Script `DemoScripts/script_demo_plotRoad_pointsXY.m`, menu option 1 of `script_demo_plotRoad`. Shows `fcn_plotRoad_plotXY`, `fcn_plotRoad_plotXYI` and `fcn_plotRoad_reduceColorMap` on the PSU Test Track centerline. The rules every demo follows are in the Templates repo, `Documents/Documentation_Templates_DemoScripts.md` (template v1.6).*

**Status:** BUILT as a panel demo, 2026-12-17, Claude (W023, D018), unattended; Sean watched it on screen and passed it (T004, 2026-12-17 03:00, D020). The step-by-step version before it passed Sean's T001 (2026-12-10).

## Review now
**(Claude to user)**
- Nothing open: Sean's on-screen review passed (T004, 2026-12-17 03:00); see the Change log.

## How to run it

After `script_demo_plotRoad` has run once (it sets the path), from the repo root, type:
```
script_demo_plotRoad_pointsXY
```
To open it at a chosen panel, for example the colors by distance (panel 5):
```
demoStartPanel = 5; script_demo_plotRoad_pointsXY
```
The buttons along the bottom play and pause, step back and forward, change panel and change speed; the arrow keys, space, minus and plus do the same; × (or q) ends the demo.

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 7 | The goal; empty axes in meters East and North of the base station | The view (limits, equal scale) is fixed for the whole demo, so the eye goes to what changes |
| 2 of 7 | The base station (+) at (0, 0) | Every XY value in PlotRoad is meters from this point (ENU coordinates) |
| 3 of 7 | `fcn_plotRoad_plotXY(XY, 'k.', figNum)`: every point of the centerline, black dots | One call per data set; the format is a string, as in `plot` |
| 4 of 7 | The same function with a structure format: a thick green line on the first quarter of the points | Any line property (`Color`, `LineStyle`, `LineWidth`, `Marker`) can be set this way |
| 5 of 7 | `fcn_plotRoad_plotXYI([X Y I], format, colormap, figNum)`: each point colored by its distance from the base station, 32 colors | Near the base station (west) dark blue, far east dark red; the color bar is in meters |
| 6 of 7 | `fcn_plotRoad_reduceColorMap(colormap, 5)`: the same points in 5 colors | Each band of distance can be named at a glance ("the far curve is over 450 m away") |
| 7 of 7 | The summary, on the panel 6 figure | Each call returns its plot handles, so the plot can be changed later |

## The idea

Every plotRoad plotting function takes a figure number as its last input and draws into that figure's current axes. A student types:
```
h_points = fcn_plotRoad_plotXY(XY, 'k.', figNum);              % format as a string
h_intensity = fcn_plotRoad_plotXYI([XY I], format, turbo(32), figNum);  % color by a third column, I
fewColors = fcn_plotRoad_reduceColorMap(turbo(32), 5, -1);     % 5 colors; -1: no plot of its own
```
`plotXYI` scales I from its smallest value (first color) to its largest (last color) and gives each point the *nearest* color, drawing one line per color. So the first and last colors cover half-width bands (here about 45 m each) and the middle colors full-width bands; the demo's color bar is drawn to match.

**The data:** `Data/Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat`, variable `XY_data`: the centerline of the Test Track's original lane, 15651 points, in meters East and North of the base station. The intensity, each point's distance from the base station (124 to 486 m), is computed by the demo, not measured; it was chosen because anyone can check it by eye.

Two details of the panel version (measured in Claude's hidden run, 2026-12-17):
- **A hidden color bar in panels 1 to 4** holds the color bar's place, so the plot box keeps one size in every panel and does not jump when the colors appear in panel 5.
- **32 colors in panel 5, not 256.** Each panel is redrawn from scratch whenever the reader steps to it, and `plotXYI` makes one plot per color: 256 colors took about 7 s to draw, 32 about 1.5 s.

## The picture

The summary (panel 7):

![Panel 7: the Test Track centerline in 5 color bands by distance from the base station, from dark blue near the base station to dark red at the far east curve, with a color bar in meters](../Images/DemoExplanation_pointsXY_lastPanel.png)

## Try this

- Change `numberOfBands` to 3 or 8 and watch the bands in panel 6 change.
- In panel 5, replace `turbo(32)` with `parula(32)` (in the settings, `fullColorMap`), or color by another value: the distance along the track, `[0; cumsum(sqrt(sum(diff(centerlineXY).^2,2)))]`.

## Where it is tested

`Functions/script_test_fcn_plotRoad_plotXY.m`, `script_test_fcn_plotRoad_plotXYI.m` and `script_test_fcn_plotRoad_reduceColorMap.m` test the three functions; `script_test_fcn_plotRoad_demoPanels.m` tests the navigator. Claude's hidden check of the demo (2026-12-17, `Project_PlotRoad\scratch\claudeRun_W023_checkDemos.m`): prints nothing, 7 panels, the plot box fixed in every panel, nothing left behind stepping forward and back, the slowest panel 1.5 s to draw.

## Change log
- 2026-12-10, Claude: first written as `Documentation_PlotRoad_DemoPointsXY.md` (W017), one picture per step; T001 passed (Sean, 2026-12-10 15:47: "looks good. It demonstrates several key tools in the repo very quickly and clearly. It motivates it well by using a test track data.").
- 2026-12-17, Claude (W023, Sean's Q034 A): renamed to the template's name and rewritten for the panel demo, in the template's layout (how to run, panel by panel, the idea, one picture, try this, where tested). A setup panel (the base station) is new. The six step pictures (`Images/script_demo_plotRoad_pointsXY_step*.png`) are no longer used.
- 2026-12-17 03:00, Sean (T004 passed, D020): "New demo format looks fine"; each panel's point is plain (may be refined later). Review item closed: each panel's point and the pace (3 s a panel).

## Sources
- Templates repo, `Documents/Documentation_Templates_DemoScripts.md` sections 3 and 6 (the panel demo and its explanation file), read 2026-12-17.
