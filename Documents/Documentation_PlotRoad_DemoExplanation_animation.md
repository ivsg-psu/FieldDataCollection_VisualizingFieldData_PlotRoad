# Demo: animating road data (`DemoScripts/script_demo_plotRoad_animation.m`)

*What each step of the demo shows, step by step, with the figure at the end of each step (here, the last frame of each animation). One file like this per menu demo (D012). The menu itself: `script_demo_plotRoad.m`, section "The demo menu".*

**Status:** BUILT, 2026-12-10, Claude (W017, menu demo MD6). Not yet run by Sean. The pictures show only each step's last frame; the motion is seen only by running the demo.

## Review now
**(Claude to user)**
- The pictures in section 3: the last frame of each step, saved from Claude's hidden run of the demo itself (2026-12-10).
- The animation speed is seen only in a real run (T002).

## 1. What it is for
The sixth demo in the menu. The same recorded path, replayed four ways:
- `fcn_plotRoad_animatePlot`: a plot that shows the first k points, called for k = 1, 2, 3, ...: a growing trail;
- `fcn_plotRoad_calcRectangleXYZ`: the corners of a rectangle at any center and heading: a car's outline, moved along the path;
- `fcn_plotRoad_animateHandlesDataSlide`: data slid through a list of styled plot handles: a comet with a fading tail;
- `fcn_plotRoad_animateHandlesOnOff`: a list of drawn handles turned on and off in turn: rings that seem to spread out.

**Data:** `Data/SampleCV2XData.mat`, variable `XYdata`: a vehicle's positions at the PSU Test Track. As in menu demo 5, NaN rows (gaps) and exact repeats are dropped: one lap, 1098 points over 1547 m (Q021 A, D014). The "roadside radio" of step 5 is placed at the Large Impact Pendulum, for illustration.

## 2. Assertion-evidence, as used here
As in menu demo 1 (`Documentation_PlotRoad_DemoPointsXY.md`, section 2): each step's title is one claim, starting "Animating road data:"; the subtitle (the data) stays the same; the Command Window shows nothing. Here the evidence is motion: each step's title appears first, then the animation runs, then the step stays on screen for 2 s (`secondsPerStep`). Frames are 0.02 s apart (`secondsPerFrame`); the path moves 5 points a frame (`pointsPerFrame`).

## 3. The steps

| Step | Claim (title, after "Animating road data:") | Evidence (what moves) |
|---|---|---|
| 1 | plotRoad replays recorded data in time order, so a drive can be watched, not only seen as a line | the whole path in light grey |
| 2 | `fcn_plotRoad_animatePlot('plotXY', k, h, data, ...)` shows the first k points: called for k = 1 to 1098, the trail grows as the vehicle drove | a black trail grows along the grey path |
| 3 | `fcn_plotRoad_calcRectangleXYZ(center, [4.8 1.9], heading, [], -1)` gives a car's corners at each point; the view follows the car | a red car outline drives the path; the view, 50 m across, follows it |
| 4 | `fcn_plotRoad_animateHandlesDataSlide(k, handles, X, Y, color)` slides the data through 8 styled handles: a comet with a fading tail, leaving dots behind | a blue comet runs the path, leaving light blue dots |
| 5 | `fcn_plotRoad_animateHandlesOnOff(k, rings, X, Y, 8)` shows every 8th of 24 rings, one step out each call: a signal seems to spread from a roadside radio | rings move outward from a star |
| 6 | animatePlot grows a trail; calcRectangleXYZ gives a car's outline; animateHandlesDataSlide and animateHandlesOnOff move styled handles | the step 5 figure; subtitle: how to end the demo |

### 3.1 Step by step

**Step 1. The goal.** The whole path in light grey, so the later steps can be followed against it.

![Step 1: the whole path in light grey](../Images/script_demo_plotRoad_animation_step1.png)

**Step 2. A growing trail.** `animatePlot` with `timeIndex` 0 draws the plot and returns its handle; each later call keeps only the points up to `timeIndex`. Its data need three columns (the third, an intensity, is used by `'plotXYI'` and `'plotLLI'`), so the demo adds a column of zeros. Menu demo 7 uses `'plotLLI'` on a map.

![Step 2: the last frame: the whole trail in black](../Images/script_demo_plotRoad_animation_step2.png)

**Step 3. A car's outline.** At each frame, `calcRectangleXYZ` gives the 5 corners (the first repeated, to close it) of a 4.8 m by 1.9 m rectangle at the car's position, turned to its heading (from the next point). The demo moves one filled shape by changing its `XData` and `YData`, and moves the view with it.

![Step 3: the last frame: the car outline at the end of the path](../Images/script_demo_plotRoad_animation_step3.png)

**Step 4. A comet.** 8 handles are drawn first, from small and pale (the tail) to large and dark (the head), with no data. `animateHandlesDataSlide` then slides the path's points through them, one point a call, and leaves a light blue dot at each point passed. (It takes the handles as numbers: `double(handles)`.)

![Step 4: the last frame: the comet at the end of the path, its dots behind it](../Images/script_demo_plotRoad_animation_step4.png)

**Step 5. Spreading rings.** 24 rings out to 150 m are drawn first, with no data. With a skip of 8, `animateHandlesOnOff` turns on rings 1, 9 and 17 at one call, 2, 10 and 18 at the next, and so on, turning the others off: three rings at a time, each one step further out, so they seem to move.

![Step 5: the last frame: three rings around the radio's star](../Images/script_demo_plotRoad_animation_step5.png)

**Step 6. The summary.** The figure from step 5 stays. A key press or a click in the figure ends the demo and closes the figure (B002, Q016 A).

![Step 6: the summary claim, and how to end the demo](../Images/script_demo_plotRoad_animation_step6.png)

## 4. How it is built, and why
- **`animateHandlesDataSlide` rescales the axes to its data** on every call, so the demo puts its view back after each frame.
- **Step pictures, not motion:** the step pictures come from the demo's own run through a stand-in `pause` that saves the figure at each step's pause and skips the frame pauses. An animated GIF of each step could be made the same way later, if wanted.

## 5. Plan
1. Sean's run of the demo (T002): speed and smoothness can only be judged in a real run.

## Tests for the user
- T002 (Sean runs menu demos 2 to 7 and judges them: pace, whether each claim is plain from its figure): its steps are in `Documents/Claude/work_queue.md`, "Waiting on the user".

Code checks (no person needed), Claude's hidden test `C:\Users\snb10\Desktop\Claude\Project_PlotRoad\scratch\claudeRun_W017_testDemos.m`, 2026-12-10: the demo runs without error, prints nothing, saves exactly 6 step pictures, and leaves one figure, named "Demo: animating road data".

## Open questions

### Question list
(none)

## Change log
- 2026-12-10, Claude: file written (W017), with the step pictures from the demo's own run. First runs: `animatePlot` needs 3 data columns, and the two handle functions need the handles as numbers; both fixed in the demo.
- 2026-12-10, Q021 A (D014): the whole lap (1098 points) instead of the longest unbroken stretch (539); pictures remade.

## Sources
- Sean, 2026-12-10 15:47 (one step-by-step file per demo), 16:12 ("Start MD2 to MD7").
- The old example sections for `animateHandlesOnOff`, `animateHandlesDataSlide`, `animatePlot` (4 sections) and `calcRectangleXYZ` (2D and 3D) in `script_demo_plotRoad.m` (removed in this batch, Q014 A).
