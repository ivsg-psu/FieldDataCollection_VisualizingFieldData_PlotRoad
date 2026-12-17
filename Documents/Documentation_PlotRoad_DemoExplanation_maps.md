# Demo: plotting on a map

*Script `DemoScripts/script_demo_plotRoad_maps.m`, menu option 3 of `script_demo_plotRoad`. Shows `fcn_plotRoad_plotLL`, `fcn_plotRoad_plotLLI`, `fcn_plotRoad_plotLLCircle` and `fcn_plotRoad_zoomToRegion` on the PSU Test Track centerline, over a satellite map. The rules every demo follows are in the Templates repo, `Documents/Documentation_Templates_DemoScripts.md` (template v1.6).*

**Status:** BUILT as a panel demo, 2026-12-17, Claude (W023, D018), unattended; Sean watched it on screen and passed it (T004, 2026-12-17 03:00, D020). The step-by-step version before it was built on 2026-12-10 (W017) with the tour and the grid of Sean's D016.

## Review now
**(Claude to user)**
- Nothing open: Sean's on-screen review passed (T004, 2026-12-17 03:00); see the Change log.

## How to run it

After `script_demo_plotRoad` has run once (it sets the path), from the repo root, type:
```
script_demo_plotRoad_maps
```
To open it at a chosen panel, for example the tour of the named areas (panel 6):
```
demoStartPanel = 6; script_demo_plotRoad_maps
```
The buttons along the bottom play and pause, step back and forward, change panel and change speed; the arrow keys, space, minus and plus do the same; × (or q) ends the demo. The satellite image comes from the internet; without a connection the map is blank (or a street map), but the data still plot.

## Panel by panel

