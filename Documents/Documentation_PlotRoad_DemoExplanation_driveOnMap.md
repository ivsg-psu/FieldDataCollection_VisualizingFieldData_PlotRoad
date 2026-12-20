# Demo: a drive on a map, replayed at the speed you choose

*Script `DemoScripts/script_demo_plotRoad_driveOnMap.m`, menu option 8 of `script_demo_plotRoad`. Shows `fcn_plotRoad_plotDriveOnMap` in each of its views, its options for drawing inside another window (`Parent=`, `Position=`, `AxesTag=`, `Compact=`) with its output `plotInfo.DrawAtTime`, and the navigator's frames by the clock (`FrameFcn`), a method any panel demo can use for a smooth animation. The rules every demo follows are in the Templates repo, `Documents/Documentation_Templates_DemoScripts.md` (template v1.6).*

**Status:** REVIEWED 2026-12-20 01:47: Sean's on-screen test T008b passed (W031; Sean's Q081 B, Q082 A, Q083 B, Q084 A; D042, D043).

## Review now
**(Claude to user)**
- Nothing open. Next, Sean's call: whether the draw-time work (Q082's C) comes next.

## How to run it

After `script_demo_plotRoad` has run once (it sets the path), from the repo root, type:
```
script_demo_plotRoad_driveOnMap
```
To open it at a chosen panel, for example the replay (panel 4):
```
demoStartPanel = 4; script_demo_plotRoad_driveOnMap
```
The buttons along the bottom play and pause, step back and forward, change panel and change speed; the arrow keys, space, minus and plus do the same; × (or q) ends the demo. The street and satellite maps come from the internet: without a connection the maps are blank, but the drive still plots. The drive itself is saved in `Data/DriveOnMap_ReberToCreamery.mat`, so nothing about it is queried live.

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 5 (1 step) | The goal; `View="route"`: the simulated drive on campus roads from the Reber Building to the Berkey Creamery (59 s, 1473 m), each position colored by speed, on a street map | `Places=` writes the two names; `RouteLatLon=` draws the road route under the drive. The colorbar is in mph because the drive's `Value` is in mph and `ValueLabel` says so; the function does not convert units |
| 2 of 5 (1 step) | `ShowPanel=true`: speed against distance under the map, with `ReferenceCurves`: the model's plan (the fastest its tires allow) and the posted 15 mph limit, dashed | A simulation only: the model reaches 91 mph against the 15 mph limit, and the panel shows both. `DistanceMarkStep=200` puts a mark every 200 m along the route, matched by the panel's x ticks |
| 3 of 5 (1 step) | `View="follow"`: a camera following the car, drawn to scale from `VehicleSize` (the Prius's own sizes, from the saved vehicle parameters), over a satellite map, at the moment of the most steering (t = 34.9 s) | `SteeringDrawGain=4` draws the front wheels at 4 times their angle (here 0.12 rad, 7°), so the steering can be seen |
| 4 of 5 (60 steps, 2 marks) | `View="all"`, replayed: each step is 1 s of the drive; between steps the navigator keeps drawing the moment its clock has reached (frames by the clock, the panel's `FrameFcn`), each with `plotInfo.DrawAtTime(t)`. The maps are made once, on the panel's first step | At 1.0x the replay runs in real time; the slower and faster buttons (0.25x to 4x) change it while it plays. The blue ticks on the progress bar mark the most steering (step 36) and the top speed (step 51, 91 mph) |
| 5 of 5 (1 step) | The summary: all three views at the end of the drive | One call draws any of the views; `Parent=` and `Position=` put the drawing inside another window, and `DrawAtTime`, called from a `FrameFcn`, replays it smoothly |

## The idea

A student types one call per picture:
```
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="route", ValueLabel="Speed (mph)", FigNum=1);
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="follow", VehicleSize=carSize, SteeringDrawGain=4, FigNum=2);
plotInfo = fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ...
    ReferenceCurves=referenceCurves, DistanceMarkStep=200, FigNum=3);
plotInfo.DrawAtTime(30);   % the car, its trail and the panel's marker at t = 30 s; the maps are not drawn again
```
`drive` is a structure with `Time`, `X`, `Y` (meters East and North of `referenceLLA`) and `Yaw`, and optional `Value` (the color), `SteeringAngle` and `Station` (distance along the route).

**The data:** `Data/DriveOnMap_ReberToCreamery.mat` (Sean's Q081 B, Q083 B, Q084 A), made by VDClass from its demo `script_demo_VD_osmRouteDrive.m` (VDClass commit af1d5b3, 2026-12-19): the road route from the Reber Building (where the team's engineers work) to the Berkey Creamery (ice cream), found in a saved OpenStreetMap extract, driven by VDClass's 7-degree-of-freedom model of a 2013 Toyota Prius as fast as its tires allow, sampled every 0.05 s. Map data © OpenStreetMap contributors (ODbL); the demo writes that credit under the maps. The demo resamples the drive to every 0.02 s (`resampleStep`), so that each frame between steps shows a new moment even at 0.25x.

## The method: frames by the clock (for any panel demo)

Sean's goal for this rework (Q082, 2026-12-19): "The goal is to demonstrate a process that would work well for others, generally." The process, in the navigator `fcn_plotRoad_demoPanels`:

1. **Why a replay jumped.** A navigator step is one picture shown for its `Seconds`. The first version of this demo moved the car 0.25 s per step, so at 1x it showed 4 pictures a second, and at 0.25x the same pictures 1 second apart (Sean, T008: "jumping from position to position more slowly ... a 2 out of 10"). At 4x the steps came faster than they could be drawn, so pictures came as fast as the computer drew them (about 8 a second): that looked best ("an 8 or 9"), though it played slower than 4x.
2. **The fix: draw as fast as possible at every speed, and show the moment the clock has reached.** A panel may give a `FrameFcn`, called as `frameLines = FrameFcn(axesHandle, stepIndex, fraction)`. While playing, between one step and the next, the navigator calls it again and again, each time with how far its clock has gone through the step at the playing speed (`fraction`, above 0 and below 1). The frame function draws the moment between step k and step k+1 that the fraction names. The step's own picture (`DrawFcn`) is unchanged, and is all a paused or stepping reader sees.
3. **What a frame function must do.** Only move what moves (the axes are not cleared between frames), so the costly parts (maps) are made once, as panel tiles (`demoPanels_panelTile`). Here: `fcn_INTERNAL_drawFrame` calls the stored `DrawAtTime(time(k) + fraction*replayStep)`.
4. **Choose long steps.** A step's full drawing (narration, progress bar, legend placement) costs more than a frame (here about 0.18 s against 0.12 s, hidden). With short steps, the full drawings use up the time and no frames fit, mostly at 4x. Long steps (1 s here) leave the time to the frames. Step back and forward then move 1 s.
5. **Give the frames data finer than a frame.** At 0.25x and about 10 frames a second, a frame moves the drive about 0.025 s; with the saved 0.05 s rows, every other frame would repeat a row (`DrawAtTime` shows the nearest row). The demo resamples to 0.02 s; this cost no drawing time (measured below).

**Measured** (Claude's hidden runs, 2026-12-20; `Project_PlotRoad\scratch\claudeRun_W031_frameRate.m` and `claudeRun_W031_drawCost.m`), the replay between 8 s and 18 s after it opens:

| Speed | Before (one picture per step, 0.25 s steps) | Frames by the clock, 1 s steps |
|---|---|---|
| 0.25x | 1 picture per second, each 0.25 s of drive | 10.9 frames per second, each 0.02 s of drive; plays at about 0.2x |
| 1x | 4 pictures per second, each 0.25 s | 9.5 frames per second (and 1 step), each about 0.1 s; plays at about 0.9x |
| 4x | about 8 per second (as fast as drawn), playing slower than 4x | 6.3 frames and about 3 steps per second; plays at about 3.1x, each picture about 0.33 s of drive |

One `DrawAtTime` with a `drawnow` took a median of 117 to 147 ms (about 70 to 100 ms of it setting the plot's data, the rest drawing), the same with 1187 or 2966 rows, with or without a basemap. That draw time is now the limit on smoothness at every speed: making it shorter is the next step (Q082's C), after Sean's evaluation. **[Measured hidden; on screen the drawing may take longer.]**

**Where a frame's time goes** (Claude's hidden profile, 2026-12-20, Sean's Q087 A; `claudeRun_W031_profileDraw.m`, `claudeRun_W031_limitsRead.m`, `claudeRun_W031_warmTiles.m` in `Project_PlotRoad\scratch\`):
- PlotRoad's own drawing code is quick: the route, the panel, the car's outline and the ticks take about 5 ms a frame together.
- The camera map's new satellite tiles cost the most. The profiler put 72 ms a frame on reading the map's limits back, but a test showed the read is only where the wait lands: on paths with fresh tiles, moving a bare satellite map took a median of 34 to 98 ms with or without the read, with single moves of 0.6 to 1.8 s (the map-loading jumps); over tiles already loaded, 25 ms.
- With the tiles already loaded, a demo 8 frame took a median of 90 ms (101 ms on fresh tiles), none over 200 ms (3 of 120 on fresh tiles), 11.1 frames a second (9.0). So loading the route's tiles ahead would remove the jumps, but add only about 20% more frames.
- The rest of the 90 ms is MATLAB's own graphics work each frame: drawing (about 37 ms), the basemap's credit line recomputed for each new map view (about 18 ms), and the layout of the axes, toolbars, legend and colorbar (about 15 to 20 ms). Whether that can be trimmed is not yet known.

**On screen** (Sean's T008b, 2026-12-20 01:47): 7, 8 and 8 of 10 at 0.25x, 1x and 4x, against 2, 6 and 8 or 9 before: "all are pretty good, and seem to be better than before. Not completely smooth, a few map-loading jumps here/there, but good enough to seem like a live playback in areas where not jumping." 4x "is a little slow, but not bad."

## The picture

The summary (panel 5). The grey box stands in for the navigator's buttons: a hidden window with buttons cannot be saved as a picture, so the picture is a copy of the window's plots and text at their own places.

![Panel 5: the drive's three views inside the demo's window: on the left the route from the Reber Building to the Berkey Creamery on a dark street map, colored by speed, with distance marks every 200 m; on the right the camera on the car over a satellite map at the end of the drive, with a colorbar from 0 to 100 mph; underneath, speed against distance along the 1473 m route, rising to about 90 mph three times, with a grey plan and the dashed 15 mph posted limit; the OpenStreetMap credit under the maps](../Images/DemoExplanation_driveOnMap_lastPanel.png)

## Try this

- Change `replayStep` (in "Settings for this demo") to 0.25 to see the cost of short steps: at 4x almost no frames fit between them.
- Remove the panel's frame function (the last input of panel 4's `fcn_INTERNAL_makePanel`, `drawReplayFrame`, set to `[]`) to see the replay as one still picture per step, as before T008.
- Change `resampleStep` to 0.05 (the saved data's own spacing) and watch the replay at 0.25x for repeated frames.
- Change `windowSize` to `[760 720]` (the other demos' size) to see the compact layout in a small space.

## Where it is tested

- `Functions/script_test_fcn_plotRoad_demoPanels.m`, TEST case 20017: a panel's `FrameFcn` is called several times in each 0.3 s step while playing, with fractions between 0 and 1 that grow with the clock; never while paused or stepping; not at all when a step's time is used up by its drawing; a `FrameFcn` that is not a function handle is an error. Passed 2026-12-19 (33.1 s, hidden).
- `Functions/script_test_fcn_plotRoad_plotDriveOnMap.m`, TEST case 20008: `Parent=`, `Position=`, `AxesTag=`, the compact layout and `DrawAtTime`.
- Claude's hidden check of the demo (2026-12-20, `Project_PlotRoad\scratch\claudeRun_W031_checkDemo8.m`, which calls `claudeRun_W023_checkDemos.m`): prints nothing; 5 panels, steps 1, 1, 1, 60, 1; played through in 80 s; draw time per step median 216 ms, slowest 1016 ms (building the replay's views); the plot box fixed; at most two map axes at once, and the axes count back to 3 stepping forward and back; no warnings. The pictures' run (`claudeRun_W031_demo8Pictures.m`) found one tagged text box in the route panels and two in the camera panels (the camera's line and the map credit), the same at every step, so none is left behind.

## Tests for the user

None open. To watch the demo again: run `script_demo_plotRoad` from the repo root, then click "A drive on a map" (option 8).

## Change log
- 2026-12-19, Claude: first written (W031), in the template's layout, with one picture of the last panel (Q034 A).
- 2026-12-20, Claude: reworked after T008: the saved campus drive from VDClass (Q081 B, Q083 B, Q084 A), frames by the clock with 1 s steps and the drive resampled to 0.02 s (Q082 A); the method and its measurements written up for other demos; new picture; T008b.
- 2026-12-19 22:54, T008 (the first version on screen), Sean: panels 1 to 3 clear; window 1100 x 900 "Works perfectly"; the made-up drive went through buildings; the replay jumped (0.25x a 2, 1x a 6, 4x an 8 or 9 of 10). Led to D042 and D043.
- 2026-12-20 01:47, T008b (the rework on screen: is the campus drive right; smoothness at 0.25x, 1x, 4x on 0 to 10; does each speed feel like the speed shown), Sean: "1: good. 2: 7, 8, 8 - all are pretty good, and seem to be better than before. Not completely smooth, a few map-loading jumps here/there, but good enough to seem like a live playback in areas where not jumping. 3: 4x is a little slow, but not bad." Passed.

## Sources
- Sean, 2026-12-18 23:40, the card's origin: "because the speed parameter is exposed, it would be possible for a user to select this in, for example, a replay speed setting on one of the demo menus."
- Sean's answers Q077 A, Q078 A (D040) and Q079 A, Q080 C (D041), 2026-12-19, with the scratch test panel `Project_PlotRoad\scratch\claudeRun_W031_spikePanel.m`.
- Sean's T008, 2026-12-19 22:54, and answers Q081 B, Q082 A (D042), Q083 B, Q084 A (D043).
- VDClass's receipt for request REQ_PlotRoad_W033 (2026-12-19 23:14): how the drive was made, and its fields.
- `Documents/Documentation_PlotRoad_DriveOnMap.md`, sections 7 and 10 (what `plotDriveOnMap` is and how it was built).
