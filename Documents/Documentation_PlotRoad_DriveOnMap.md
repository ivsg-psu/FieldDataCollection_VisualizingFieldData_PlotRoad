# Design: drive on a map (card #1, W021): what VDClass's demo is made of, and what PlotRoad should own

*Asked by Sean, 2026-12-18 00:04: "deconstruct the demonstration to identify what specific aspects make sense to live within plot road. Which of these are easy and hard, and for ones that don't exist or should live outside, what should be the next steps?"*

**Status:** DESIGN, agreed by Sean 2026-12-18 00:34 (D033, D034). Nothing built.

## Review now

- Section 10: what was built overnight (releases A and B), with pictures. Every piece passed its own test script in a hidden MATLAB; the look is Sean's to judge.
- Section 7: the VDClass → PlotRoad option table, updated to the names as built.
- Section 8: what P2's handoff copy should look like (a text to give the other repo's session). P2 is the only piece not built.

## 1. What was read, and what was not

Read by Claude on 2026-12-18:
- VDClass `Functions\Maps\fcn_VD_plotDriveOnMap.m`, the **current** copy. It is over 800 lines; its last internal function starts at line 794. It has three views ("speed", "follow" and "all") and live play (`Animate=`, `PlaySpeed=`), and it adds `StationStep=`, `SteeringDrawGain=` and `WindowName=`.
- The copy sent with the request, `C:\Users\snb10\Desktop\Claude\Project_VDClass\scratch\repro_W097\fcn_VD_plotDriveOnMap.m` (623 lines), and its test. **This copy is older.** It has no "all" view, no live play and none of those three options. The port follows the current copy; the test's B012 case (90001) still applies.
- VDClass `DemoScripts\script_demo_VD_osmRouteDrive.m`: steps 1–5 make the data (OSM read, route, reference path, speed plan, dt7dof drive); step 6 makes one call, `View="all", Animate=true`.
- PlotRoad `Functions\`: the 24 function headers, and `fcn_plotRoad_plotLL` lines 316–395 (how it sets up the map).

Not read: VDClass's `fcn_VD_osm*` functions (the OSM study covered them), `fcn_VD_brushModelParameters`, `fcn_VD_statesToStruct`, and any IVSG path library.

## 2. The demo as one pipeline

| Step | What | Where it lives now | Where it belongs |
|---|---|---|---|
| 1–3 | Read OSM, find places, route, reference path | VDClass `fcn_VD_osm*` | The new OSM repo (study, D032), not PlotRoad |
| 4 | Speed plan from tire friction and engine power | VDClass | VDClass (vehicle dynamics) |
| 5 | Simulate the drive (dt7dof), states to a structure | VDClass | VDClass |
| 6 | Draw the drive: map views, vehicle, panel, animation, files | VDClass `fcn_VD_plotDriveOnMap` | **PlotRoad**, with a short VDClass wrapper (this card) |

Only step 6 is PlotRoad's. Section 3 breaks it down.

## 3. Step 6, piece by piece

Effort is Claude's estimate **[est]** of writing time, including the function's test script. "Exists" names the PlotRoad function closest to the piece, if any.

| # | Piece | What it does | Exists in PlotRoad? | Home | Effort [est] |
|---|---|---|---|---|---|
| P1 | Drive to LL | ENU X, Y to latitude and longitude about a reference point (`fcn_GPS_enu2lla`) | No, but GPSClass is already a dependency | PlotRoad (one line inside the functions that need it) | minutes |
| P2 | Vehicle outline in XY | Body rectangle and four wheel lines at a pose [X Y yaw]; front wheels turned by the steering angle, optionally drawn at a multiple of it (`SteeringDrawGain`) | Not in PlotRoad, but **done in another repo** (Sean, 00:34) | Handoff copy from that repo (section 8); PlotRoad writes only the ingestion | under 1 h |
| P3 | Object outline to LL | Outlines measured in an object's own frame (a vehicle, a building) to LL, anchored at a known point and heading; NaN gaps kept (GPSClass rejects NaN, so they are put back after the conversion). Sean's body-line converter, item 1 of his 12:53 list, made general (section 9) | No | PlotRoad helper, `fcn_plotRoad_convertObjectXYtoLL` (name to settle) | 2–3 h, with the distortion test (section 5.2); zoom behaviour is extra (Q064) |
| P4 | Trace coloured by a value on a map | `geoscatter` with a colormap, colour limits and a colorbar; grows frame by frame | Mostly: `plotLLI` (section 5.5) | PlotRoad: options added to `plotLLI` | 1–2 h (was 3–5 h; section 5.5) |
| P5 | Colour ramps | Red–yellow–green (ColorBrewer RdYlGn), its flip green–yellow–red, and a blue ramp, 256 steps, as one "EDIT HERE" list | `reduceColorMap` reduces a map; there are no named ramps | PlotRoad, a small `fcn_plotRoad_colorRamp` | 30 min with its test (was 1 h; Sean, 00:34: too high) |
| P6 | Map axes setup | Basemap by name, framing to the data's extent plus a margin, degree tick format | Partly: `plotLL` hard-codes satellite (falling back to OpenStreetMap), zoom 16.375, and Test Track defaults (lines 356–392). Study section 5, item 1 | PlotRoad, in the new functions; `plotLL` later | 2–4 h |
| P7 | Following camera | Map window of fixed meters centred on the vehicle each frame; ticks at a steady round spacing with fixed decimals, and the colorbar pinned in place (VDClass B012) | No | PlotRoad | 3–4 h; the B012 test ports as it is |
| P8 | Value panel | Ordinary axes under the map: the value against distance or time, reference curves (plan, cornering limit, limits dashed), a moving marker, and the time text | No | PlotRoad, **general**: it takes curves as [x y] lists with names; "speed plan" and mph stay in VDClass | 3–4 h |
| P9 | Distance along a path | For each drive point, the nearest path point, searched forward 80 m at a time | No | **Not PlotRoad** (geometry, not plotting). PlotRoad takes the distance as an input; VDClass computes it (Q063) | 0 in PlotRoad |
| P10 | Distance marks | Dots and "120 m" labels along the route on the map, matched by tick marks on the panel. Colour picked from the basemap (light on dark maps, dark on light ones) and spacing picked automatically, both overridable (Sean, 00:34) | No | PlotRoad (with P8) | 2 h |
| P11 | Place labels | Name and LatLon pairs written on the map | No (study section 5, item 6) | PlotRoad | 1 h |
| P12 | Figure layouts | One view, or route plus camera plus panel in one figure ("all"), with a shared colorbar and credit line; an open window keeps its place and size when drawn again (VDClass B014) | No. PlotRoad functions draw into `figure(figNum)` and its current axes, so two maps in one figure cannot be told apart (Q062) | PlotRoad | 4–6 h |
| P13a | Live play | Plays by the wall clock, dropping frames on a slow computer; replays in each colour scheme; stops when the figure is closed | No. `animatePlot` and `animateHandles*` step by a time index given by the caller | PlotRoad | 3–4 h; see the warning in section 5.3 |
| P13b | GIF writer | Colours fixed from frame 1 (no flicker), waits for map tiles, holds the last frame | No (no PlotRoad function writes a file) | PlotRoad, new `fcn_plotRoad_writeGifFrame` | 2 h |
| P13c | Still picture (PNG) | `exportgraphics` at a chosen time | No | PlotRoad (inside the drive function) | 30 min |
| P14 | Hidden figure when files are asked for | FigNum empty plus GifFile or PngFile: draw hidden, write, close (Sean, Q060 A) | No | PlotRoad | 30 min |
| P15 | Map attribution | The credit line ("Map data (c) OpenStreetMap contributors (ODbL)") | No | PlotRoad, as an input; VDClass passes its text | minutes |
| P16 | Offline map tiles | Without the internet the map is blank | No | PlotRoad, but its own card (study section 5, item 4; Sean's offline satellite item) | not in this card |
| P17 | Vehicle sizes from VDClass parameters | `fcn_VD_brushModelParameters` gives a, b, track width, tire radius; body overhangs are guessed (0.9 m front, 1.0 m rear) | — | **VDClass** (its wrapper passes plain numbers) | 0 in PlotRoad |
| P18 | Drive from model states; m/s to mph; default titles | `fcn_VD_statesToStruct`, unit conversion | — | **VDClass** | 0 in PlotRoad |

Total for P1–P15 except P9: roughly 30–40 hours **[est]**. That is about a week, as the study's section 5, item 8, said. The card's "Claude 4 h" was too low.

## 4. What is new, and what it needs from PlotRoad

This is Sean's question on Q058 (2026-12-18 00:07): "what is new, and what the new items require out of PlotRoad".

### 4.1 New to PlotRoad (nothing like them exists)
- A **vehicle drawn to scale** with steered wheels (P2, P3). The only shape PlotRoad has today is a rectangle.
- A **camera that follows** a moving object on a map (P7).
- A **panel linked to a map**, sharing its time and colours (P8, P10).
- **Animation output**: live play by the clock, GIF and PNG files (P13). No PlotRoad function writes a file today: the search for `exportgraphics`, `imwrite`, `saveas` and `print(` in `Functions\` found them only in test scripts.

### 4.2 What these need from PlotRoad's existing code
- **An axes target.** Every PlotRoad plot function draws into `figure(figNum)` and its current axes (for example `plotLL` lines 322–323). A figure with two maps and a panel needs each call aimed at one axes. That means an `Axes=` option, or new functions that take a handle (Q062).
- **A basemap and framing choice** instead of the hard-coded satellite, zoom 16.375 and Test Track default (P6). The study's section 5, item 1 already lists it.
- **One rule for FigNum and files** (Q060 A). It is an exception to the "empty FigNum, no plot" rule, so it is written in the release note and in each header that uses it.

### 4.3 What it does not need
- No OSM code and no path geometry (P9 and steps 1–3 stay outside).
- No VDClass structure. On Sean's Q059 answer ("both"), section 5.1.

## 5. Notes on three decisions

### 5.1 Q059, arrays or a drive structure: both (Sean, 00:07)
Sean's reason was that a structure "can show the car drifting, spinning, steering, etc. whereas the plain array basically makes a car act like an icon". One correction: the array form proposed in Q059 (A) had its own yaw column (N x 1, rad), separate from the direction of travel. So drift and spin show with arrays too. What arrays did lack is the steering angle and any other named signal. The proposal, which keeps both:
- **Primitives take arrays.** P2 takes one pose [X Y yaw], a steering angle and plain vehicle sizes. P4 takes LL points and values.
- **The drive-level function takes a structure** with general field names: `Time`, `X`, `Y`, `Yaw` required; `Value` (the colour), `SteeringAngle` and `Station` optional. VDClass's wrapper renames `Phi` to `Yaw` and converts `U` to mph into `Value`.

### 5.2 How "local" the body-line conversion is (Sean's caveat, 12:53)
P3 converts each corner with `fcn_GPS_enu2lla` about one reference point. The car's shape is laid out in the reference point's flat ENU frame, so the error grows with distance from that point. A test can measure it: draw a 4.5 m car at 0.1, 1, 10 and 100 km from the reference, convert to LL and back to the car's own local frame, and report the corner error. **Measured** (2026-12-18, `script_test_fcn_plotRoad_calcObjectLL`, TEST case 20002): for a 4.5 m car, the worst corner error is 0.33 mm at 1 km from the reference, 3.3 mm at 10 km and 33 mm at 100 km. Converted about the car's own anchor (section 9.2), it is about 1e-9 m at every distance. So `fcn_plotRoad_calcObjectLL` converts about the object's own anchor.

### 5.3 Live play and card #2
The background check of card #2 (2026-12-18 00:04, read only) found that demo 7's hang most likely comes from redrawing a whole map every frame and from clicks re-entering the drawing. Its finding is a guess until Sean runs it on screen. P13a has the same risks. The port therefore keeps VDClass's design: draw once, then move handles. It also adds a guard so a click cannot start a second redraw.

### 5.4 Q060, adopt the hidden-figure rule elsewhere? (Sean's question to Claude)
Claude's view: only in functions that write a file. Today none of PlotRoad's functions does (section 4.1). For the others, an empty FigNum means "no plot", and library callers rely on that for speed. Proposed rule: *a function with a file output (`GifFile=`, `PngFile=`) draws in a hidden figure of its own when FigNum is empty, and closes it at the end; every other function keeps "empty FigNum, no plot".* Sean agreed, 00:34: "Yes, totally agree." (D033).

### 5.5 Why P4 is small (Sean, 00:34: "3 to 5 hours to write a wrapper seems a bit silly")
Sean is right; the first estimate was too high. Read in `fcn_plotRoad_plotLLI` (lines 355–383): it already colours LL points by a value. It differs from VDClass's drawing in only three ways:
1. **Bands, not a scale.** plotLLI rounds each intensity, already scaled 0 to 1, to one of N colours, and draws one `geoplot` per colour through `plotLL`. So it has no colorbar, and no way to say what value a colour means (for example 0 to 40 mph).
2. **N handles, not one.** To grow a trace frame by frame, VDClass changes one `geoscatter`'s data with one `set` call. With plotLLI, every frame has to re-sort the points into N handles. That re-sorting is what `animatePlot('plotLLI', 0, …)` does in demo 7, and the card #2 check suspects it in demo 7's hang.
3. **No axes target** (fixed by Q062 B).

So P4 adds options to `plotLLI`: an `IntensityRange=` (the values at the two ends of the colours), an `IntensityLabel=` (the colorbar's label), and an `Axes=` (done, 2026-12-18). The names start with "I", not "V" or "C", for a reason found while adding `Axes=`. MATLAB accepts a shortened option name, so an old call such as `plotLLI(data, 'v', …)`, with `'v'` the triangle marker, would be read as the option `ValueRange`. The same happens with `'c'` (cyan) and `Colorbar`. No format string starts with "i" or "a". It also returns enough to update the trace in one call. About 1–2 h with tests. It may also help card #2: if demo 7 moves to the one-call update, the per-frame re-sort is gone. That fix belongs to card #2, not to this card.

## 6. Plan

Agreed order (Sean, 00:34, Q061 "(A), then (B) if time permits tonight"; D034):
1. **Release A (this card, W021):** P5 (colour ramps), P13b (GIF writer), P3 (object outline to LL), `Axes=` in `plotLL` and `plotLLI` (Q062 B), P4 (value scale and colorbar in `plotLLI`), P6, P11, P13c, P14, P15, then the follow camera (P7). P2 comes in from the other repo when its handoff copy arrives (section 8). Each piece gets its own function or option, and a test. **[est]** 12–16 h.
2. **Release B (new card):** the panel (P8, P10), the "all" layout (P12) and live play (P13a). After it, VDClass's wrapper can replace its whole function; Claude then writes Done in its receipt (REQ_VDClass_W097).
3. **Later cards:** offline tiles (P16); `Axes=` and basemap options in the older functions (`plotLL`, `plotLLI`); Sean's other map tools from his 12:53 list.

Outside PlotRoad, next steps:
- P9 (distance along a path): not PlotRoad (Q063 A). Sean, 00:34: "there are other libraries we have that already do this (Path, for example)". VDClass can use that library; PlotRoad takes the distance as an input.
- P17, P18: none. They stay in VDClass's wrapper; the mapping is in section 7.
- Steps 1–3 (OSM): the new OSM repo (study, D032; not decided who creates it).

## 7. VDClass option → PlotRoad input

| VDClass option | PlotRoad input | Note |
|---|---|---|
*Updated 2026-12-18 to the names as built in `fcn_plotRoad_plotDriveOnMap`.*

| VDClass option | PlotRoad input | Note |
|---|---|---|
| `drive` (Time, X, Y, Phi, U, SteeringAngles) | `drive` structure: `Time`, `X`, `Y`, `Yaw`, optional `Value`, `SteeringAngle`, `Station` | The wrapper renames `Phi` to `Yaw`, sets `Value = U/0.44704` (mph), `SteeringAngle = SteeringAngles(:,1)` |
| `referenceLLA` | `referenceLLA` | Same |
| `View` "speed", "follow", "all" | `View` "route" (with `ShowPanel=true`), "follow", "all" | "speed" becomes "route" plus the panel |
| `ColorScheme` "redgreen", "blue" (one or several) | `ColorRamp` "redYellowGreen", "blue" (one or several), or a matrix | — |
| `Basemap`, `RouteLatLon`, `Places`, `WindowSize`, `FrameStep`, `FrameDelay`, `TileWait`, `ShowTime`, `TitleString`, `GifFile`, `PngFile`, `Animate`, `PlaySpeed`, `SteeringDrawGain`, `FigNum` | same names | — |
| `Visible` | (none) | A figure number draws visibly; no figure number and a file draws hidden (D033) |
| `WindowName` | (none) | The wrapper sets the figure's `Name` after the call |
| `SpeedPlan` (Path, Station, Speed, CorneringSpeed) | `ReferenceCurves` (Name, X, Y, Style) and `drive.Station` | The wrapper computes the drive's distance along the plan (or a path library does, Q063) and passes the plan and cornering limit as curves |
| `SpeedLimits` | one more reference curve, `Style '--'` | A single limit: one Y value, drawn across the panel |
| `StationStep` | `DistanceMarkStep` | Marks are placed along the drive itself, not along the plan's path |
| `VehicleParameters` | `VehicleSize` structure: `A`, `B`, `TrackWidth`, `TireRadius`, optional `FrontOverhang`, `RearOverhang`, `BodyWidth` | The wrapper fills it from `fcn_VD_brushModelParameters` |
| (credit text, inside) | `CreditText` | — |
| (mph, colorbar label, inside) | `ValueLabel`, `ValueRange` | — |
| (output) `DriveStation` | (none) | The wrapper has it already, since it computes it |

**Changed in VDClass since the 12:10 AM read:** when PlotRoad's code was written, VDClass's own copy had gained an `AxesMode` layout and axes tags. Those are not in this table. VDClass's session should compare them before it writes the wrapper.

Every VDClass option has a home, so the split loses nothing. This is the check named as the weakest point in the chat at 12:01 AM.

## 8. P2's handoff copy: what PlotRoad needs from the other repo

Sean, 00:34: P2 "is already completed in another repo. And it's simply a matter of standardizing the format so that it can be ingested here." Claude has not seen that repo's code. What PlotRoad needs, so the ingestion is one small function:
- **Units and frame:** meters, in the object's own frame: x forward, y left, origin at a stated point (rear axle centre, CG or geometric centre; say which).
- **Shape:** an M x 2 list of [x y] points. Separate parts (body, each wheel) are split by a NaN row, and each closed part repeats its first point. Or a structure with one field per part (`Body`, `WheelFrontLeft`, …). Either works; the copy should say which.
- **Steering:** which parts turn with the steering angle, and about which point (each front wheel's centre).
- **Sizes it was made from:** the inputs (wheelbase split a and b, track width, tire radius, overhangs), so PlotRoad's test can rebuild a known car and check it.
- **No dependency on that repo's own functions or structures.** Plain MATLAB, or a function PlotRoad can copy with its test.
- **Where it goes:** `C:\Users\snb10\Desktop\Claude\Requests\PlotRoad\`, as a request with the file attached (skill change-requests), so PlotRoad's start-up hook lists it.

## 9. P3: drawing measured objects on a map

### 9.1 What it is for
Sean, 00:34: "It's fairly easy to get engineering measurements of objects that we might want to plot within a geoplot environment, such as building outlines. But it'll be virtually impossible to figure out what the true latitude and longitude values are." So the helper takes an outline measured in the object's own frame and places it on the map. The inputs are one known LL point on the object (its anchor) and its heading.

### 9.2 How
Rotate the outline by the heading, then convert to LL with `fcn_GPS_enu2lla` **about the object's own anchor**, not about a fixed reference far away. This removes most of section 5.2's error: the flat frame is then the one tangent at the object itself. The error that remains grows with the object's size, not with its distance from the reference. **[guess]** For a 100 m building it is sub-millimetre. The test in section 5.2 checks this for both choices of reference.

### 9.3 Zooming out (Sean, 00:34: clutter, complex outlines, a car "converges down effectively to a single dot")
A map is zoomed over a far larger range than an ordinary XY plot. Three helpers would handle that, each small:
1. **Simplify** a complex outline to the detail the screen can show. MATLAB's `reducepoly` does this; which toolbox it belongs to has not been checked.
2. **Swap or hide by size on screen.** Below a set number of pixels, replace the outline with a marker, or hide it. This needs code that runs when the map is zoomed or panned. Which MATLAB event fires on a map axes' zoom has not been checked; a 10-minute test in a hidden figure would settle it.
3. **Leave it** (the default today): the outline shrinks to a dot under its own line width.
**Built** (2026-12-18): `fcn_plotRoad_calcObjectLL` (the conversion) and `fcn_plotRoad_plotObjectLL` (the drawing, with `ZoomedOut="marker"|"hide"|"none"` and `ZoomedOutPixels=`, default 8). The choice is remade at each redraw by a listener on the map axes' `MarkedClean` event. A hidden probe showed why that event: `geolimits` changes neither `ZoomLevel` nor `MapCenter` as an observable property, and `LatitudeLimits` and `LongitudeLimits` cannot be observed at all. Measured scale: 0.035 px/m at zoom 12 and 2.2 px/m at zoom 18, so a 4.5 m car is about 0.2 px across at zoom 12. **Not checked:** whether a mouse-wheel zoom on screen also fires the listener; the tests zoom with `geolimits`. Simplifying complex outlines (helper 1) is not built.

Sean, Q064 (00:40, D035): "Options A, B, and C exposed as optional inputs, with A as default". So the default is the marker (1), hide and leave are options, and simplifying (helper 1) is a separate step.

## 10. What was built (2026-12-18, overnight)

All on branch `claude/2026-12-17-after-merge14`. Each function has its own test script; each was run in a hidden MATLAB (R2025b) and passed. The callers of `plotLL` and `plotLLI` were run too (`animatePlot`, `plotHeadTailLL`, `plotLLCircle`, `plotTraceLL`), and all passed.

| Piece | Where | Test |
|---|---|---|
| P5 colour ramps | new `fcn_plotRoad_colorRamp` ("redYellowGreen", "blue"; `Flip=`, `NColors=`) | passed, 2.7 s |
| P13b GIF writer | new `fcn_plotRoad_writeGifFrame` (colours fixed by frame 1; hidden figures) | passed, 7.3 s |
| Q062 B | `Axes=` in `fcn_plotRoad_plotLL` and `fcn_plotRoad_plotLLI` | passed, with the 4 callers |
| P4 | `IntensityRange=`, `IntensityLabel=` in `fcn_plotRoad_plotLLI` | passed |
| P3 | new `fcn_plotRoad_calcObjectLL` and `fcn_plotRoad_plotObjectLL` (section 9) | passed, 2.2 s and 6.6 s |
| P6, P7, P11, P13c, P14, P15 (release A) | new `fcn_plotRoad_plotDriveOnMap`, views "route" and "follow" | passed |
| P8, P10, P12, P13a (release B) | the same function: the panel, distance marks, View "all", `Animate=` | passed, 22.8 s |
| P2 | not built: waits for the other repo's copy (section 8) | — |

**The drive-level function.** `fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, ...)`. The drive is a structure: `Time`, `X`, `Y`, `Yaw`, and optional `Value`, `SteeringAngle` and `Station` (Q059, both). The basic pieces (`calcObjectLL`, `plotLLI`) take arrays. The vehicle is placed with `calcObjectLL` about its own position, so it is exact anywhere. It follows `Yaw`, so a drifting car shows: TEST case 20002 checks a car moving north while facing east. VDClass's B012 test (the follow map and colorbar stay still) is kept as BUG case 90001 and passes: 0 pixels of the colorbar change between frames.

The three views in one figure (`View="all"`, still picture at t = 7 s):

![The route map with distance marks, the camera following the car drawn to scale over satellite imagery, and speed against distance with a speed limit](../Images/fcn_plotRoad_plotDriveOnMap_all.png)

The follow camera as a GIF, front wheels drawn at 4 times their angle:

![The camera following the car; the colorbar and the map's place stay still](../Images/fcn_plotRoad_plotDriveOnMap_follow.gif)

`plotObjectLL`: the same car outline zoomed in, and zoomed out to the town, where it becomes a marker:

![A car's outline to scale, and as a marker when zoomed out](../Images/fcn_plotRoad_plotObjectLL_zoom.png)

**Not checked (each needs a screen):**
- live play (`Animate=true`) in a visible window: the hidden test plays 20 frames without waiting;
- a mouse-wheel zoom firing `plotObjectLL`'s swap;
- that closing the window during play stops cleanly: the code checks the figure each frame, but no test closes it mid-play.

A flaw in the object picture above, not in the function: the left map's latitude labels are cut at the edge, because the review script placed the axes too far left.

## Tests for the user

**T006.** The drive-on-map functions on screen: only what a person must judge (look, pace, mouse zoom, closing mid-play). Everything a script can check is in the test scripts and passed (section 10). Steps run in Sean's own MATLAB, in order, each by pasting its one box. Figures are numbered 6001–6006, so no figure of Sean's is touched. Claude's check `claudeRun_W021_checkReviewSteps` runs these exact boxes, read from this file, in a hidden MATLAB.

Before step 0: GitHub Desktop shows the current branch as `claude/2026-12-17-after-merge14`.

Step 0, setup (paths and the drive). The first line runs the repo's demo, which sets the paths and opens the demo menu: close the menu (its Close button, or type q), then paste the second box.

<!-- T006 step 0a -->
```matlab
cd('C:\Users\snb10\Desktop\GitHubRepos\IVSG\FieldDataCollection\VisualizingFieldData\PlotRoad'); script_demo_plotRoad
```

<!-- T006 step 0b -->
```matlab
times = (0:0.05:10)'; speeds = hypot(2, 3*times+5); drive = struct('Time', times, 'X', 2*times, 'Y', 1.5*times.^2 + 5*times, 'Yaw', atan2(3*times+5, 2), 'Value', speeds/0.44704, 'SteeringAngle', 0.1*sin(times), 'Station', cumtrapz(times, speeds)); carSize = struct('A', 1.07, 'B', 1.63, 'TrackWidth', 1.53, 'TireRadius', 0.31); referenceLLA = [40.793427 -77.864420];
```

Step 1, the route view. Judge: the colours read as speed, the colorbar and its label, the place name.

<!-- T006 step 1 -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="route", ValueLabel="Speed (mph)", Places=struct('Name', "Reber Building", 'LatLon', referenceLLA), FigNum=6001);
```

