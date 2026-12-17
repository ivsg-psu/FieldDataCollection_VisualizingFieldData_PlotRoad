# Demo: plotting on a map (`DemoScripts/script_demo_plotRoad_maps.m`)

*What each step of the demo shows, step by step, with the figure at the end of each step. One file like this per menu demo (D012). The menu itself: `script_demo_plotRoad.m`, section "The demo menu".*

**Status:** BUILT, 2026-12-10, Claude (W017, menu demo MD3). Not yet run by Sean.

## Review now
**(Claude to user)**
- The pictures in section 3: one per step, saved from Claude's hidden run of the demo itself (2026-12-10). They are JPEG, not PNG: a satellite map is about 700 kB as PNG and about 150 kB as JPEG.
- New (Q024 A): step 5 now tours all 8 named regions, and step 6 shows them all at once. The tour's motion is seen only in a real run; the step 5 picture is its last stop.

## 1. What it is for
The third demo in the menu: the map versions of the point functions, and two map helpers.
- `fcn_plotRoad_plotLL`: latitude and longitude on a satellite map; with no data, it opens the Test Track map;
- `fcn_plotRoad_plotLLI`: the same, colored by a third column, an intensity;
- `fcn_plotRoad_plotLLCircle`: rings of a given radius, in meters, around a point;
- `fcn_plotRoad_zoomToRegion`: jumps to a named area of the Test Track; the demo tours all 8, then shows them side by side.

**Data:** `Data/Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat`, variable `XY_data`: the Test Track centerline in meters East and North of the base station; every 10th point is kept (1566 points), for speed. The GPS class (GPSClass library, `ENU2WGSLLA`) converts them to latitude and longitude.

**The intensity** in step 3 is each point's distance from the base station, computed from the coordinates (as in menu demo 1).

**The map** comes from the internet (`geobasemap satellite`). Without a connection, the map is blank or a street map, but the data still plot.

## 2. Assertion-evidence, as used here
As in menu demo 1 (`Documentation_PlotRoad_DemoPointsXY.md`, section 2): each step's title is one claim, starting "Plotting on a map:"; the subtitle (the data) stays the same; the figure is the evidence; the Command Window shows nothing. The map's limits stay the same in steps 1 to 4; step 5 is the zoom, a tour of 1 s per region (`secondsPerRegion`) with the last region held 2 s; step 6 widens the figure for 9 maps. Map axes have no X and Y labels: latitude and longitude are on the ticks. Pace: 2 s per step (`secondsPerStep`); about 30 s in all.

## 3. The steps

| Step | Claim (title, after "Plotting on a map:") | Evidence (what changes) |
|---|---|---|
| 1 | with no data, `fcn_plotRoad_plotLL([], [], figNum)` opens a satellite map of the Test Track and marks the base station, the ENU origin, with a green star | the satellite map; a green star at the base station |
| 2 | converted with the GPS class, the centerline lies on the track in the satellite image | the centerline in yellow, on the track |
| 3 | `fcn_plotRoad_plotLLI([Lat Lon I], format, colormap, figNum)` colors each point by I: here, its distance from the base station | the yellow line hidden; points colored by distance; color bar in meters |
| 4 | `fcn_plotRoad_plotLLCircle(center, radius, ...)` draws rings in meters: here, 6 rings out to 150 m around the Pendulum | the yellow line back; 6 rings, yellow (inside) to red (outside) |
| 5 | `fcn_plotRoad_zoomToRegion('Test Track', regionName, 18, figNum)` jumps to a named area at zoom level 18: k of 8, its name | the map jumps through the 8 regions, 1 s each; the title names each |
| 6 | all 8 named areas at once: each panel is zoomed by one `fcn_plotRoad_zoomToRegion` call; the overview numbers them | a wider figure: an overview with 8 numbered markers, and 8 zoomed panels titled by region name |
| 7 | plotLL and plotLLI draw latitude and longitude on a satellite map; plotLLCircle draws rings in meters; zoomToRegion jumps to a named area | the step 6 figure; subtitle: how to end the demo |

### 3.1 Step by step

**Step 1. The map.** In an empty figure, the first `plotLL` call makes the map axes (MATLAB `geoaxes`), loads the satellite image and, with no data, plots the base station. The demo then sets the map's limits to the centerline's range plus 10%, and keeps them through step 4.

![Step 1: the satellite map of the Test Track; a green star at the base station](../Images/script_demo_plotRoad_maps_step1.jpg)

