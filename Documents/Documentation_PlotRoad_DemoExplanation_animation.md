# Demo: animating road data

*Script `DemoScripts/script_demo_plotRoad_animation.m`, menu option 6 of `script_demo_plotRoad`. Shows `fcn_plotRoad_animatePlot`, `fcn_plotRoad_calcRectangleXYZ`, `fcn_plotRoad_animateHandlesDataSlide` and `fcn_plotRoad_animateHandlesOnOff` on one recorded lap of the PSU Test Track. The rules every demo follows are in the Templates repo, `Documents/Documentation_Templates_DemoScripts.md` (template v1.6; continuous animations: section 3, rule 10).*

**Status:** BUILT as a panel demo, 2026-12-17, Claude (W023, D018), unattended; Sean watched it on screen and passed it (T004, 2026-12-17 03:00, D020). The step-by-step version before it (2026-12-10) was waiting on Sean's T002.

## Review now
**(Claude to user)**
- Nothing open: Sean's on-screen review passed (T004, 2026-12-17 03:00); see the Change log.

## How to run it

After `script_demo_plotRoad` has run once (it sets the path), from the repo root, type:
```
script_demo_plotRoad_animation
```
To open it at a chosen panel, for example the car outline (panel 4):
```
demoStartPanel = 4; script_demo_plotRoad_animation
```
The buttons along the bottom play and pause, step back and forward, change panel and change speed; the arrow keys, space, minus and plus do the same; × (or q) ends the demo. In panels 3 to 5, a click on a blue tick of the progress bar jumps to that moment, paused.

## Panel by panel

| Panel | Steps (marks) | What it shows | What to notice |
|---|---|---|---|
| 1 of 7 | 1 | The goal; the whole path in light grey | The grey path stays under every panel, so each animation can be followed against it |
| 2 of 7 | 1 | The setup: the start (green), the roadside radio (star), with a legend | 1098 points over 1547 m; each frame moves 15 points (75 frames). The radio is placed at the Large Impact Pendulum, for illustration |
| 3 of 7 | 75 (2) | `fcn_plotRoad_animatePlot('plotXY', k, h, data, format, [], figNum)`: the black trail up to point k, a red dot at its head | The trail grows in time order; the narration gives k and the distance driven |
| 4 of 7 | 75 (2) | `fcn_plotRoad_calcRectangleXYZ(center, [4.8 1.9], heading, [], -1)`: a red car outline at point k, turned to its heading | The view (118 m by 70 m) follows the car; the outline turns through each curve; the narration gives the heading |
| 5 of 7 | 75 (2) | `fcn_plotRoad_animateHandlesDataSlide(k, handles, X, Y, color, figNum)`: a comet of 8 styled handles, with light blue dots behind | Small and pale at the tail, large and dark at the head; each call leaves one dot |
| 6 of 7 | 24 | `fcn_plotRoad_animateHandlesOnOff(k, rings, X, Y, 8, figNum)`: 3 of 24 rings on around the radio | Each call turns on every 8th ring, one ring further out, and turns off the last ones: the rings seem to spread |
| 7 of 7 | 1 | The summary: the trail at its end, the comet and its dots, the rings and the radio, with a legend | Each call draws one time step; the student's loop sets the pace (here the demo's buttons do) |

The marks in panels 3 to 5 are the frames where the vehicle is at the west end and at the east end of the track (its smallest and largest East value), the two curves.

## The idea

Outside a demo, each animate function is called once per time step in the student's own loop, and each call moves or switches plot handles that already exist. A student types:
```
% A growing trail: k = 0 draws the plot and returns its handle
h_trail = fcn_plotRoad_animatePlot('plotXY', 0, [], [XY zeros(N,1)], format, [], figNum);
for k = 1:N
    fcn_plotRoad_animatePlot('plotXY', k, h_trail, [XY zeros(N,1)], format, [], figNum);
    drawnow; pause(0.02);
end

% A car outline at point k and heading (radians from East); -1: no plot
corners = fcn_plotRoad_calcRectangleXYZ(XY(k,:), [4.8 1.9], heading(k), [], -1);

% A comet: 8 empty handles made first, then one call per time step
fcn_plotRoad_animateHandlesDataSlide(k, double(h_comet), X, Y, [0.6 0.8 1], figNum);

% Rings: 24 empty rings made first, then one call per time step
fcn_plotRoad_animateHandlesOnOff(k, double(h_rings), ringX, ringY, 8, figNum);
```
The data need three columns for `animatePlot` (the third, an intensity, is used only by `'plotXYI'`), so a column of zeros is added. The two handle functions take the handles as numbers: `double(handles)`.