Step 2, the follow view at t = 5 s. Judge: the car looks to scale on the satellite map, the front wheels turned (drawn at 4 times their angle).

<!-- T006 step 2 -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="follow", VehicleSize=carSize, SteeringDrawGain=4, ValueLabel="Speed (mph)", ShowTime=5, FigNum=6002);
```

Step 3, all three views with distance marks every 50 m. Judge: the layout, the distance marks easy to see on the map, the panel's ticks matching them.

<!-- T006 step 3 -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ValueLabel="Speed (mph)", SteeringDrawGain=4, DistanceMarkStep=50, FigNum=6003);
```

Step 4, live play, in two colour ramps (red–yellow–green, then blue). Let it run to the end (its length on screen is not known: the hidden check skips the waits and took 3.5 s). Judge: smooth, and the camera map and colorbar do not jump.

<!-- T006 step 4 -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ValueLabel="Speed (mph)", SteeringDrawGain=4, Animate=true, ColorRamp=["redYellowGreen" "blue"], FigNum=6004);
```

Step 5, closing during play. Paste, then close figure 6005's window after a few seconds. Judge: play stops, and the Command Window shows no red error.

<!-- T006 step 5 -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ValueLabel="Speed (mph)", Animate=true, FigNum=6005);
```

Step 6, a car outline zoomed with the mouse wheel. Paste, then zoom in on the blue mark with the mouse wheel until the car's box shows, then zoom back out. Judge: the outline swaps to a marker when it gets small, and back when zoomed in.

