# Demo: a drive on a map, replayed at the speed you choose

*Script `DemoScripts/script_demo_plotRoad_driveOnMap.m`, menu option 8 of `script_demo_plotRoad`. Shows `fcn_plotRoad_plotDriveOnMap` in each of its views, and its options for drawing inside another window (`Parent=`, `Position=`, `AxesTag=`, `Compact=`) with its output `plotInfo.DrawAtTime`. The rules every demo follows are in the Templates repo, `Documents/Documentation_Templates_DemoScripts.md` (template v1.6).*

**Status:** BUILT 2026-12-19, Claude (W031; Sean's Q077 A, Q078 A, Q079 A, Q080 C; D040, D041). Checked hidden; not yet seen on screen by Sean (T008).

## Review now
**(Claude to user)**
- T008 (below): Sean watches the demo on screen and judges its look and pace, and the replay at 0.25x, 1x and 4x.

## How to run it

After `script_demo_plotRoad` has run once (it sets the path), from the repo root, type:
```
script_demo_plotRoad_driveOnMap
```
To open it at a chosen panel, for example the replay (panel 4):
```
demoStartPanel = 4; script_demo_plotRoad_driveOnMap
```
The buttons along the bottom play and pause, step back and forward, change panel and change speed; the arrow keys, space, minus and plus do the same; × (or q) ends the demo. The street and satellite maps come from the internet: without a connection the maps are blank, but the drive still plots.

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 5 (1 step) | The goal; `View="route"`: the whole route on a street map, each position colored by the car's speed, the orange circle the car at the end | The colorbar is in mph because the drive's `Value` is in mph and `ValueLabel` says so; the function does not convert units |
| 2 of 5 (1 step) | `ShowPanel=true`: speed against distance under the map, with `ReferenceCurves` (a speed plan, and a 50 mph limit drawn as a level line) | `DistanceMarkStep=50` puts a mark every 50 m along the route on the map, and the panel's x ticks are the same distances |
| 3 of 5 (1 step) | `View="follow"`: a camera following the car, drawn to scale from `VehicleSize`, over a satellite map, at the moment of the most steering (t = 7.85 s) | `SteeringDrawGain=4` draws the front wheels at 4 times their angle (here +5.7°), so a small steering angle can be seen |
| 4 of 5 (41 steps, 1 mark) | `View="all"`, replayed: each step moves the car 0.25 s on, with `plotInfo.DrawAtTime(t)`; the maps are made once, on the panel's first step | Each step is shown for 0.25 s at 1.0x, so the replay runs in real time; the slower and faster buttons (0.25x to 4x) change it while it plays. The blue tick on the progress bar (step 25, t = 6.00 s) is where the car first passes 50 mph |
| 5 of 5 (1 step) | The summary: all three views at the end of the drive | One call draws any of the views; `Parent=` and `Position=` put the drawing inside another window, as this demo does |

## The idea

A student types one call per picture:
```
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="route", ValueLabel="Speed (mph)", FigNum=1);
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="follow", VehicleSize=carSize, SteeringDrawGain=4, FigNum=2);
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ...
    ReferenceCurves=referenceCurves, DistanceMarkStep=50, FigNum=3);
plotInfo.DrawAtTime(6);   % the car, its trail and the panel's marker at t = 6 s; the maps are not drawn again
```
`drive` is a structure with `Time`, `X`, `Y` (meters East and North of `referenceLLA`) and `Yaw`, and optional `Value` (the color), `SteeringAngle` and `Station` (distance along the route).

**The data:** made up, so every value is known (Sean's Q077 A): the drive of `script_test_fcn_plotRoad_plotDriveOnMap`'s DEMO case 10003, 10 s near the Reber Building at Penn State, speeding up from about 12 to 78 mph through a gentle curve, steering 0.1 sin(t) rad.

Three details of how the demo draws (measured in Claude's hidden runs, 2026-12-19):
- **Drawn inside the navigator's window.** The navigator's plot axes are ordinary axes, and the views need maps, so each panel hides them and calls `plotDriveOnMap` with `Parent=` (the navigator's figure, used as it is: nothing cleared, no `figure()` call, so the buttons stay) and `Position=` (the space of the hidden axes, stretched down to just above the buttons). Its maps, panel and text boxes are tagged `demoPanels_panelTile` (`AxesTag=`), so the navigator keeps the maps while the panel stays and deletes them when it changes; the demo removes the text boxes itself.
- **A larger window and a compact layout** (Sean's Q080 C). The demo opens its window at 1100 x 900 pixels (smaller if the screen is). The space for the views is still smaller than `View="all"`'s own window (1240 x 800), so the function picks its compact layout: smaller text, no axis names, no tick labels on the camera map, a taller speed panel. A scratch test before (2026-12-19, the navigator's usual 760 x 720 window) showed why: the labels overlapped and the speed panel was 45 pixels tall.
- **The replay keeps its maps.** Building the three views took about 1.7 s; each step after, `DrawAtTime`, took a median of 124 ms (hidden). So at 4x, where a step has 62 ms, the replay is limited by the drawing time, and plays slower than 4x. **[Not yet seen on screen.]**

## The picture

The summary (panel 5). The grey box stands in for the navigator's buttons: a hidden window with buttons cannot be saved as a picture, so the picture is a copy of the window's plots and text at their own places.

![Panel 5: the drive's three views inside the demo's window: on the left the route on a dark street map with distance marks every 50 m and the car at the end; on the right the camera on the car over a satellite map, the car drawn to scale with its trail colored by speed and a colorbar from 0 to 80 mph; underneath, speed against distance rising from about 12 to 78 mph, with a grey speed plan and a dashed 50 mph limit](../Images/DemoExplanation_driveOnMap_lastPanel.png)

## Try this

- Change `replayStep` (in "Settings for this demo") to 0.5 for a replay with half the steps, which keeps up better at 4x, or to 0.1 for a smoother one at 1x.
- Change `windowSize` to `[760 720]` (the other demos' size) to see the compact layout in a small space.
- In panel 3's options, change `SteeringDrawGain` to 1 to see the true steering angle.

## Where it is tested

`Functions/script_test_fcn_plotRoad_plotDriveOnMap.m` tests the function; its TEST case 20008 tests `Parent=`, `Position=`, `AxesTag=`, the compact layout and `DrawAtTime`. `script_test_fcn_plotRoad_demoPanels.m` tests the navigator. Claude's hidden check of the demo (2026-12-19, `Project_PlotRoad\scratch\claudeRun_W031_checkDemo8.m`, which calls `claudeRun_W023_checkDemos.m`): prints nothing; 5 panels, steps 1, 1, 1, 41, 1; played through in about 29 s; draw time per step median 124 ms, slowest 606 ms (building the replay's views); the plot box fixed; at most two map axes at once, and the axes count back to 3 stepping forward and back; no warnings. The pictures' run (`claudeRun_W031_demo8Pictures.m`) found at most one tagged text box in any panel, so none is left behind when the panel changes.

## Tests for the user

### T008: the demo on screen
Setup, in MATLAB from the repo root:
```
script_demo_plotRoad
```
then click "A drive on a map" (option 8) in the menu.
- Panels 1 to 3: does each view read clearly at this size (text, the car, the trail, the colorbar)?
- Panel 4 at 1.0x: does the replay look like real time and move smoothly?
- Panel 4 at 0.25x and at 4x (the minus and plus buttons under Play): is the change of speed what you expect? (At 4x it may play slower than 4x: see "The replay keeps its maps".)
- The window: is 1100 x 900 a good size on your screen, and does it sit well beside the menu?

## Change log
- 2026-12-19, Claude: first written (W031), in the template's layout, with one picture of the last panel (Q034 A).

## Sources
- Sean, 2026-12-18 23:40, the card's origin: "because the speed parameter is exposed, it would be possible for a user to select this in, for example, a replay speed setting on one of the demo menus."
- Sean's answers Q077 A, Q078 A (D040) and Q079 A, Q080 C (D041), 2026-12-19, with the scratch test panel `Project_PlotRoad\scratch\claudeRun_W031_spikePanel.m`.
- `Documents/Documentation_PlotRoad_DriveOnMap.md`, sections 7 and 10 (what `plotDriveOnMap` is and how it was built).