**In the panel version, the navigator owns time.** Each frame is drawn from scratch into cleared axes, so it can be shown again, stepped back to, or jumped to from a mark. Each frame therefore makes its handles and then makes the ONE call for its own time step: the `k = 0` call then the call for k (trail); the 8 empty comet handles, the light blue dots the earlier calls would have left, then the call for k (comet); the 24 empty rings, then the call for k (rings). No plotRoad function was changed: each call already sets its handles for its time step k, without a loop of its own.

**The data:** `Data/SampleCV2XData.mat`, variable `XYdata`: a vehicle's positions at the PSU Test Track, in meters East and North of the base station. NaN rows (gaps) and exact repeats are dropped: one lap, 1098 points over 1547 m (Q021 A, D014).

Details of the panel version (measured in Claude's hidden runs, 2026-12-17):
- **No legend in the animation frames** (template rule 10): the setup and summary panels have one.
- **The car's view has the same shape as the full view** (width over height), so the plot box keeps one size in every panel.
- **Frames of 0.1 s, 15 points each.** A frame takes about 40 to 60 ms to draw (median: trail 50, car 39, comet 57, rings 56 ms; slowest 131 ms) and the navigator about 35 ms more. At first the demo used 0.05 s frames and 10 points each (111 frames): a frame then took about 90 ms, nearly twice its time, so the frames were made fewer and longer.

## The picture

The summary (panel 7):

![Panel 7: the Test Track lap in dark grey (the trail at its end), the blue comet at the end of the lap with light blue dots behind it, three rings around the roadside radio's star](../Images/DemoExplanation_animation_lastPanel.png)

## Try this

- Change `pointsPerFrame` to 5 and `secondsPerFrame` to 0.1: smoother motion, three times as many frames.
- Change `ringSpacingOn` to 6 or 12 (keep it a divisor of `numberOfRings`) and watch more or fewer rings spread at once in panel 6.

## Where it is tested

`Functions/script_test_fcn_plotRoad_animatePlot.m`, `script_test_fcn_plotRoad_calcRectangleXYZ.m`, `script_test_fcn_plotRoad_animateHandlesDataSlide.m` and `script_test_fcn_plotRoad_animateHandlesOnOff.m` test the four functions; `script_test_fcn_plotRoad_demoPanels.m` tests the navigator. Claude's hidden check of the demo (2026-12-17, `Project_PlotRoad\scratch\claudeRun_W023_check_animation.m`): prints nothing, 7 panels with steps 1, 1, 75, 75, 75, 24, 1; the plot box fixed in every step; nothing left behind stepping forward and back; no warnings; a step (drawing plus the navigator) median 102 ms, slowest 381 ms (a still panel with a legend); played through in about 41 s. Code Analyzer: no messages.

## Change log
- 2026-12-10, Claude: first written as `Documentation_PlotRoad_DemoAnimation.md` (W017, menu demo MD6), one picture per step; Q021 A (D014): the whole lap (1098 points) instead of the longest unbroken stretch.
- 2026-12-17, Claude (W023, D018, unattended): renamed to the template's name and rewritten for the panel demo, in the template's layout. Each animation is one panel with one step per frame, drawn from scratch, with the two ends of the track as marks (template rule 10); a setup panel and a still summary panel with a legend are new. The six step pictures (`Images/script_demo_plotRoad_animation_step*.png`) are no longer used; they are not deleted.
- 2026-12-17 03:00, Sean (T004 passed, D020): "New demo format looks fine"; each panel's point is plain (may be refined later). Review items closed, as built: each animation's look and pace (0.1 s and 15 points a frame) and its two marks; the car view moving about 21 m a frame.

## Sources
- Templates repo, `Documents/Documentation_Templates_DemoScripts.md` sections 2, 3 (rule 10) and 6, and `DemoScripts/script_demo_Templates_slidingWindow.m`, read 2026-12-17.
- The old example sections for `animateHandlesOnOff`, `animateHandlesDataSlide`, `animatePlot` and `calcRectangleXYZ` in `script_demo_plotRoad.m` (removed 2026-12-10, Q014 A).
