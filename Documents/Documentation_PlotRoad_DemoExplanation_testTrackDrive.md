# Demo: a Test Track drive, from start to finish

*Script `DemoScripts/script_demo_plotRoad_testTrackDrive.m`, menu option 7 of `script_demo_plotRoad`, the workflow demo. Shows `fcn_plotRoad_plotLL`, `fcn_plotRoad_plotTraceLL` (with `fcn_plotRoad_plotHeadTailLL`), `fcn_plotRoad_plotLLCircle`, `fcn_plotRoad_plotLLI`, `fcn_plotRoad_reduceColorMap`, `fcn_plotRoad_zoomToRegion` and `fcn_plotRoad_animatePlot` used together on one recorded drive. The rules every demo follows are in the Templates repo, `Documents/Documentation_Templates_DemoScripts.md` (template v1.6).*

**Status:** BUILT as a panel demo, 2026-12-17, Claude (W023, D018), unattended; Sean watched it on screen and passed it (T004, 2026-12-17 03:00, D020). The step-by-step version before it (2026-12-10, W017) was not yet run by Sean.

## Review now
**(Claude to user)**
- Nothing open: Sean's on-screen review passed (T004, 2026-12-17 03:00); see the Change log.

## How to run it

After `script_demo_plotRoad` has run once (it sets the path), from the repo root, type:
```
script_demo_plotRoad_testTrackDrive
```
To open it at a chosen panel, for example the replay (panel 7):
```
demoStartPanel = 7; script_demo_plotRoad_testTrackDrive
```
The buttons along the bottom play and pause, step back and forward, change panel and change speed; the arrow keys, space, minus and plus do the same; × (or q) ends the demo. The satellite image comes from the internet: without a connection the map is blank (or a street map), but the data still plot.

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 8 (1 step) | The goal; `fcn_plotRoad_plotLL([], [], figNum)` makes the satellite map of the Test Track and marks the base station (green star) | The map's view stays the same in every panel but the zoom (6), and the map box never moves |
| 2 of 8 (1 step) | The setup: the radio (magenta diamond), placed at the Large Impact Pendulum for illustration | The file holds positions only (1149, converted from ENU meters with the GPS class), so the color later is a computed distance, not a measurement |
| 3 of 8 (1 step) | `fcn_plotRoad_plotTraceLL(LLA, format, 1, figNum)`: the drive in white dots, the start (green circle) and the end (red x) | The third input, 1, marks the start and end; the gaps are messages the vehicle did not record |
| 4 of 8 (1 step) | `fcn_plotRoad_plotLLCircle`: 5 rings around the radio, 100 m apart, out to 500 m | Each ring has one color of `fcn_plotRoad_reduceColorMap(fadingColors, 5)`, innermost first: dark blue near the radio fading to grey far away, as a signal weakens with distance |
| 5 of 8 (1 step) | `fcn_plotRoad_plotLLI([LL I], format, colors, figNum)`: each position colored by its distance band; the legend names the bands | Every dot matches the ring just outside it; past the last ring (400 m and farther), the last color |
| 6 of 8 (1 step) | `fcn_plotRoad_zoomToRegion('Test Track', 'Pendulum', 17, figNum)`: the same map, zoomed in on the radio | 266 of the 1149 positions were within 100 m of it (the dark blue dots); the count is computed in the run |
| 7 of 8 (58 steps, 2 marks) | `fcn_plotRoad_animatePlot('plotLLI', k, ...)`: the drive replayed in time order, 20 positions a frame; the white circle is the vehicle now | The two blue ticks on the progress bar are the two times the vehicle comes within 100 m of the radio: a click near one jumps there, paused |
| 8 of 8 (1 step) | The summary, on the panel 5 map | The six calls together turn a recorded drive into a map of where it passed near a radio |

## The idea

Every plotRoad map function takes a figure number as its last input and draws into that figure's current map axes. A student types:
```
fcn_plotRoad_plotLL([], [], figNum);                                     % the map and the base station
fcn_plotRoad_plotTraceLL(driveLLA, driveFormat, 1, figNum);               % the drive, start and end marked
fcn_plotRoad_plotLLCircle([radioLL 0], 500, ringFormat, bandColors, [5 90], figNum);  % 5 rings
fcn_plotRoad_plotLLI([driveLL bandIntensity], pointFormat, bandColors, figNum);       % color by band
fcn_plotRoad_zoomToRegion('Test Track', 'Pendulum', 17, figNum);          % zoom to the radio
h = fcn_plotRoad_animatePlot('plotLLI', 0, [], [driveLL bandIntensity], pointFormat, bandColors, figNum);
fcn_plotRoad_animatePlot('plotLLI', k, h, [driveLL bandIntensity], pointFormat, bandColors, figNum); % up to point k
```
**Bands, not raw distances:** `plotLLI` scales its intensity from the smallest value to the largest, so raw distances (here up to about 580 m) would not line up with rings at 100 m steps. Each position instead gets the number of its band (0 inside the first ring, 1 between the first and second, and so on, capped at 4), scaled to 0 to 1, so each band is exactly one of the 5 colors, the same as its ring.

