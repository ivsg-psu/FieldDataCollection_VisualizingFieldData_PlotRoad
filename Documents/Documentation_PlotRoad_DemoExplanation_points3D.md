# Demo: plotting points in 3D

*Script `DemoScripts/script_demo_plotRoad_points3D.m`, menu option 2 of `script_demo_plotRoad`. Shows `fcn_plotRoad_plotXYZ` and `fcn_plotRoad_plotXYZI` on lane-marking points surveyed at the PSU Test Track. The rules every demo follows are in the Templates repo, `Documents/Documentation_Templates_DemoScripts.md` (template v1.6).*

**Status:** BUILT as a panel demo, 2026-12-17, Claude (W023, D018), unattended; not yet seen on screen by Sean. The step-by-step version before it was built 2026-12-10 (W017, menu demo MD2).

## Review now
**(Claude to user)**
- Whether each panel's point is plain from its figure and narration, and the pace (3 s a panel at 1.0x): Sean's on-screen review of the panel demos (the T-step on card #1, W023).
- The base station is drawn on the floor of the box, not at its true height: the points are 22.6 m above it, and with it in the box the 3 m of height change was lost in empty space (seen in Claude's first hidden run). The legend says so. Is that clear enough?
- Panel 4 of 7: is a 50-times stretch of the Up axis a fair way to show 3 m of height change? (carried over from the step-by-step version)

## How to run it

After `script_demo_plotRoad` has run once (it sets the path), from the repo root, type:
```
script_demo_plotRoad_points3D
```
To open it at a chosen panel, for example the stretched Up axis (panel 4):
```
demoStartPanel = 4; script_demo_plotRoad_points3D
```
The buttons along the bottom play and pause, step back and forward, change panel and change speed; the arrow keys, space, minus and plus do the same; × (or q) ends the demo.

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 7 | The goal; empty 3D axes in meters East, North and Up | The view (limits, viewing angle) is fixed for the whole demo, so the eye goes to what changes |
| 2 of 7 | The base station (+) at (0, 0), drawn on the floor of the box | Every value is meters from this point (ENU); the points are 22.6 m above it, so it is drawn on the floor, and the legend says so |
| 3 of 7 | `fcn_plotRoad_plotXYZ(XYZ, 'k.-', figNum)`: the 5 traces in black, one call each, at equal scale | One call per data set, the format a string as in `plot`; at equal scale the traces look flat |
| 4 of 7 | The same lines with the Up axis stretched 50 times | Only the axes change (`DataAspectRatio`): the 3.1 m rise over 528 m can now be seen |
| 5 of 7 | `fcn_plotRoad_plotXYZI([X Y Z I], format, colormap, figNum)`: each point colored by its height, 32 colors | With I = Z, the color says the same as the Up axis: a check that the colors are right; the color bar is in meters |
| 6 of 7 | The same function with I = the trace number, 5 colors (`lines(5)`) | I can be any value: each surveyed piece has its own color |
| 7 of 7 | The summary, on the panel 6 figure | Each call returns its plot handles, so the plot can be changed later |

## The idea

`fcn_plotRoad_plotXYZ` and `fcn_plotRoad_plotXYZI` are the 3D versions of `plotXY` and `plotXYI` (menu demo 1): they take a figure number as their last input and draw into that figure's current axes. A student types:
```
h_trace = fcn_plotRoad_plotXYZ(XYZ, 'k.-', figNum);                     % format as a string
h_colors = fcn_plotRoad_plotXYZI([XYZ I], format, turbo(32), figNum);   % color by a fourth column, I
set(gca, 'DataAspectRatio', [1 1 1/50]);                                % stretch Up 50 times
```
`plotXYZI` scales I from its smallest value (first color) to its largest (last color) and gives each point the *nearest* color, drawing one line per color used. So the first and last colors cover half-width bands; the demo's color bar is drawn to match.

**The data:** `Data/ExampleLLAArrays.mat`, variable `LLA_positions_cell_array`: 5 traces of surveyed lane-marking points at the PSU Test Track, 82 points in all, each `[latitude longitude altitude]`. The demo converts them to meters East, North and Up of the Test Track base station with the GPS class (GPSClass library, `WGSLLA2ENU`). Both intensities (the height, the trace number) come from the data itself, so they can be checked by eye.

Three details of the panel version (Claude's hidden run, 2026-12-17):
- **The base station on the floor.** East and North limits include the base station; the Up limits are the points' height range plus 10%. With the base station's true height in the box, the Up axis ran from 0 to 26 m and the stretched panels showed mostly empty space.
- **A hidden color bar in panels 1 to 4** holds the color bar's place, so the plot box keeps one size in every panel and does not jump when the colors appear in panel 5.
- **32 colors for the height, not 256.** Each panel is redrawn from scratch whenever the reader steps to it, and `plotXYZI` makes one plot per color used; with 32 colors panel 5 draws in under 1 s.

## The picture

The summary (panel 7):

![Panel 7: the five surveyed traces in 3D with the Up axis stretched 50 times, each trace in its own color, the base station marked on the floor of the box, and a color bar of trace numbers](../Images/DemoExplanation_points3D_lastPanel.png)

## Try this

- Change `verticalStretch` to 10 or 200 and compare panels 3 and 4.
- In panel 5, color by another value: the distance along the traces, `[0; cumsum(sqrt(sum(diff(allENU).^2,2)))]`, in place of the height (`allENU(:,3)`) in `fcn_INTERNAL_drawScene`.

## Where it is tested

`Functions/script_test_fcn_plotRoad_plotXYZ.m` and `script_test_fcn_plotRoad_plotXYZI.m` test the two functions; `script_test_fcn_plotRoad_demoPanels.m` tests the navigator. Claude's hidden check of the demo (2026-12-17, `Project_PlotRoad\scratch\claudeRun_W023_check_points3D.m`, which calls `claudeRun_W023_checkDemos.m`): prints nothing, 7 panels, played through in 22.8 s, the plot box fixed in every panel, the axes count steady (2) stepping forward and back, no warnings, the slowest panel (5 of 7) 0.85 s to draw.

## Change log
- 2026-12-10, Claude: first written as `Documentation_PlotRoad_DemoPoints3D.md` (W017, menu demo MD2), a step-by-step demo with one picture per step; not yet run by Sean.
- 2026-12-17, Claude (W023, D018, Sean's Q034 A): renamed to the template's name and rewritten for the panel demo, in the template's layout (how to run, panel by panel, the idea, one picture, try this, where tested). A setup panel (the base station, drawn on the floor of the box) is new; the height colormap went from 256 to 32 colors. The six step pictures (`Images/script_demo_plotRoad_points3D_step*.png`) are no longer used.

## Sources
- Templates repo, `Documents/Documentation_Templates_DemoScripts.md` sections 2, 3 and 6 (the panel demo and its explanation file), read 2026-12-17.
- The old example sections for `plotXYZ` and `plotXYZI` in `script_demo_plotRoad.m` (removed 2026-12-10, Q014 A), the source of the first version.
