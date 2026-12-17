# Where should OSM download, network, routing and map-feature code live?

Study of 2026-12-17 (written 17:42 ET), asked by Sean Brennan at 17:05. No code was written or run. This is an assessment and a staged plan, for review.

## Review now

**(Claude to user)**

- **Decided (Q057 A, Sean, 2026-12-17 18:14, D032):** a small non-MATLAB ingest step is acceptable (the `osmium` command-line tool plus one short Python script, run as separate programs that write files), with the week-1 gate experiment of section 8 deciding whether it holds. The gate has not been run.
- Section 1 is the whole answer in seven lines; section 8 is the plan; section 9 says what would show it is wrong.
- Layout note: this file was written before its author re-read the design-file template; sections "Review now", "Open questions" and "Change log" were added to match it, and the numbered sections keep their numbers.

**How it was done.** Seventeen read-only agents: five read local code (PlotRoad, the VDClass plotting function, VDClass's OSM functions, OSM2SHP, ImportingOSMxml), six surveyed outside tools on the web, three wrote competing structures, two checked them (one re-verified the load-bearing facts on primary web pages; one scored the proposals and listed gaps). Every statement below is marked by its source:

- **[read]** an agent read it in local source, with file and line in its report;
- **[web]** an agent read it on a primary web page on 2026-12-17;
- **[est]** an estimate, a recollection or a judgment. Nothing here was measured.

## 1. The answer in brief

1. **One new repo, not PlotRoad, not OSM2SHP, not ImportingOSMxml.** Its seed is the five OSM functions already in VDClass.
2. **One repo, not several, for download, network, routing and feature tables.** The hard part is one shared problem (what OSM tags mean, and how ways become a network). Splitting it puts one table layout across several release boundaries.
3. **Stages are separated by a file contract inside that repo**, not by repo boundaries: a dated "map bundle" folder of tables on disk.
4. **A second repo later** for associating imagery and LIDAR with the roads. It has different data, toolboxes and pace.
5. **PlotRoad gets only data-agnostic plotting primitives.** Nothing in PlotRoad should know an OSM tag. The near-term set is about a week of work.
6. **The first decision is Sean's:** whether a small non-MATLAB ingest step (the `osmium` command-line tool plus one short Python script) is acceptable. Base MATLAB has no reader for the compact `.osm.pbf` format **[est: no reader found; a negative, not proven]**.
7. **Nothing should be built until a one-week gate experiment passes** (section 8). No part of this design has been run.

## 2. What the local code is

| Code | What it is | Verdict |
|---|---|---|
| VDClass `fcn_VD_osmRead`, `osmRoadGraph`, `osmRoute`, `osmRouteToPath`, `osmFindPlace` (`Functions\Maps\`) | A clean, tested, toolbox-free chain: read XML → `digraph` → shortest-distance route → 1 m reference path. One-ways, reverse one-ways, roundabouts, a basic access filter. None of the five uses a VDClass structure. **[read]** | **The seed.** Correct in kind at campus scale (31,337 nodes); not yet a general library. |
| VDClass `fcn_VD_plotDriveOnMap` (request REQ_VDClass_W097, card W021) | Plotting only. No OSM code. Takes plain arrays. **[read]** | Stays a PlotRoad plotting task; independent of the OSM question. |
| OSM2SHP | Shapefile viewer and polyline extractor, plus an unfinished PennDOT-to-OSM matching experiment inline in a 1,751-line demo. No download, topology or routing. **[read]** | Freeze. Its shapefile step drops node identity, intersection splitting and turn restrictions. Keep its Pennsylvania `.osm.pbf`. |
| ImportingOSMxml | A 2010–2012 File Exchange package plus a group start that stopped in December 2021. Graph builder reads only the first tag of a way, never reads `oneway`; router counts hops. **[read]** | Archive. Keep its 13 small extracts of Test Track and I-99 sites as test inputs. |
| PlotRoad | All map plots go through `fcn_plotRoad_plotLL`: online satellite basemap hard-coded, fixed zoom, Test Track defaults. No offline path. Never timed above about 1,500 points. **[read]** | Needs a small set of general additions (section 5). |

**A correction to the starting premise.** The two files VDClass handed to PlotRoad contain no OSM code. The OSM-to-path example Sean described is real, but it lives in the five VDClass functions above, which were not part of the request.

**Gaps in the VDClass seed, in order of weight [read]:**

1. Node tags and relations are thrown away when reading. This blocks turn restrictions, gates, signals, buildings mapped as multipolygons, and most of the feature information the fourth need asks for.
2. Cost is distance only. Speed is not on the graph edges and there are no defaults by road class.
3. No download code.
4. The reader does a full lookup per way and is untested above one campus. It gives silently wrong output on XML written with single quotes.
5. Simplified rules: no implied one-way for motorways; the access-tag hierarchy is not applied; parking aisles are routable.
6. Start and end snap to the nearest node, not the nearest point on a road.
7. Lengths use a flat-earth constant that is about 0.1–0.25% off **[est: the reader's arithmetic]**, against a header claim of centimetres per kilometre.

## 3. Why one repo, and why not the other homes

**The difficulty is concentrated, not spread.** Routing on MATLAB's `digraph` and `shortestpath` is about 100 lines **[read: the VDClass router]**. The hard parts are: parsing at scale, splitting ways into segments, one-way and access rules, speed defaults where no limit is tagged, turn restrictions, and snapping. The network, the router and the feature tables all read the same tables. That is one coherent problem.

**Splitting costs more here than in most groups.** IVSG libraries reach each other only through releases. With download, topology and routing in three repos, adding one column to the segment table needs three ordered releases and three `Utilities/` updates. In one repo it is one commit and one test.

**Where a split is justified:** where the data, the toolboxes or the language differ.

- The association of imagery and LIDAR with roads (Lidar and Mapping toolboxes, large data, research-grade unknowns). It should not hold back routing releases.
- The in-vehicle ROS 2 package (another language and operating system).

**Why not the existing homes:**

- **PlotRoad:** every repo that installs PlotRoad would inherit parsing, routing and gigabyte data that have nothing to do with plotting.
- **OSM2SHP and ImportingOSMxml:** new code would sit under broken tests and code that is wrong in kind.
- **VDClass:** the five functions are general; a vehicle-model library is the wrong home for a map library that PlotRoad, PathClass and field-data repos will also use.

The three proposals disagreed on how much to adopt from outside, but all three independently chose one new repo with this split. That agreement is weaker evidence than it looks: all three worked from the same digest.

## 4. The structure

![Flow chart of the proposed OSM data pipeline: a dated state file is filtered and ingested into a map bundle of tables, which feeds routing, plots and a later association repo](../Images/OSMPlacementStudy_structure.svg)

The same structure as text:

```
Geofabrik dated state file (.osm.pbf)        raw archive, never edited
        │  osmium: filter to roads, restrictions, features (and cut a corridor for the vehicle)
        ▼
ingest (one short pyosmium script, or the MATLAB XML reader for small areas)
        ▼
MAP BUNDLE  <Region>_<SnapshotDate>/          the contract between stages
   manifest (schema version, source file + checksum, tool versions, licence credit)
   nodes, ways, way_nodes, relations, relation_members, tags   raw tables
   segments, edges, movements                                  network tables
   features                                                    buildings, bridges, ramps, signals
        │                         │                          │
        ▼                         ▼                          ▼
  routing (MATLAB)        plots (PlotRoad primitives)   association repo (later)
  reference paths         OSM-aware wrappers in the      own GPS/LIDAR tables keyed
  for VDClass             OSM repo                       to segment ids
        │
        ▼
  export for the vehicle (GeoJSON graph for ROS 2; Lanelet2/OpenDRIVE much later)
```

Points that carry weight:

1. **Tags in a long table** (type, id, key, value) with the original keys. This replaces the key-mangling in the VDClass reader and avoids per-row JSON decoding.
2. **Own segment ids, pinned to a snapshot.** OSM ids are not stable: ways are split and merged **[web]**. Each segment stores (OSM way id, version, snapshot date, frozen geometry). Field measurements attach by (segment id, start fraction, end fraction, lateral offset).
3. **Own data in separate tables.** Under the OSM licence (ODbL), separate tables keyed to OSM ids stay the group's own **[web: a community guideline, not legal advice]**. OSM centerlines corrected with the group's RTK data and then shared would fall under share-alike.
4. **A speed-source column and a written policy.** In the US, `maxspeed` is tagged on about 6% of highway ways, `lanes` on about 9% **[web: taginfo counts; includes footways, so the share on drivable roads is higher but unmeasured]**. "Exclude roads posted above 45 mph" will mostly be decided by class defaults, so the rule for unknown speeds must be written down.
5. **One ENU origin convention.** VDClass uses the route's first point; PlotRoad uses environment flags **[read]**. This must be settled before the two meet.

## 5. What PlotRoad must build, and whether it is easy

The near-term set is easy: about a week in total **[est]**. The agents' estimates for single items differed by a factor of two to four, so the ranges below are honest ranges.

| # | Item | Effort [est] | When |
|---|---|---|---|
| 1 | `Basemap=` option, framing by data extent, fixed zoom, in `fcn_plotRoad_plotLL` | hours to 2 days | near |
| 2 | Timing test at 10^5–10^6 points (NaN-separated lines in one object already work) | hours | near |
| 3 | Categorical-colour LL plot with a legend (road class, toll) | hours to 2 days | near |
| 4 | Offline basemap helper: register a georeferenced image or an MBTiles file; re-register at each start | 1–2 days plus imagery preparation | near |
| 5 | XY-to-LLA for vehicle body lines (the VDClass function already does this through GPSClass) | hours | near, with W021 |
| 6 | LL polygons, labels, direction arrows | 1–2 days | middle |
| 7 | Image under an XY plot, correctly scaled | 2 days to a week | middle |
| 8 | General part of `fcn_VD_plotDriveOnMap` (card W021) | a week or more | independent of OSM |

Graph views, routes over a network and feature layers are thin wrappers in the OSM repo that call these primitives.

**Against Sean's list of 12:53 PM (card W021):**

- Body-line converter: item 5.
- Fixed-magnification plots from offline imagery: items 1 and 4. MATLAB's `readBasemapImage` gives a fixed-zoom image **[web]**; storage per route was not sized.
- Background image for an XY plot: item 7. Basemap images are in Web Mercator, so they must be reprojected to ENU; the cleaner source is an orthophoto GeoTIFF.
- Comparison of OSM, satellite and field data for a centerline: not PlotRoad. It belongs in the later association repo, with PlotRoad drawing the result.
- Lane-marking inference, textures, terrain overlays: long term; no proposal covered them.

**Weakest point of this section:** PlotRoad's primitives are unproven at network scale. If item 2 shows `plotLL` is slow with a state's roads, the OSM repo will call `geoplot` directly and the split becomes nominal.

## 6. What already exists, free, and how it fits

| Role | Tool | Fit |
|---|---|---|
| Raw data | Geofabrik dated state files (Pennsylvania 336 MB, whole US 11.5 GB) **[web]** | Adopt. Small enough to keep whole states. |
| Cut and filter | `osmium-tool` (GPL, run as a separate program; Windows build on conda-forge) **[web]** | Adopt. Extract by polygon and filter by tag, offline. |
| Ingest to tables | `pyosmium` (BSD; Windows wheels for Python 3.9–3.15) **[web]** | Adopt as a separate file-writing step, about 300 lines. Not through MATLAB's in-process Python bridge. |
| Network and routing | MATLAB `digraph` / `shortestpath` (base MATLAB) **[web]** | Adopt. Any edge column can be the cost, so time and fuel are one line each. |
| Features | Mapping Toolbox `readgeotable` (reads `.osm`, `.osm.pbf`) **[web]** | Cross-check only: no node references, no turn restrictions; building layers need the `.osm` extension. |
| Graph builder | OSMnx 2.2 (MIT; Python 3.12 or later) **[web]** | Validation only. No turn restrictions; its PBF reader takes no custom filter; `toll` is not kept by default. |
| Routing engines | GraphHopper (one Java 25 jar on Windows; published weight formula) **[web]** | Validation reference. No engine keeps the feature information, and none gives an exact fuel cost. |
| Map matching | Valhalla through `pyvalhalla` **[web, partly]** | Later, to tie GPS drives to way ids. |
| Lane-level, simulation | SUMO netconvert, Lanelet2 (Linux only), OpenDRIVE **[web]** | Exports, long term. Not the system of record. |
| MathWorks scene tools | Automated Driving Toolbox, RoadRunner **[web]** | Not for this: small scenes (under about 20 km²), paid, no routing attributes. |
| ROS 2 | Nav2 route server (GeoJSON graph) **[web]**; no maintained ROS 2 wrapper for any routing engine was found | Export target. Which ROS 2 releases ship it is unconfirmed. |

No MathWorks product builds a routable OSM graph **[web]**. The MATLAB-only route is possible but means owning a text parser at state scale, which is the largest risk the agents named.

## 7. Offline use

**OSM data: good.** Everything after the first download runs from the hard drive: the state file, the filter and cut, the bundle, the graph, the routes. A "roads within 50 miles of a route" query is a buffer polygon plus one `osmium` command. A 50-mile buffer on a long route covers roughly 40% to over half of Pennsylvania **[est]**, so on the PC it is simpler to keep the whole state filtered to roads and cut a corridor only for the vehicle. The public Overpass service is not suited to this (about 10,000 requests and 1 GB a day) **[web]**; it is fine for boxes of a few kilometres.

**Imagery: possible, but it must be staged before leaving.**

- Only the `darkwater` basemap ships with MATLAB; the Esri satellite basemap needs internet and cannot be downloaded **[web]**. PlotRoad's current map plots are therefore blank in the field.
- `addCustomBasemap` (Mapping Toolbox) takes raster MBTiles files and georeferenced images, and they persist between sessions if the file stays at the same path **[web]**. A drive letter that changes breaks it, so the helper should re-register at start.
- Free sources: Pennsylvania 15 cm leaf-off orthoimagery (PASDA), NAIP 0.6 m elsewhere. Their licence texts were not read.
- Copying tiles from OSM's or commercial tile servers into an offline store is prohibited **[web]**.
- Without Mapping Toolbox: draw the image under an XY plot (item 7).
- An unplanned corridor has no imagery. Nobody sized the storage.

## 8. Plan

**Gate, week 1 (before any repo exists).** One student, from written steps:

1. Installs `osmium` and `pyosmium`. *Fail: more than about an hour, or needs help.*
2. Filters the Pennsylvania file already on disk to roads and restrictions, writes the tables, loads them in MATLAB, builds the `digraph`. *Fail: load plus build over a few minutes, or over 16 GB; one route query over 5 s.*
3. Times `fcn_plotRoad_plotLL` on that network (item 2).
4. Records the read time of the VDClass reader on the campus file.

If step 1 or 2 fails, the design falls back to small areas through the MATLAB XML reader, and the plan below shrinks to that.

**Near term (weeks 2–6).**

1. Create the repo from the IVSG template; move the five VDClass functions with their tests. *Test: the campus route is still 1476 m.*
2. Fix the reader: keep node tags, read relations, long tag table, vectorised lookups, an error on unreadable ids.
3. Segments and edges with length (ENU or haversine), class, speed and speed source.
4. Routing options: cost by distance, time or a fuel map; filters for toll, class and posted speed. *Test: a synthetic network where each filter changes the route; the implied one-way and access rules as acceptance cases.*
5. PlotRoad items 1–5, one release. *Test: the demo draws a route with the network adapter disabled.*

**Middle term (2–6 months).**

- Turn restrictions (expansion only at restricted nodes); snapping to edges.
- Feature tables and segment-id linear referencing; one RTK drive attached to segments.
- Agreement with GraphHopper within about 2% on length for 20 routes.
- MBTiles basemap along one route; PlotRoad items 6–7.
- VDClass switches to a release of the new repo; its wrappers go.
- GeoJSON graph export, tried on a ROS 2 machine.

**Long term (6 months and beyond).**

- The association repo: imagery, aerial and vehicle LIDAR tied to segment and feature ids; the centerline-comparison tool; the PennDOT matching from OSM2SHP rebuilt on the tables.
- Snapshot refresh with geometry re-matching of segment ids.
- Lanelet2 or OpenDRIVE export if the vehicle stack needs lane-level maps.

## 9. Weakest points, and what would show this is wrong

1. **The Python step has no natural maintainer in a MATLAB group.** Mitigations: one small script with one job; bundles persist on disk if it rots; the MATLAB XML reader stays as a small-area cross-check. *Shown wrong by:* gate step 1.
2. **Nothing was run.** State-scale table loading and graph building in MATLAB are estimates. *Shown wrong by:* gate step 2.
3. **Rural OSM is a prior, not truth.** Centerlines can be metres to tens of metres off, and about 20% of US ways are still unreviewed 2007 imports **[web]**. A "good enough" router will silently differ from reality where tags are missing.
4. **The in-vehicle path is the least examined.** The vehicle computer, its ROS 2 release, and whether the route server accepts a latitude-longitude road graph are unknown.

## 10. Not checked; to settle before code is written

- Which toolboxes the group licenses (Mapping, Statistics, Lidar).
- Whether students can install conda or pip packages on the lab PCs.
- How MATLAB's `parquetread` handles 64-bit ids and long text columns; whether Parquet or another table format is the right contract.
- Imagery licences (PASDA, NAIP) and storage per route.
- Default speeds by road class for Pennsylvania.
- How long Geofabrik keeps dated files (keep own copies regardless).
- Whether the function prefix chosen for the new repo collides with an existing IVSG library.

## Open questions

- None open.

## Change log

- 2026-12-17 18:14: **Q057 (Claude to user)**, asked 17:44: is a small non-MATLAB ingest step acceptable in this group (the `osmium` command-line tool plus one short Python script, run as separate programs that write files)? (A) Yes, with the week-1 gate experiment of section 8 deciding whether it holds. (B) No, MATLAB only: the design then owns a text parser at state scale. **(User to Claude)** Sean, 18:14: "Q057: A, yes". Recorded as D032.

- 2026-12-17 17:42: first write (Claude), from the study Sean asked for at 17:05. Folder approvals for the study: Q055 A and Q056 A, recorded in `CLAUDE.local.md`.

## 11. Sources

The agents' full reports (file and line references, URLs, and each claim's confirmed/recalled mark) are in Claude's session output files, which are temporary. If any part of this study is to be relied on later, say so and Claude copies the reports into `Project_PlotRoad`.

Map data referred to here is © OpenStreetMap contributors, available under the Open Database License (openstreetmap.org/copyright).
