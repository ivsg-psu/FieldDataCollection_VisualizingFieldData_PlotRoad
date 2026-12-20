# README_DATA.md
Last update:  2026-11-29 by S. Brennan

IVSG template: README_DATA v1.0 (2026-11-29)

This readme is based on the IVSG README template in the repository: Errata_Tutorials_ReadmeTemplate. The goal of a readme is to guide users by providing information on how to get started, installations, Help and other information about your project. In IVSG, we typically edit markdown files (such as README.md) in Visual Code Studio (vscode) because it allows preview of the markdown. To see the preview in vscode, you can right-click on the editor Tab and select Open Preview (Ctrl+Shift+V) or use the Command Palette (Ctrl+Shift+P) to run the Markdown: Open Preview to the Side command (Ctrl+K V). In general, opening the preview to the side is easier to edit (Ctrl+K V).

## Description

Explain what data exists in this area. Your description should explain concisely - in one paragraph - the reasons for the data: what does it contain? why was it saved? who created it? Which codes or methods created the data? when? how is it typically used? when was it last updated? what are the major releases of the data? 

For lengthy explanations, use the wiki feature and link to it here at the bottom of the description.

### DriveOnMap_ReberToCreamery.mat (added 2026-12-20)
- **What:** a simulated drive on Penn State's campus roads, from the Reber Building to the Berkey Creamery (59.3 s, 1473 m, every 0.05 s), used by menu demo 8 (`DemoScripts/script_demo_plotRoad_driveOnMap.m`).
- **Variables:** `drive` (Time, X, Y, Yaw, Value = speed in mph, SteeringAngle, Station: the inputs of `fcn_plotRoad_plotDriveOnMap`), `referenceLLA`, `routeLatLon` (the road route), `places` (the two places), `speedLimitMph` and `speedPlanMph` ([station mph] rows), `vehicleParameters` (a 2013 Toyota Prius), `source` (how it was made).
- **Made by:** the VDClass repo, steps 1 to 5 of its `DemoScripts/script_demo_VD_osmRouteDrive.m` (VDClass commit af1d5b3, 2026-12-19), from a saved OpenStreetMap extract (nothing queried live): its 7-degree-of-freedom model drives as fast as the tires allow, so the top speed is 91 mph against a posted 15 mph limit. A simulation only. Copied into PlotRoad with the repo owner's approval (PlotRoad decision D043).
- **Credit:** Map data © OpenStreetMap contributors, under the Open Database License (ODbL).

---

## Getting Started

* Which file should someone start with to see how the data is used?

### Dependencies

* Codes which use this data?
* Other data that must be installed?
* Other codes that are needed to use the data?

### Installing

* The install instructios area should note:

1. what type and version of software is needed? (MATLAB 2021a, ROS Kinetic, Ubuntu 20.04LTS, Windows 11?)
2. what file to read first?
3. what code to execute first?
4. how does one know that the installation worked after unning the code?

* Hopefully, this information is on the main README.md for your code repo.

### Executing program
* This area should explain how to run the code to see and confirm the data's integrity.

---
## Help

### Documentation

- Tell the user where in the documentation to find information on how to use the data.