| Panel | What it shows | What to notice |
|---|---|---|
| 1 of 8 | The goal; the satellite map of the Test Track alone | The view (limits) is fixed for panels 1 to 5, so the eye goes to what changes |
| 2 of 8 | `fcn_plotRoad_plotLL([], [], figNum)`: with no data, the map with a green star at the base station | The base station is the ENU origin: the data in meters are measured from it |
| 3 of 8 | `fcn_plotRoad_plotLL(LL, format, figNum)`: the centerline in yellow | Converted from meters to latitude and longitude with the GPS class, it lies on the track in the image: the evidence that the conversion is right |
| 4 of 8 | `fcn_plotRoad_plotLLI([Lat Lon I], format, colormap, figNum)`: each point colored by its distance from the base station, 32 colors | Near the base station (west) dark blue, the far east curve dark red; the color bar is in meters |
| 5 of 8 | `fcn_plotRoad_plotLLCircle(center, radius, ...)`: 6 rings out to 150 m around the Pendulum, yellow (inside) to red (outside), with the centerline back | The radius is in meters, though the map is in degrees: a radio's range drawn as it would be measured |
| 6 of 8 | `fcn_plotRoad_zoomToRegion('Test Track', regionName, 18, figNum)`: a tour of the 8 named areas, one step each ("Area 3 of 8: 'Vegetation Site One'") | Each step is one call with one name; the centerline stays, so it shows where an area meets the track (the rings are panel 5's only) |
| 7 of 8 | All 8 areas at once: an overview with a numbered marker per area, and a small map per area, each zoomed by its own `zoomToRegion` call | The overview's markers sit at the centers the small maps were zoomed to, so the list of places lives only in `zoomToRegion` |
| 8 of 8 | The summary, on the panel 7 maps | Every call draws into the figure's current map axes, so calls add to one map, and `zoomToRegion` moves whichever map is current |

## The idea

Every plotRoad map function takes a figure number as its last input and draws into that figure's current map axes (MATLAB `geoaxes`). A student types:
```
fcn_plotRoad_plotLL([], [], figNum);                                % the satellite map and the base station
h_line = fcn_plotRoad_plotLL(LL, 'y-', figNum);                     % latitude and longitude, format as in plot()
h_color = fcn_plotRoad_plotLLI([LL I], format, turbo(32), figNum);  % color by a third column, I
h_rings = fcn_plotRoad_plotLLCircle([lat lon 0], 150, [], autumn(6), [6 90], figNum);  % 6 rings to 150 m, 90 points each
fcn_plotRoad_zoomToRegion('Test Track', 'Pendulum', 18, figNum);   % jump to a named area, zoom level 18
```
`plotLLI`, like `plotXYI` in menu demo 1, gives each point the *nearest* of the colormap's colors and draws one line per color; the color bar is drawn to match (end bands half width). The ring center is given as `[latitude longitude altitude]`. `zoomToRegion` knows 8 areas: 'Bridge', 'Pendulum', 'Vegetation Site One', 'Vegetation Site Two', 'Nominal Site', 'Vehicle Durability Course', 'Crash Test Course' and 'Vehicle Handling Area' (spaces and capitals are allowed). `plotLL` also shifts the data very slightly, by the alignment flags `MATLABFLAG_PLOTROAD_ALIGNMATLABLLAPLOTTINGIMAGES_...` that `script_demo_plotRoad` sets, because MATLAB's images are very slightly off at the Test Track.

**The data:** `Data/Centerline_OriginalTrackLane_InnerMarkerClusterCenterOfDoubleYellow.mat`, variable `XY_data`: the centerline of the Test Track's original lane in meters East and North of the base station; every 10th point is kept (1566 points), for speed. The GPS class (GPSClass library, `ENU2WGSLLA`) converts them to latitude and longitude. The intensity, each point's distance from the base station (123 to 486 m), is computed by the demo, not measured. The rings sit at the Large Impact Pendulum for illustration (D013).

Three details of the panel version (measured in Claude's hidden run, 2026-12-17):
- **The maps are drawn on their own map axes.** The navigator's plot axes are ordinary axes, and a map cannot be drawn into them, so each map panel hides them and makes map axes in exactly the same place, tagged `demoPanels_tile` (the navigator deletes them before the next step). The map's box therefore never moves; the color bar in panel 4 sits just right of it instead of shrinking it, and the legend is placed under it, as the navigator places its own.
- **32 colors in panel 4, not 256.** Each panel is redrawn from scratch whenever the reader steps to it, and `plotLLI` makes one plot per color.
- **The grid fits the figure.** The step-by-step version widened the figure for the 9 maps; the panel version keeps the navigator's figure and lays the maps out between the narration and the control strip.

## The picture

The summary (panel 8):

![Panel 8: an overview of the Test Track with the 8 named areas numbered, and one small zoomed satellite map per area, titled with the name to type](../Images/DemoExplanation_maps_lastPanel.png)

## Try this

- Change `zoomLevelForRegion` to 17 or 19 and watch the tour (panel 6) and the small maps (panel 7) zoom out or in.
- In panel 5, set `ringRadius` to 300 or `numberOfRings` to 3, or center the rings on another point: the area centers are in `fcn_plotRoad_zoomToRegion`.

## Where it is tested

`Functions/script_test_fcn_plotRoad_plotLL.m`, `script_test_fcn_plotRoad_plotLLI.m`, `script_test_fcn_plotRoad_plotLLCircle.m` and `script_test_fcn_plotRoad_zoomToRegion.m` test the four functions; `script_test_fcn_plotRoad_demoPanels.m` tests the navigator. Claude's hidden check of the demo (2026-12-17, `Project_PlotRoad\scratch\claudeRun_W023_check_maps.m`, which runs `claudeRun_W023_checkDemos.m`): prints nothing, 8 panels (the tour 8 steps), played through in about 38 s, the plot box fixed in every panel, at most 9 map axes at once (the grid) and back to 1 map stepping forward and back (nothing left behind), no warnings. Drawing a step takes 0.3 to 0.6 s for one map (satellite tiles included) and 1.1 to 1.5 s for the 9-map grid.

## Change log
- 2026-12-10, Claude: first written as `Documentation_PlotRoad_DemoMaps.md` (W017, menu demo MD3), one picture per step; the rings kept at the Pendulum (Q017 A, D013); Sean's idea of the named areas side by side became a tour of all 8, then a grid (Q024 A, D016); `plotLLCircle` needs the center as `[lat lon alt]`.
- 2026-12-17, Claude (W023, D018): renamed to the template's name and rewritten for the panel demo, in the template's layout (how to run, panel by panel, the idea, one picture, try this, where tested). The old step 1 (the map from `plotLL` with no data) is now the setup panel; a goal panel shows the map alone; the tour is one panel with a step per area; the grid fits inside the navigator's figure. The seven step pictures (`Images/script_demo_plotRoad_maps_step*.jpg`) are no longer used.
- 2026-12-17 03:00, Sean (T004 passed, D020): "New demo format looks fine"; each panel's point is plain (may be refined later). Review items closed, as built: each panel's point and the pace (3 s a panel, 1.5 s per area in the tour); the grid of the 8 areas inside the demo's figure (each small map about 115 x 150 pixels at the opening size).

## Sources
- Templates repo, `Documents/Documentation_Templates_DemoScripts.md` sections 2, 3 and 6 (the demo script, the panel demo and its explanation file), read 2026-12-17.
- The step-by-step version of this file (2026-12-10) and its demo, for the story and the teaching points.