**The data:** `Data/SampleCV2XData.mat`, variable `XYdata`: a vehicle's positions at the PSU Test Track, in meters East and North of the base station; rows of NaN (gaps) are dropped, leaving 1149 positions, converted to latitude and longitude with the GPS class. The color is computed, not measured (Sean's Q020 A, D015); with measured data the same calls would show, for example, signal strength.

Three details of the panel version (measured in Claude's hidden runs, 2026-12-17):
- **Map panels draw on a map tile.** The navigator's plot axes are ordinary axes, which `geoplot` cannot draw into, so each map panel hides them and makes map axes (`geoaxes`) in their place, tagged `demoPanels_tile`, which the navigator deletes before the next step. The map box is therefore in the same place in every panel.
- **A legend, not a color bar.** A color bar would shrink the map box in panel 5 only; the bands are named in a legend in the map's lower left corner, on grey while it names the white drive (panels 3 and 4), on white once it names the fading bands.
- **The replay keeps one map for all its frames.** Its map, rings and radio are drawn once, on a map tile tagged `demoPanels_panelTile`, which the navigator keeps while the panel stays; each frame redraws only the positions so far and the vehicle. Before (2026-12-17 night), every frame made a new satellite map, which on Sean's screen kept MATLAB busy long after the demo (bug B007, Sean's Q047 C). Hidden, the median step is now 143 ms.

## The picture

The summary (panel 8):

![Panel 8: the Test Track on a satellite map, with five colored rings around the radio at the Pendulum and each recorded position colored by its distance band, from dark blue inside 100 m fading to grey at 400 m and farther, with a legend naming the bands](../Images/DemoExplanation_testTrackDrive_lastPanel.png)

## Try this

- Move the radio: change `radioLL` (in "The work") to the base station's latitude and longitude, and watch the bands and the zoom's count change (the zoom itself stays on the Pendulum).
- Set `flagReplayOnMap = false` to see the replay in meters East and North of the base station, drawn with `animatePlot('plotXYI', ...)`; or change `pointsPerFrame` to 5 for a slower, finer replay.

## Where it is tested

`Functions/script_test_fcn_plotRoad_plotLL.m`, `script_test_fcn_plotRoad_plotTraceLL.m`, `script_test_fcn_plotRoad_plotLLCircle.m`, `script_test_fcn_plotRoad_plotLLI.m`, `script_test_fcn_plotRoad_reduceColorMap.m`, `script_test_fcn_plotRoad_zoomToRegion.m` and `script_test_fcn_plotRoad_animatePlot.m` test the functions; `script_test_fcn_plotRoad_demoPanels.m` tests the navigator. Claude's hidden check of the demo (2026-12-17, `Project_PlotRoad\scratch\claudeRun_W023_check_testTrackDrive.m`, which calls `claudeRun_W023_checkDemos.m`): prints nothing; 8 panels, steps 1, 1, 1, 1, 1, 1, 58, 1; played through in about 39 s; draw time per step median 195 ms, slowest 476 ms (the summary map; the first map, panel 2, took up to 558 ms in an earlier run); the plot box fixed in every panel; at most one map tile at once, and the axes count steady at 3 stepping forward and back; no warnings. With the replay in meters (`flagReplayOnMap = false`) the median frame was 158 ms and the play-through 35 s.

## Change log
- 2026-12-17 after 04:57, Claude, from Sean's T005b notes: the colors fade from dark blue (near the radio) to grey (far), as a signal's strength fades with distance, made by `reduceColorMap` from a 256-color fade, so the positions still match their rings ("I like how the road point colors match the signals' colors, so keep that"); the replay keeps one map for all its frames (bug B007, Q047 C).
- 2026-12-10, Claude: first written as `Documentation_PlotRoad_DemoTestTrackDrive.md` (W017, menu demo MD7), one picture per step. Q020 (Claude to Sean): the color is a computed distance, since the file holds positions only; keep it, or use a measured CV2X signal file? Sean: "A: keep computed (Recommended)" (D015). Earlier runs: the point colors did not line up with the rings (raw distances), so the colors became distance bands; `plotTraceLL` needs 3 columns.
- 2026-12-17, Claude (W023, D018): renamed to the template's name and rewritten for the panel demo, in the template's layout (how to run, panel by panel, the idea, one picture, try this, where tested). The goal and setup are their own panels; the replay is one panel with one step per frame and marks; the bands are named in a legend instead of a color bar. The seven step pictures (`Images/script_demo_plotRoad_testTrackDrive_step*.jpg`) are no longer used; they are not deleted.
- 2026-12-17 03:00, Sean (T004 passed, D020): "New demo format looks fine"; each panel's point is plain (may be refined later). Review items closed, as built: each panel's point and the pace (3 s a still panel, 0.1 s a replay frame); the replay stays on the satellite map (`flagReplayOnMap = true`; `false` draws it in meters).

## Sources
- Templates repo, `Documents/Documentation_Templates_DemoScripts.md` sections 2, 3 (rule 10, continuous animations) and 6, read 2026-12-17.
- Sean, 2026-12-10 15:47 (one explanation file per demo; the demos motivated by Test Track data), 16:12 ("Start MD2 to MD7").
- Claude's design notes for the menu (MD7, a workflow demo): `C:\Users\snb10\Desktop\Claude\Project_PlotRoad\scratch\Documentation_PlotRoad_demoMenu_DRAFT.md`.