<!-- T006 step 6 -->
```matlab
carLL = fcn_plotRoad_calcObjectLL([3.6 0.9; -0.9 0.9; -0.9 -0.9; 3.6 -0.9; 3.6 0.9], [40.8637 -77.8359], pi/4); fcn_plotRoad_plotObjectLL(carLL, 'b-', FigNum=6006);
```

**T006 step 4 result (Sean, 2026-12-18 22:34): issue, a tuning one.** "The Geoplot interval is so large that, for last steps, the map is jumping so much per step that it no longer looks smooth. As well, the dots become so spaced out in that view (top right) that the visual connection between them becomes missing." Measured on the camera map at 35 m/s: 9.1 pixels per meter, one sample 15.9 pixels, trail dots (every 3rd sample) 47.8 pixels apart, a dot about 6 pixels across. Change: the drive is filled in between its times so dots are at most `TrailPixels` apart (default 4), and live play moves the camera at most `FramePixels` per frame (default 6), slowing below `PlaySpeed` where the car is fast. Sean, 22:36: test a range of settings to pick defaults that "just work right".

**Dot spacing, a still picture** (the camera at t = 9.5 s, 35 m/s; TrailPixels 2, 4, 6, 8, 12 from left to right):

![The trail at TrailPixels 2, 4, 6, 8 and 12: a line at 2 and 4, dots from 6 up](../Images/fcn_plotRoad_plotDriveOnMap_trailPixels.png)

