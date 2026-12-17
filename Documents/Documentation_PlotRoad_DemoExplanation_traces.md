# Demo: plotting traces

*Script `DemoScripts/script_demo_plotRoad_traces.m`, menu option 4 of `script_demo_plotRoad`. Shows `fcn_plotRoad_plotTraceXY` (with `fcn_plotRoad_plotHeadTailXY`, which marks each start and end) and `fcn_plotRoad_plotTraces` on five surveyed lane-marking traces from the PSU Test Track. The rules every demo follows are in the Templates repo, `Documents/Documentation_Templates_DemoScripts.md` (template v1.6).*

**Status:** BUILT as a panel demo, 2026-12-17, Claude (W023, D018), unattended; Sean watched it on screen and passed it (T004, 2026-12-17 03:00, D020). The step-by-step version before it (2026-12-10, W017) was waiting for Sean's look (T002).

## Review now
**(Claude to user)**
- Nothing open: Sean's on-screen review passed (T004, 2026-12-17 03:00); see the Change log.

## How to run it

After `script_demo_plotRoad` has run once (it sets the path), from the repo root, type:
```
script_demo_plotRoad_traces
```
To open it at a chosen panel, for example the zoomed view where trace 2 meets trace 3 (panel 5):
```
demoStartPanel = 5; script_demo_plotRoad_traces
```
The buttons along the bottom play and pause, step back and forward, change panel and change speed; the arrow keys, space, minus and plus do the same; × (or q) ends the demo.

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 7 | The goal; empty axes in meters East and North of the base station | A trace is an *ordered* line of points: where it starts and ends matters |
| 2 of 7 | The 82 surveyed points as black dots, and the base station (+) at (0, 0) | As dots, nothing shows which point comes after which, nor where one trace stops and the next begins |
| 3 of 7 | `fcn_plotRoad_plotTraceXY(traces, format, 0, figNum)`: the 5 traces as white lines | One call draws a whole cell array, one line per cell; on empty axes the background turns grey with a light grid |
| 4 of 7 | The same call with the third input set to 1: each start marked green (a circle and the first segment), each end red (an x and the last segment) | At this scale the marks are small, and each red x hides under the next trace's green circle |
| 5 of 7 | Zoomed in to 50 m across, at the end of trace 2 | Trace 2's red last segment meets trace 3's green first segment: the traces are in order, with no gap |
| 6 of 7 | `fcn_plotRoad_plotTraces(LLA, "LLA", ...)`: trace 2 given in latitude and longitude, drawn as yellow dashes | Its line lies exactly on trace 2 as the demo converted it with the GPS class: the two conversions agree |
| 7 of 7 | The summary, on the full view with the starts and ends marked | `plotTraceLL` and `plotHeadTailLL` do the same on a map (menu demo 7) |

## The idea

A trace is a list of points in the order they were collected: a surveyed lane marking, one lap of a drive. A set of traces is a cell array, one N x 2 array `[East North]` per cell. A student types:
```
lineFormat = struct('Color', [1 1 1], 'LineWidth', 2);          % any line property
fcn_plotRoad_plotTraceXY(traceENU, lineFormat, 1, figNum);      % 1: mark each start (green) and end (red)
fcn_plotRoad_plotTraces(traceLLA{2}, "LLA", lineFormat, [], 0, [], figNum, []);  % LLA in, drawn in meters
```
The inputs of `plotTraces` after the format are: a reference direction (used only for STH plots; empty here), the start/end flag, then three figure numbers: an LLA map, an ENU plot and an STH plot. Only the ENU figure is given (the demo's own), so it draws only there. (Given no figure number at all, it draws an LLA map in figure 678532; Q011.)

**The data:** `Data/ExampleLLAArrays.mat`, variable `LLA_positions_cell_array`: 5 traces of surveyed lane-marking points at the PSU Test Track, 82 points in all, `[latitude longitude altitude]`, converted to meters East and North of the base station with the GPS class.

Details of the panel version (measured in Claude's hidden run, 2026-12-17):
- **The zoomed view keeps the full view's shape:** 50 m across, and as tall as the full view's shape gives, so the plot box keeps its size and shape when the view zooms in (the old version zoomed to a square, which changed the box).
- **Each panel sets its own background.** `plotTraceXY` turns the axes grey only when they are empty, and the navigator clears only what is drawn, not the axes' colors: so panels 1 and 2 set white, and panels 3 to 7 draw the traces first and then set the grey themselves (Sean kept the grey, D013).
- **The legend shows sample lines.** `plotTraceXY` returns its handles as numbers, not line objects, so the legend's entries are invisible lines (NaN) drawn to look the same.

## The picture

The summary (panel 7):

![Panel 7: the five Test Track lane-marking traces as white lines on grey, each start marked by a green circle and each end by a red x, with the base station as a white cross](../Images/DemoExplanation_traces_lastPanel.png)

## Try this

- Change `traceToZoomOn` to 1, 3 or 4 and watch panels 5 and 6 move to that trace's end; change `zoomHalfWidth` to 5 for a closer look at where the two traces meet.
- In panel 6, set the start/end flag of `plotTraces` (its fifth input) to 1, so it marks the start and end itself.

## Where it is tested

`Functions/script_test_fcn_plotRoad_plotTraceXY.m`, `script_test_fcn_plotRoad_plotHeadTailXY.m` and `script_test_fcn_plotRoad_plotTraces.m` test the three functions; `script_test_fcn_plotRoad_demoPanels.m` tests the navigator. Claude's hidden check of the demo (2026-12-17, `Project_PlotRoad\scratch\claudeRun_W023_check_traces.m`, which runs `claudeRun_W023_checkDemos.m` on this demo): prints nothing, 7 panels of one step each, played through in 22.6 s, the plot box fixed in every panel, nothing left behind stepping forward and back (2 axes at every step), no warnings, the slowest panel 0.8 s to draw.

## Change log
- 2026-12-10, Claude: first written as `Documentation_PlotRoad_DemoTraces.md` (W017, menu demo MD4), one picture per step, a 6-step timed demo. Q018 (Claude to Sean): `plotTraceXY` turns the axes grey by itself; keep the grey, or set white? Sean: "A: keep the grey (Recommended)" (D013).
- 2026-12-17, Claude (W023, D018): renamed to the template's name and rewritten for the panel demo, in the template's layout (how to run, panel by panel, the idea, one picture, try this, where tested). A setup panel (the surveyed points as dots, and the base station) is new; the zoomed view keeps the full view's shape. The six step pictures (`Images/script_demo_plotRoad_traces_step*.png`) are no longer used; they are not deleted.
- 2026-12-17 03:00, Sean (T004 passed, D020): "New demo format looks fine"; each panel's point is plain (may be refined later). Review items closed, as built: each panel's point and the pace (3 s a panel); the grey legend from panel 3 on.

## Sources
- Templates repo, `Documents/Documentation_Templates_DemoScripts.md` sections 2, 3 and 6 (the panel demo and its explanation file), read 2026-12-17.
- The finished PlotRoad exemplar, `DemoScripts/script_demo_plotRoad_pointsXY.m` and `Documents/Documentation_PlotRoad_DemoExplanation_pointsXY.md`, 2026-12-17.
- The old example sections for `plotTraceXY`, `plotTraceLL`, `plotTraces` and `plotHeadTailXY/LL` in `script_demo_plotRoad.m` (removed 2026-12-10, Q014 A).
