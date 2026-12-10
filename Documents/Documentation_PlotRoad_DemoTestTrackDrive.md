# Demo: a Test Track drive (`DemoScripts/script_demo_plotRoad_testTrackDrive.m`)

*What each step of the demo shows, step by step, with the figure at the end of each step. One file like this per menu demo (D012). The menu itself: `script_demo_plotRoad.m`, section "The demo menu".*

**Status:** BUILT, 2026-12-10, Claude (W017, menu demo MD7, the workflow demo). Not yet run by Sean.

## Review now
**(Claude to user)**
- The pictures in section 3: one per step, saved from Claude's hidden run of the demo itself (2026-12-10). JPEG, as in menu demo 3 (a satellite map is about 700 kB as PNG).
- Section 1, "The color": the data file holds positions only, so the color is a computed distance to a radio placed at the Pendulum for illustration. If there is a file with measured CV2X signal values that may be committed, the same steps could show real signal strength instead.

## 1. What it is for
The last demo in the menu: the functions of demos 1 to 6 used together, as in a typical study. From one recorded drive to a picture of where a roadside radio could reach it:
1. the map and base station (`fcn_plotRoad_plotLL`);
2. the drive as a trace with its start and end marked (`fcn_plotRoad_plotTraceLL`, with `fcn_plotRoad_plotHeadTailLL`);
3. rings around the radio (`fcn_plotRoad_plotLLCircle`);
4. each position colored by its distance band (`fcn_plotRoad_plotLLI`, `fcn_plotRoad_reduceColorMap`);
5. a zoom to the radio (`fcn_plotRoad_zoomToRegion`);
6. the drive replayed in time order (`fcn_plotRoad_animatePlot` with `'plotLLI'`).

**Data:** `Data/SampleCV2XData.mat`, variable `XYdata`: a vehicle's positions at the PSU Test Track, in meters East and North of the base station; rows of NaN (gaps) are dropped, leaving 1149 positions, converted to latitude and longitude with the GPS class.

**The color** is computed, not measured: each position's distance to the radio, put into 100 m bands (the same bands as the rings), with positions past the last ring (400 m and farther) in the last band. The radio's place, the Large Impact Pendulum, is chosen for illustration.

## 2. Assertion-evidence, as used here
As in menu demo 1 (`Documentation_PlotRoad_DemoPointsXY.md`, section 2): each step's title is one claim, starting "A Test Track drive:"; the subtitle (the data) stays the same; the figure is the evidence; the Command Window shows nothing. The map's limits stay the same in steps 1 to 4 and 6; step 5 is the zoom. Pace: 2 s per step (`secondsPerStep`); the replay in step 6 moves 10 positions a frame, 0.02 s apart.

## 3. The steps

| Step | Claim (title, after "A Test Track drive:") | Evidence (what changes) |
|---|---|---|
| 1 | from a recorded drive to a picture of where a roadside radio could reach it, in five calls; first, the map and base station (green star) | the satellite map; the base station |
| 2 | `fcn_plotRoad_plotTraceLL` draws the 1149 recorded positions (white), converted from ENU meters, with the start marked green and the end red | the drive in white dots on the track |
| 3 | `fcn_plotRoad_plotLLCircle` draws 5 rings around the radio, 100 m apart, out to 500 m, each band in its own color | 5 colored rings around the Pendulum |
| 4 | `fcn_plotRoad_plotLLI` colors each position by its distance band to the radio (computed), so a point between two rings takes the outer ring's color | the white dots hidden; positions in the rings' colors; color bar in meters |
| 5 | zoomed in on the radio with `fcn_plotRoad_zoomToRegion`: 266 of the 1149 positions were within 100 m of it | the map zoomed to the Pendulum |
| 6 | `fcn_plotRoad_animatePlot('plotLLI', k, ...)` replays the drive in time order: the colors show when the vehicle came near the radio | the full map; the colored positions appear in the order they were recorded |
| 7 | plotLL, plotTraceLL, plotLLCircle, plotLLI, zoomToRegion and animatePlot together turn a recorded drive into a map of where it passed near a radio | the step 6 figure; subtitle: how to end the demo |