**T006b step 4, five live-play experiments** (steps 0a and 0b first, if MATLAB was restarted). Each plays the same drive with a different most-pixels-per-frame; everything else is the default (TrailPixels 4). Judge each: does the map's motion look smooth, and does the play still feel like driving, not slow motion? The lower the number, the smoother and the slower at speed.

4.1, FramePixels 3:
<!-- T006 step 4e1 -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ValueLabel="Speed (mph)", SteeringDrawGain=4, Animate=true, FramePixels=3, FigNum=6041);
```

4.2, FramePixels 6 (the default now):
<!-- T006 step 4e2 -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ValueLabel="Speed (mph)", SteeringDrawGain=4, Animate=true, FramePixels=6, FigNum=6042);
```

4.3, FramePixels 10:
<!-- T006 step 4e3 -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ValueLabel="Speed (mph)", SteeringDrawGain=4, Animate=true, FramePixels=10, FigNum=6043);
```

4.4, FramePixels 16:
<!-- T006 step 4e4 -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ValueLabel="Speed (mph)", SteeringDrawGain=4, Animate=true, FramePixels=16, FigNum=6044);
```

4.5, FramePixels Inf (by the clock only, as before, but with the filled-in trail):
<!-- T006 step 4e5 -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ValueLabel="Speed (mph)", SteeringDrawGain=4, Animate=true, FramePixels=Inf, FigNum=6045);
```

**T006b step 4 results (Sean, 2026-12-18 22:55):**
- 3: "smooth, but driving in slow motion."
- 6: "smooth, but driving in slow motion still, with a bit of jump."
- 10: "smooth, but a little more "jumpy" still"
- 16: "smooth, but a little more "jumpy" still, and doesn't seem like car is "speeding up". Seems like the frame rate update is setting the perceived speed."
- Inf: "seems smooth in comparison to all of the above, and seems like it is speeding up."
- Sean's guess: the ratio of drive time to wall time may set the perceived realism; a fixed ratio (2x, 3x) is fine, a ratio that changes during play is not. To check it, the Inf run again with the two clocks on screen (`ShowPlayClock=true`).

Claude's reading (not yet checked on screen): with a cap per frame, the car's on-screen speed is the cap times the frame rate, so at speed it no longer grows with the car's speed: the ratio falls as the car speeds up. With Inf, the drive time is PlaySpeed times the wall time by construction (4x), and the filled-in drive lets each frame land near that time instead of on the last 0.05 s sample.

<!-- T006 step 4c -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ValueLabel="Speed (mph)", SteeringDrawGain=4, Animate=true, FramePixels=Inf, ShowPlayClock=true, FigNum=6046);
```