**Step 2. The centerline on the map.** The evidence that the conversion from meters to latitude and longitude is right: the yellow line lies on the track in the image. (`plotLL` also shifts the data very slightly, by the alignment flags `MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_...` that `script_demo_plotRoad` sets, because MATLAB's images are very slightly off at the Test Track.)

![Step 2: the centerline, in yellow, lies on the track](../Images/script_demo_plotRoad_maps_step2.jpg)

**Step 3. Color by a third column.** As `plotXYI` does in menu demo 1, `plotLLI` scales I from its smallest value to its largest and draws one line per color. The far (east) end of the track is red.

![Step 3: the centerline colored by distance from the base station](../Images/script_demo_plotRoad_maps_step3.jpg)

**Step 4. Rings in meters.** The center is given as `[latitude longitude altitude]`; the radius in meters. With a colormap of 6 colors and `maxColorsAngles = [6 90]`, the function draws 6 rings, evenly spaced out to 150 m, each with 90 points. The center is the Large Impact Pendulum, the same point `zoomToRegion` uses; it stands for a roadside radio, as the CV2X work this library was built for would place one.

![Step 4: six rings around the Pendulum, out to 150 m](../Images/script_demo_plotRoad_maps_step4.jpg)

**Step 5. A tour of the named areas.** `zoomToRegion` knows 8 areas of the Test Track: 'Bridge', 'Pendulum', 'Vegetation Site One', 'Vegetation Site Two', 'Nominal Site', 'Vehicle Durability Course', 'Crash Test Course' and 'Vehicle Handling Area' (spaces and capitals are allowed). The demo calls it once per area, on the same map, 1 s apart; the title counts them ("3 of 8") and names each. Zoom level 18 shows about 300 m across in a full-size map. The rings from step 4 stay, so they show near the Pendulum. The picture is the last stop.

![Step 5: the last stop of the tour, 'Vehicle Handling Area', zoom level 18](../Images/script_demo_plotRoad_maps_step5.jpg)

**Step 6. All the areas at once.** The figure widens (kept on the screen) and the one map becomes 9: on the left, an overview of the Test Track with a numbered marker for each area; on the right, one panel per area, numbered and titled by the name to type. Each panel is zoomed by its own `zoomToRegion` call; the overview's markers sit at the centers those calls set, so the list of places lives only in `zoomToRegion`.

![Step 6: an overview with the 8 areas numbered, and one zoomed panel per area](../Images/script_demo_plotRoad_maps_step6.jpg)

**Step 7. The summary.** The figure from step 6 stays. A key press or a click in the figure ends the demo and closes the figure (B002, Q016 A).

![Step 7: the summary claim, and how to end the demo](../Images/script_demo_plotRoad_maps_step7.jpg)

## 4. How it is built, and why
- **The map axes come from `plotLL`:** a map figure must not get ordinary axes first, so the demo lets the first `plotLL` call make them, then takes them with `get(demoFigure,'CurrentAxes')`.
- **The map limits are put back after each call** (`geolimits`), so the view only changes when the claim is about the view (step 5).
- **The color bar** matches the colors `plotLLI` used (end bands half width, as in menu demo 1). In step 4 it is removed, since the rings use other colors.
- **`zoomToRegion` zooms the figure's current axes** (it calls `figure(figNum)`, then `gca`). In step 6 the demo makes each panel the current axes before calling it.

## 5. Plan
1. Sean's look at the pictures above (T002).

## Tests for the user
- T002 (Sean runs menu demos 2 to 7 and judges them: pace, whether each claim is plain from its figure): its steps are in `Documents/Claude/work_queue.md`, "Waiting on the user".

Code checks (no person needed), Claude's hidden test `C:\Users\snb10\Desktop\Claude\Project_PlotRoad\scratch\claudeRun_W017_testDemos.m`, 2026-12-10: the demo runs without error, prints nothing, saves exactly 7 step pictures, and leaves one figure, named "Demo: plotting on a map".

## Open questions

### Question list
(none)

## Change log
- 2026-12-10, Sean (17:02): "For the demo maps, I'm wondering whether or not we want to show via another panel or even two the ability to relocate on different named zoom to regions. For example, having a bunch of subplots that show those different zoom in locations. by region name. ... Maybe we should prototype that image before committing to it." Claude's prototype (`C:\Users\snb10\Desktop\Claude\Project_PlotRoad\scratch\W017_regionsPrototype.jpg`), then Q024: tour, grid, both, or neither? Sean: "A: tour, then the grid (Recommended)" (D016). Step 5 became the tour, step 6 the grid, step 7 the summary.
- 2026-12-10, Q017 (Claude to Sean): the rings sit at the Pendulum for illustration; keep, or use a real roadside-unit location? Sean: "A: keep Pendulum (Recommended)" (D013).
- 2026-12-10, Claude: file written (W017), with the step pictures from the demo's own run. First run: `plotLLCircle` needs the center as `[lat lon alt]` (3 columns); fixed in the demo.

## Sources
- Sean, 2026-12-10 15:47 (one step-by-step file per demo), 16:12 ("Start MD2 to MD7").
- The old example sections for `plotLL`, `plotLLI`, `plotLLCircle` and `zoomToRegion` in `script_demo_plotRoad.m` (removed in this batch, Q014 A).