### 3.1 Step by step

**Step 1. The map.** As in menu demo 3: the first `plotLL` call, with no data, makes the map axes, loads the satellite image and marks the base station.

![Step 1: the satellite map of the Test Track, with the base station](../Images/script_demo_plotRoad_testTrackDrive_step1.jpg)

**Step 2. The drive.** `plotTraceLL` takes `[latitude longitude altitude]` and draws the positions as one trace; its flag `1` marks the first position green and the last red (the two are close together, at the east end, where the drive started and stopped). The gaps in the line are messages the vehicle did not record.

![Step 2: the drive in white dots, following the track](../Images/script_demo_plotRoad_testTrackDrive_step2.jpg)

**Step 3. Rings around the radio.** 5 rings, 100 m apart, out to 500 m, in 5 colors from `turbo` (`reduceColorMap(turbo(256), 5)`), the innermost first.

![Step 3: five rings around the Pendulum](../Images/script_demo_plotRoad_testTrackDrive_step3.jpg)

**Step 4. Color by distance band.** Each position gets the number of the band it is in (0 inside the first ring, 1 between the first and second, and so on, capped at 4), scaled to 0 to 1. `plotLLI` then gives each band exactly one of the 5 colors, the same as its outer ring: the evidence is that every dot matches the ring just outside it. The color bar shows the same bands, in meters.

![Step 4: each position in its ring's color](../Images/script_demo_plotRoad_testTrackDrive_step4.jpg)

**Step 5. Zoomed in on the radio.** `zoomToRegion('Test Track', 'Pendulum', 17, figNum)`. The count in the title (266 positions within 100 m) is computed in the run.

![Step 5: zoomed in on the Pendulum](../Images/script_demo_plotRoad_testTrackDrive_step5.jpg)

**Step 6. The replay.** `animatePlot` with `'plotLLI'`: `timeIndex` 0 draws the colored points and returns one handle per color; each later call shows only the points up to `timeIndex`. Watching it shows when, in the drive, the vehicle came near the radio (the dark purple passes).

![Step 6: the last frame of the replay: every position shown](../Images/script_demo_plotRoad_testTrackDrive_step6.jpg)

**Step 7. The summary.** The figure from step 6 stays. A key press or a click in the figure ends the demo and closes the figure (B002, Q016 A).

![Step 7: the summary claim, and how to end the demo](../Images/script_demo_plotRoad_testTrackDrive_step7.jpg)

## 4. How it is built, and why
- **Bands, not raw distances:** `plotLLI` scales its intensity from the smallest value to the largest, so raw distances (here up to about 580 m) would not line up with rings at 100 m steps. Giving it the band number makes each band exactly one color, the same as its ring.
- The map's limits are put back after each call (`geolimits`), as in menu demo 3.

## 5. Plan
1. Sean's look at the pictures above, and the answer to the data question in "Review now".

## Tests for the user
- T002 (Sean runs menu demos 2 to 7 and judges them: pace, whether each claim is plain from its figure): its steps are in `Documents/Claude/work_queue.md`, "Waiting on the user".

Code checks (no person needed), Claude's hidden test `C:\Users\snb10\Desktop\Claude\Project_PlotRoad\scratch\claudeRun_W017_testDemos.m`, 2026-12-10: the demo runs without error, prints nothing, saves exactly 7 step pictures, and leaves one figure, named "Demo: a Test Track drive".

## Open questions

### Question list
(none numbered yet; the data question is in "Review now")

## Change log
- 2026-12-10, Claude: file written (W017), with the step pictures from the demo's own run. Earlier runs: the point colors did not line up with the rings (raw distances), so the colors became distance bands; `plotTraceLL` needs 3 columns.

## Sources
- Sean, 2026-12-10 15:47 (one step-by-step file per demo; the demos motivated by Test Track data), 16:12 ("Start MD2 to MD7").
- Claude's design notes for the menu (MD7, a workflow demo): `C:\Users\snb10\Desktop\Claude\Project_PlotRoad\scratch\Documentation_PlotRoad_demoMenu_DRAFT.md`.