Sean, 23:27: "The animation is too short to see if it is steady. Can this ratio be set? Ideally, please set it to 1.00 if possible." The ratio is the existing option `PlaySpeed` (default 4); real time is `PlaySpeed=1` (the 10 s drive plays in about 10 s):

<!-- T006 step 4d -->
```matlab
fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, View="all", VehicleSize=carSize, ValueLabel="Speed (mph)", SteeringDrawGain=4, Animate=true, FramePixels=Inf, PlaySpeed=1, ShowPlayClock=true, FigNum=6047);
```

Sean, 23:37, on step 4d (real time, with the clock): "Steady", and "The 1.0 ratio visual was quite realistic - very smooth." Defaults set (Q067 A, Q068 A, D037): `FramePixels=Inf`, `PlaySpeed=1`. Steps 4 and 5 above now play in real time.

Sean, 23:41, on step 5 (closing the window during play): "Confirmed" (play stops, no red error).

Sean, 2026-12-19 00:13, on step 6 (mouse-wheel zoom swaps the outline and the marker): "Pass". **T006 passed**: steps 1, 2, 3, 5 and 6 as first written; step 4 after tuning (D037).

<!-- T006 end -->


(none yet: they come with release A's pictures)

## Open questions

### Question list

(none)

## Change log

- 2026-12-18 00:11, Claude: file made from Sean's 00:04 request. It answers Sean's Q058 comment ("what is new, and what the new items require out of PlotRoad"), his Q059 answer (both; section 5.1) and his Q060 answer (A) with its follow-up question (section 5.4).
- 2026-12-18 00:35, Sean's review (recorded by Claude): Q061 "(A), then (B) if time permits tonight"; Q062 "(B)"; Q063 "(A) - there are other libraries we have that already do this (Path, for example)"; the file-output rule "Yes, totally agree." (D033, D034). His comments on the pieces:
  - P2 is done in another repo (section 8).
  - P3 is "a key feature", to be made a general helper; zooming and clutter matter (section 9).
  - P4 needed explaining (section 5.5).
  - P5's estimate was too high, and the green–yellow–red flip is wanted.
  - P6 is "a nice way to handle this by using the base map itself to set up the axes".
  - P7 "would get a lot of use".
  - P8 is valuable.
  - P10's colour and spacing should be automatic and overridable.
  - The rest are "nice additions".
  - "Overall, this assessment is really good."
  - Q064 added.
- 2026-12-18 00:41, Claude: Q064 (asked 00:36, while designing P3's zoom behaviour) answered by Sean: "Options A, B, and C exposed as optional inputs, with A as default" (D035). Section 9.3 updated.

## Sources

- VDClass `Functions\Maps\fcn_VD_plotDriveOnMap.m` and `DemoScripts\script_demo_VD_osmRouteDrive.m` (read only; Sean's Q056 A).
- `C:\Users\snb10\Desktop\Claude\Project_VDClass\scratch\repro_W097\` (read only; Q055 A).
- `Documents/Documentation_PlotRoad_OSMPlacementStudy_2026-12-17.md`, sections 4–5.
- Work queue card #1 (W021), Sean's list of 2026-12-17 12:53.
