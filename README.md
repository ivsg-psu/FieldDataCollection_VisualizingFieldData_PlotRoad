# FieldDataCollection_VisualizingFieldData_PlotRoad

<!--
The following template is based on:
Best-README-Template
Search for this, and you will find!
>
<!-- PROJECT LOGO -->
<br />
<p align="center">
  <!-- <a href="https://github.com/ivsg-psu/FeatureExtraction_Association_PointToPointAssociation">
    <img src="images/logo.png" alt="Logo" width="80" height="80">
  </a> -->

  <h2 align="center"> # FieldDataCollection_VisualizingFieldData_PlotRoad
  </h2>

  <pre align="center">
    <img src="./Images/plotRoad.jpg" alt="Plot of a trace on the road of LTI Test Track" width="960" height="540">
</pre>

  <p align="center">
    The purpose of this code is to plot various types of geometric shapes and LLA and ENU data on geoplot or ENU plots. This library aims to visualize collected data, for example including color-mapping key variables onto geo-locations, thus allowing easy geo-data analysis.
    <br />
  </p>
</p>


IVSG template: README v1.0 (2026-11-29)

***

<!-- TABLE OF CONTENTS -->
<details>
  <summary>Table of Contents</summary>
  <ol>
    <li>
      <a href="#about-the-project">About The Project</a>
    </li>
    <li>
        <a href="#getting-started">Getting Started</a>
        <ul>
        <li><a href="#installation">Installation</a></li>
      </ul>
    </li>
    <li><a href="#repo-structure">Repo Structure</a>
      <ul>
        <li><a href="#top-level-directories">Top-Level Directories</li>
        <li><a href="#dependencies">Dependencies</li>
      </ul>
    </li>
      <li><a href="#functions">Functions</li>
      <ul>
        <li><a href="#core-functions">Core Functions</li>
        <ul>
          <li><a href="#fcn_plotroad_plotxy">fcn_plotRoad_plotXY - plots XY data with user-defined formatting</li>
          <li><a href="#fcn_plotroad_plotxyi">fcn_plotRoad_plotXYI - plots XY data with intensity color mapping</li>
          <li><a href="#fcn_plotroad_plotxyz">fcn_plotRoad_plotXYZ - plots XYZ data with user-defined formatting strings</li>
          <li><a href="#fcn_plotroad_plotxyzi">fcn_plotRoad_plotXYZI - plots XYZ data with intensity color mapping</li>
          <li><a href="#fcn_plotroad_plotll">fcn_plotRoad_plotLL - geoplots Latitude and Longitude data with user-defined formatting strings</li>
          <li><a href="#fcn_plotroad_plotlli">fcn_plotRoad_plotLLI - geoplots Latitude and Longitude data with intensity color mapping</li>
        </ul>
        <li><a href="#animation-functions">Animation Functions</li>
        <ul>
          <li><a href="#fcn_plotroad_animatehandlesonoff">fcn_plotRoad_animateHandlesOnOff - animates a list of handles by on/off</li>
          <li><a href="#fcn_plotroad_animatehandlesdataslide">fcn_plotRoad_animateHandlesDataSlide - animates a list of handles by data sliding</li>
          <li><a href="#fcn_plotroad_animateplot">fcn_plotRoad_animatePlot - creates animations of various plot types</li>
        </ul>
        <li><a href="#supporting-functions">Supporting Functions</li>
        <ul>
          <li><a href="#fcn_plotroad_calcrectanglexyz">fcn_plotRoad_calcRectangleXYZ - finds the XY(Z) coordinates of a rectangle</li>
          <li><a href="#fcn_plotroad_plottracexy">fcn_plotRoad_plotTraceXY - plots EN components of ENU data as a trace</li>
          <li><a href="#fcn_plotroad_plottracell">fcn_plotRoad_plotTraceLL - plots LL components of LLA data as a trace</li>
          <li><a href="#fcn_plotroad_plotheadtailxy">fcn_plotRoad_plotHeadTailXY - marks the start and end of XY data</li>
          <li><a href="#fcn_plotroad_plotheadtailll">fcn_plotRoad_plotHeadTailLL - marks the start and end of LL data on a map</li>
          <li><a href="#fcn_plotroad_plottraces">fcn_plotRoad_plotTraces - plots traces in LLA, ENU, and/or STH coords given one of three formats, returning all formats</li>
          <li><a href="#fcn_plotroad_calclaneboundaries">fcn_plotRoad_calcLaneBoundaries - calculates left and right lane boundaries by projecting a fixed distance from XYdata</li>
          <li><a href="#fcn_plotroad_calclaneboundingbox">fcn_plotRoad_calcLaneBoundingBox - generates polyshape bounding box of lane</li>
          <li><a href="#fcn_plotroad_plotllcircle">fcn_plotRoad_plotLLCircle - geoplots a circle</li>
          <li><a href="#fcn_plotroad_reducecolormap">fcn_plotRoad_reduceColorMap - produces a reduced colorMap matrix</li>
          <li><a href="#fcn_plotroad_zoomtoregion">fcn_plotRoad_zoomToRegion - zooms into a pre-specified region</li>
        </ul>
        <li><a href="#drive-on-a-map-functions">Drive-on-a-map functions</a></li>
        <ul>
          <li><a href="#fcn_plotroad_plotdriveonmap">fcn_plotRoad_plotDriveOnMap - draws a drive on a map, with a camera that follows the vehicle</li>
          <li><a href="#fcn_plotroad_calcobjectll">fcn_plotRoad_calcObjectLL - places an outline measured in an object's own frame onto latitude and longitude</li>
          <li><a href="#fcn_plotroad_plotobjectll">fcn_plotRoad_plotObjectLL - draws an object's outline on a map, as a marker when zoomed out</li>
          <li><a href="#fcn_plotroad_colorramp">fcn_plotRoad_colorRamp - gives a named color ramp</li>
          <li><a href="#fcn_plotroad_writegifframe">fcn_plotRoad_writeGifFrame - adds a figure's picture to an animated GIF</li>
        </ul>
        <li><a href="#demo-functions">Demo functions</a></li>
        <ul>
          <li><a href="#fcn_plotroad_demopanels">fcn_plotRoad_demoPanels - plays a demo as a list of panels in one figure</li>
          <li><a href="#fcn_plotroad_demomenu">fcn_plotRoad_demoMenu - shows the repo's demos as a menu in one figure</li>
          <li><a href="#fcn_plotroad_demoicon">fcn_plotRoad_demoIcon - draws one of the demo controls' icons</li>
        </ul>
        <li><a href="#repo-checks">Repo checks</a></li>
        <ul>
          <li><a href="#fcn_plotroad_checkreadme">fcn_plotRoad_checkReadme - checks README.md against the code</li>
        </ul>
      </ul>
    <li><a href="#usage">Usage</a></li>
    <li><a href="#release-notes">Release notes</a></li>
    <li><a href="#license">License</a></li>
    <li><a href="#contact">Contact</a></li>
  </ol>
</details>

<!-- ABOUT THE PROJECT -->
## About The Project

A little about the ADS project for which this repository was created:

The USDOT ADS Demonstration Grants Program appropriated funding for a "highly automated vehicle research and development program" to fund planning, direct research, and demonstration grants for ADS and other driving automation systems and technologies. The demonstration grant included funds for testing the safe integration of ADS into our Nation's on-road transportation system. PennDOT plans to utilize these funds for research and development, planning, testing, demonstrating, and deploying the safe integration of AVs in the work zones through this grant. Through this demonstration, PennDOT and the project team aim to solve the challenge of safe integration of AVs into most work zones by examining if improved connectivity, enhanced visibility, and HD mapping will enable AVs to safely travel the work zones. The team will demonstrate how the operation of AVs in work zones can be tested, improved and standardized in three phases, this repository is built for phase 2.

The team has identified 17 common work zone scenarios/configurations in different urban, rural, and suburban settings on limited access facilities and urban arterials, typical to not only Pennsylvania, but other states too. Connected vehicle equipment will be added to the appropriate traffic control devices, construction workers and vehicles (collectively called work zone artifacts). Pavement markings and work zone artifacts will be enhanced with special coatings to improve visibility specifically for the AVs. For each of the work zone scenarios, the team will conduct simulation and closed track testing at the PSU test track.

You can find more information about the ADS project at :
<a href="https://www.penndot.pa.gov/ProjectAndPrograms/ResearchandTesting/Autonomous%20_Vehicles/Pages/ADS-Demonstration.aspx">PennDOT ADS Project</a>

This repository was created to better visualize and plot the location and time data collected by the CV2X communication system. The functions in this repo can also be used to plot geometric shapes that represent range of coverage and Autonomous Vehicle (as a rectangle).

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

## Getting Started

### Installation

1. Make sure to run MATLAB R2025b or later. Other releases get a warning when the demo script starts.

2. Clone the repo

   ```sh
   git clone https://github.com/ivsg-psu/FieldDataCollection_VisualizingFieldData_PlotRoad
   ```

3. Run the main script in the root of the folder, script_demo_plotRoad.m. The first time it runs, it downloads the latest release of each required library from GitHub, unzips each into its own folder under ./Utilities, and adds those folders to the MATLAB path. An internet connection is needed for this first run. On later runs, or if the computer is offline, the libraries already in ./Utilities are used. To force a fresh install, delete the Utilities folder and run script_demo_plotRoad again.

4. Confirm it works! If the code works, script_demo_plotRoad runs without errors and then opens a menu of demos in its own figure. Click a demo (or type its number) to watch it; each demo plays in one figure, with buttons to pause, step back and forward, and change speed. Close (or q) leaves the menu. See <a href="#usage">Usage</a>.

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

## Repo Structure

### Top-Level Directories

The following are the top level directories within the repository:
<ul>
<li>/Data folder: The data folder contains any .mat or csv files that are used as inputs for the plotting functions</li>
 <li>/Functions folder: Contains all functions and their test scripts.</li>
 <li>/DemoScripts folder: The demos that script_demo_plotRoad's menu runs, one script per topic. Each can also be run on its own.</li>
 <li>/Images folder: The pictures and animated GIFs this README and the demo explanations show, one or more per function; Images/README_IMAGES.md says how they are named.</li>
 <li>/Documents folder: One explanation per demo, panel by panel, with a picture of its last panel (Documentation_PlotRoad_DemoExplanation_&lt;topic&gt;.md), and other documents.</li>
 <li>/Installer folder: The installer function that script_demo_plotRoad uses to download and install the dependencies. It is a copy of fcn_DebugTools_autoInstallRepos from DebugTools.</li>
 <li>/LargeData folder: Data files too large for GitHub. Not part of the repo (it is in .gitignore).</li>
 <li>/Utilities folder: Created by the installer on the first run of script_demo_plotRoad. Holds the dependencies, one folder per library, named by library and release date. Not part of the repo (it is in .gitignore).</li>
</ul>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

### Dependencies

PlotRoad lists the libraries it uses directly in dependencies.json, at the repo root (one entry per library: its Name, its GitHub URL, and the Subfolders to put on the path; each library lists its own dependencies the same way, and the installer installs those too). An entry may also give a Prefix, when a library's function names do not start with its Name (GPSClass's start with fcn_GPS_). DebugTools is always installed first. The following libraries are downloaded and installed automatically by script_demo_plotRoad (see <a href="#installation">Installation</a>):

* [Errata_Tutorials_DebugTools](https://github.com/ivsg-psu/Errata_Tutorials_DebugTools) - The DebugTools repo is used for the initial automated folder setup, the release test, turning plot format strings (such as 'b-') into line properties, and splitting a trace at its NaN rows. PlotRoad's functions check their inputs with MATLAB's own functions, not with DebugTools.

* [FieldDataCollection_GPSRelatedCodes_GPSClass](https://github.com/ivsg-psu/FieldDataCollection_GPSRelatedCodes_GPSClass) - This library contains code to support conversions among coordinate systems commonly used for GPS data. These include: East-North-Up (ENU), Latitude-Longitude-Altitude (LLA), and Earth-Centered-Earth-Fixed (ECEF) systems. Note that UTM coordinates are not yet supported.

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

## Functions

Each function takes its figure number as the option `FigNum=` (for example `fcn_plotRoad_plotXY(XYdata, 'b-', FigNum=1)`). The older form, with the figure number as the last input (`fcn_plotRoad_plotXY(XYdata, 'b-', 1)`), still works and gives the same result; it will be removed once no code uses it. `FigNum=-1` runs in fast mode: no input checks, no plot. `fcn_plotRoad_plotTraces` takes three figure numbers, so it keeps its inputs as they are; it makes only the plots given a figure number.

### Core Functions

#### fcn_plotRoad_plotXY

plots XY data with user-defined formatting strings

 **FORMAT:**

  ```Matlab
    h_plot = fcn_plotRoad_plotXY(XYdata, (plotFormat), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotXY.jpg" alt="fcn_plotRoad_plotXY picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotXY</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotXYI**

plots XY data with intensity color mapping

 **FORMAT:**

  ```Matlab
    [h_plot, indiciesInEachPlot] = fcn_plotRoad_plotXYI(XYIdata, (plotFormat), (colorMapStringOrMatrix), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotXYI.jpg" alt="fcn_plotRoad_plotXYI picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotXYI</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotXYZ**

plots XYZ data with user-defined formatting strings

 **FORMAT:**

  ```Matlab
    h_plot = fcn_plotRoad_plotXYZ(XYZdata, (plotFormat), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotXYZ.jpg" alt="fcn_plotRoad_plotXYZ picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotXYZ</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotXYZI**

plots XYZ data with intensity color mapping

 **FORMAT:**

  ```Matlab
    [h_plot, indiciesInEachPlot] = fcn_plotRoad_plotXYZI(XYZIdata, (plotFormat), (colorMap), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotXYZI.jpg" alt="fcn_plotRoad_plotXYZI picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotXYZI</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotLL**

geoplots Latitude and Longitude data with user-defined formatting strings

 **FORMAT:**

  ```Matlab
    h_geoplot = fcn_plotRoad_plotLL((LLdata), (plotFormat), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotLL.jpg" alt="fcn_plotRoad_plotLL picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotLL</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotLLI**

geoplots Latitude and Longitude data with intensity color mapping

 **FORMAT:**

  ```Matlab
    [h_geoplot, indiciesInEachPlot] = fcn_plotRoad_plotLLI(LLIdata, (plotFormat), (colorMap), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotLLI.jpg" alt="fcn_plotRoad_plotLLI picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotLLI</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

### Animation functions

#### **fcn_plotRoad_animateHandlesOnOff**

animates a list of handles by on/off

This function creates an animation of handles by turning selected plots
on/off in sequence, creating the appearance of motion. If an array of
handles is given in a sequence [h(1); h(2); h(3); ... etc], then when
timeIndex is set to 1, then only h(1) is shown. When set to 2, then only
h(2) is shown. When h(1)...h(M) are set up in sequence, the illusion of
motion is created. A user-defined skipInterval can be given to create
intervals other than 1 to 2 to 3. For example, a skip interval of 3 jumps
from (1 and 4 and 7...) to (2 and 5 and 8... ) etc.

 **FORMAT:**

  ```Matlab
  fcn_plotRoad_animateHandlesOnOff(timeIndex, handleList, Xdata, Ydata, (skipInterval), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_animateHandlesOnOff.gif" alt="fcn_plotRoad_animateHandlesOnOff picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_animateHandlesOnOff</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_animateHandlesDataSlide**

animates a list of handles by data sliding

This function creates an animation of handles by "sliding" data through
the handles. For example, assume 4 data handles are given as
handleList(1)...handleList(4), and each handle points to a plot of [1xN]
data in X, and [1xN] data in Y, and Xdata and Ydata both contain
matricies [KxN] which contain K timesteps of data in X and Y
respectively, as rows. The code "slides" the data "up" into the handles
such that, at the first time interval, handleList(4) is filled with the
first row of X and Y data. At the second time interval, handleList(3) is
filled with the first row, and handleList(4) is the second row. At the
3rd time interval, handleList(2) is filled with the 1st row,
handleList(3) the 2nd row, and handleList(4) the 3rd row. Etc. This
"sliding" method allows formatting defined within the handle definitions
to be applied repeatedly across a data set, creating the illusion of
animation.

 **FORMAT:**

  ```Matlab
  fcn_plotRoad_animateHandlesDataSlide(timeIndex, handleList, Xdata, Ydata, (afterPlotColor), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_animateHandlesDataSlide.gif" alt="fcn_plotRoad_animateHandlesDataSlide picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_animateHandlesDataSlide</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_animatePlot**

creates animations of various plot types

 **FORMAT:**

  ```Matlab
  h_animatedPlot = fcn_plotRoad_animatePlot(plotTypeString, timeIndex, h_animatedPlot, plotData, (plotFormat), (colorMap), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_animatePlot_plotXY_follow.gif" alt="fcn_plotRoad_animatePlot_plotXY_follow picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_animatePlot with PlotXY in follow mode</figcaption>

  <img src="./Images/fcn_plotRoad_animatePlot_plotXY_global.gif" alt="fcn_plotRoad_animatePlot_plotXY_global picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_animatePlot with PlotXY in global mode</figcaption>

  <img src="./Images/fcn_plotRoad_animatePlot_plotXYI_follow.gif" alt="fcn_plotRoad_animatePlot_plotXYI_follow picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_animatePlot with PlotXYI in follow mode</figcaption>

  <img src="./Images/fcn_plotRoad_animatePlot_plotXYI_global.gif" alt="fcn_plotRoad_animatePlot_plotXYI_global picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_animatePlot with PlotXYI in global mode</figcaption>

  <img src="./Images/fcn_plotRoad_animatePlot_plotLL_follow.gif" alt="fcn_plotRoad_animatePlot_plotLL_follow picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_animatePlot with PlotLL in follow mode</figcaption>

  <img src="./Images/fcn_plotRoad_animatePlot_plotLL_global.gif" alt="fcn_plotRoad_animatePlot_plotLL_global picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_animatePlot with PlotLL in global mode</figcaption>

  <img src="./Images/fcn_plotRoad_animatePlot_plotLLI_follow.gif" alt="fcn_plotRoad_animatePlot_plotLLI_follow picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_animatePlot with PlotLLI in follow mode</figcaption>

  <img src="./Images/fcn_plotRoad_animatePlot_plotLLI_global.gif" alt="fcn_plotRoad_animatePlot_plotLLI_global picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_animatePlot with PlotLLI in global mode</figcaption>

</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

### Supporting functions

#### **fcn_plotRoad_calcRectangleXYZ**

finds the XY(Z) coordinates of a rectangle

 **FORMAT:**

  ```Matlab
    cornersXYZ = fcn_plotRoad_calcRectangleXYZ(centerPointXYZ, LWH, (yawAngle), (centerOffsetLWH), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_calcRectangleXYZ.jpg" alt="fcn_plotRoad_calcRectangleXYZ picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_calcRectangleXYZ</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotTraceXY**

plots EN components of ENU data as a trace

 **FORMAT:**

  ```Matlab
    h_plot = fcn_plotRoad_plotTraceXY(XYdata, (plotFormat), (flag_plot_headers_and_tailers), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotTraceXY.jpg" alt="fcn_plotRoad_plotTraceXY picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotTraceXY</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotTraceLL**

plots LL components of LLA data as a trace

 **FORMAT:**

  ```Matlab
    h_plot = fcn_plotRoad_plotTraceLL(LLdata, (plotFormat), (flag_plot_headers_and_tailers), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotTraceLL.jpg" alt="fcn_plotRoad_plotTraceLL picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotTraceLL</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotHeadTailXY**

marks the start (head, green circle) and end (tail, red X) of XY data

 **FORMAT:**

  ```Matlab
    fcn_plotRoad_plotHeadTailXY(XYdata, (plotFormat), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotHeadTailXY.jpg" alt="fcn_plotRoad_plotHeadTailXY picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotHeadTailXY</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotHeadTailLL**

marks the start (head, green circle) and end (tail, red X) of LL data on a map

 **FORMAT:**

  ```Matlab
    fcn_plotRoad_plotHeadTailLL(LLdata, (plotFormat), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotHeadTailLL.jpg" alt="fcn_plotRoad_plotHeadTailLL picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotHeadTailLL</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotTraces**

plots traces in LLA, ENU, and/or STH coords given one of three formats, returning all formats

 **FORMAT:**

  ```Matlab
         [LLA_trace, ENU_trace, STH_trace]  = fcn_plotRoad_plotTraces(...
         Trace_coordinates, input_coordinates_type,...
         (plotFormat),...
         (reference_unit_tangent_vector),...
         (flag_plot_headers_and_tailers),...
         (LLA_figNum), (ENU_figNum), (STH_figNum));
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotTraces.jpg" alt="fcn_plotRoad_plotTraces picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotTraces</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_calcLaneBoundaries**

calculates left and right lane boundaries by projecting a fixed distance from XYdata

 **FORMAT:**

  ```Matlab
  [leftLaneBoundary_XY, rightLaneBoundary_XY] = fcn_plotRoad_calcLaneBoundaries(XYdata, (projectionDistance), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_calcLaneBoundaries.jpg" alt="fcn_plotRoad_calcLaneBoundaries picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_calcLaneBoundaries</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_calcLaneBoundingBox**

generates polyshape bounding box of lane

 **FORMAT:**

  ```Matlab
  boundingBoxPolyshape = fcn_plotRoad_calcLaneBoundingBox(leftLaneBoundary_XY, rightLaneBoundary_XY, FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_calcLaneBoundingBox.jpg" alt="fcn_plotRoad_calcLaneBoundingBox picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_calcLaneBoundingBox</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotLLCircle**

geoplots a circle

 **FORMAT:**

  ```Matlab
  [h_geoplot, AllLatData, AllLonData, AllXData, AllYData, ringColors] = fcn_plotRoad_plotLLCircle(LLcenter, radius, (plotFormat), (colorMapStringOrMatrix), (maxColorsAngles), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotLLCircle.jpg" alt="fcn_plotRoad_plotLLCircle picture" width="500" height="400">
  <figcaption>Example of fcn_plotRoad_plotLLCircle</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_reduceColorMap**

produces a reduced colorMap matrix

This function creates a reduced-sized colorMap matrix from a given
colorMap matrix and a user-input number of colors to keep. The method of
reduction is to create an evenly divided list of numbers from 1:M, and
divide it into Ncolors of numbers, then round to the nearest integer.
This integer defines which color to use in the reduced colormap. The
first color of the input colorMap is always preserved.

NOTE: if the number of colors requested is larger than the original
colormap, the colormap is stretched but NOT resampled so that the number
of colors requested is always equal to the input Ncolors.

 **FORMAT:**

  ```Matlab
  reducedColorMap = fcn_plotRoad_reduceColorMap(colorMapMatrix, Ncolors, FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_reduceColorMap.jpg" alt="fcn_plotRoad_reduceColorMap picture" width="800" height="400">
  <figcaption>Example of fcn_plotRoad_reduceColorMap</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_zoomToRegion**

Zooms an existing geoaxes (current axes) to a predefined region (e.g., Pendulum) for a
given scenario (e.g., Test Track)

 **FORMAT:**

  ```Matlab
  fcn_plotRoad_zoomToRegion(zoomScenario, zoomRegion, (zoomLevel), FigNum=(figNum))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_zoomToRegion.png" alt="fcn_plotRoad_zoomToRegion picture" width="800" height="400">
  <figcaption>Example of fcn_plotRoad_zoomToRegion</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

### Drive-on-a-map functions

These draw a vehicle's drive, and objects measured in their own frame, on a map. They were made for VDClass's drive-on-a-map plot, in general form (no VDClass structures or units). `fcn_plotRoad_plotLL` and `fcn_plotRoad_plotLLI` also take `Axes=` (the map axes to plot into, so one figure can hold several maps), and `fcn_plotRoad_plotLLI` takes `IntensityRange=` and `IntensityLabel=` (a fixed color scale in the data's units, with a colorbar).

#### **fcn_plotRoad_plotDriveOnMap**

draws a drive on a map: the whole route colored by a value, a camera that follows the vehicle (drawn to scale, its front wheels steering), or both with a panel of the value against distance; as a still picture, an animated GIF, a PNG, or played live

 **FORMAT:**

  ```Matlab
  plotInfo = fcn_plotRoad_plotDriveOnMap(drive, referenceLLA, ...
      (View=...), (ColorRamp=...), (ValueRange=...), (ValueLabel=...), ...
      (Basemap=...), (RouteLatLon=...), (Places=...), ...
      (VehicleSize=...), (SteeringDrawGain=...), (WindowSize=...), ...
      (FrameStep=...), (FrameDelay=...), (TileWait=...), (ShowTime=...), ...
      (TitleString=...), (CreditText=...), (GifFile=...), (PngFile=...), ...
      (ShowPanel=...), (ReferenceCurves=...), (DistanceMarkStep=...), ...
      (Animate=...), (PlaySpeed=...), (TrailPixels=...), (FramePixels=...), ...
      (ShowPlayClock=...), (Parent=...), (Position=...), (AxesTag=...), ...
      (Compact=...), (FigNum=...))
  ```

  `Parent=` and `Position=` draw the drive inside part of another window (a figure as it is: nothing cleared, no `figure()` call), `Compact=` fits it to a small space, and the output `plotInfo.DrawAtTime(t)` moves the vehicle to time `t` without drawing the maps again. Menu demo 8 (`script_demo_plotRoad_driveOnMap`) uses them to replay a drive at the navigator's speed. Before a replay with the camera view (the second, different time given to `DrawAtTime`, or `Animate=true` on screen), the camera's map tiles are loaded along the whole drive, with a waitbar saying about how long, so the replay does not stop to load them.

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotDriveOnMap_all.png" alt="fcn_plotRoad_plotDriveOnMap picture" width="800" height="500">
  <figcaption>Example of fcn_plotRoad_plotDriveOnMap, View="all"</figcaption>
  <img src="./Images/fcn_plotRoad_plotDriveOnMap_follow.gif" alt="fcn_plotRoad_plotDriveOnMap follow view" width="400" height="430">
  <figcaption>The follow view as a GIF</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_calcObjectLL**

places an outline measured in an object's own frame (meters, x forward, y left) onto latitude and longitude, from one known point of the object and the direction it faces; exact anywhere, since it converts about the object's own point

 **FORMAT:**

  ```Matlab
  objectLL = fcn_plotRoad_calcObjectLL(objectXY, anchorLL, (heading), (FigNum=...))
  ```

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_plotObjectLL**

draws an object's outline on a map; when zoomed out until the object is only a few pixels across, it shows a marker instead (or hides, or stays), chosen again each time the map is redrawn

 **FORMAT:**

  ```Matlab
  h_object = fcn_plotRoad_plotObjectLL(objectLL, (plotFormat), ...
      (ZoomedOut=...), (ZoomedOutPixels=...), (Axes=...), (FigNum=...))
  ```

<pre align="center">
  <img src="./Images/fcn_plotRoad_plotObjectLL_zoom.png" alt="fcn_plotRoad_plotObjectLL picture" width="800" height="380">
  <figcaption>Example of fcn_plotRoad_plotObjectLL, zoomed in and zoomed out</figcaption>
</pre>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_colorRamp**

gives a named colormap (color ramp) for coloring data by value: "redYellowGreen" (or green to red with Flip=true) and "blue"

 **FORMAT:**

  ```Matlab
  colorRamp = fcn_plotRoad_colorRamp(rampName, (NColors=...), (Flip=...), (FigNum=...))
  ```

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_writeGifFrame**

adds the picture in a figure, as one frame, to an animated GIF file; the colors are fixed by frame 1, so they do not flicker; works with hidden figures

 **FORMAT:**

  ```Matlab
  gifColors = fcn_plotRoad_writeGifFrame(figHandle, gifFile, frameNumber, ...
      (ColorMap=...), (NColors=...), (DelayTime=...), (FirstDelayTime=...), ...
      (IsLastFrame=...), (LastDelayTime=...), (FirstWait=...), (TileWait=...), ...
      (FigNum=...))
  ```

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

### Demo functions

The demo menu and the demos in DemoScripts use these three functions. They come from the IVSG template v1.6 (the Templates repo), renamed for PlotRoad; each demo's explanation in the Documents folder shows them at work.

#### **fcn_plotRoad_demoPanels**

plays a demo as a list of panels in one figure

Each panel is one step of the demo's story (the goal, the setup, each step, the summary); a panel may have several steps of its own, such as the frames of an animation. A shaded strip along the bottom holds the controls: a status line, a progress bar (a click jumps to a step), back and forward one step, Play / Pause, back and forward one panel, slower and faster, and Close; the keyboard does the same. Each panel's drawing function draws its whole scene from scratch, so the reader can step back and forward, and any panel can be shown again. In a hidden run it plays every panel once and returns.

For a smooth animation at every speed, a panel may also give a frame function (`FrameFcn`): while playing, the navigator calls it again and again between one step and the next, with how far its clock has gone through the step, so the animation shows the moment the clock has reached, as fast as it draws (frames by the clock). Menu demo 8 uses it for its replay; its explanation file, `Documents/Documentation_PlotRoad_DemoExplanation_driveOnMap.md`, describes the method and its measurements.

 **FORMAT:**

  ```Matlab
  demoFigure = fcn_plotRoad_demoPanels(panels, ...
      (Goal=goal), (FigureTag=figureTag), (StartPanel=startPanel), ...
      (AutoPlay=autoPlay), (PlaySpeed=playSpeed), (WaitAtEnd=waitAtEnd), ...
      (FigNum=figNum))
  ```

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_demoMenu**

shows the repo's demos as a menu in one figure

One row per demo, with its title and about how long it takes; clicking a demo (or typing its number) runs it in the base workspace, marks it shown, and prints the one command that runs it outside the menu. Enter runs the next demo not yet shown; "Play all" runs every demo not yet shown; "Start over" clears the marks; Close (or q, or Escape) closes the menu, and while a demo runs it stops that demo and Play all. Answers can be given in advance for a test.

 **FORMAT:**

  ```Matlab
  menuResult = fcn_plotRoad_demoMenu(demoList, ...
      (MenuTitle=menuTitle), (FigureTag=figureTag), ...
      (MemoryFile=memoryFile), (Responses=responses), ...
      (WaitForChoice=waitForChoice), (FigNum=figNum))
  ```

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

#### **fcn_plotRoad_demoIcon**

draws one of the demo controls' icons as a small picture

Play, pause, the step and panel arrows, minus, plus, close, start over, a check mark and the run arrow, drawn by code (not from a font), so they look the same on every computer; the result is an image for a button's CData.

 **FORMAT:**

  ```Matlab
  iconImage = fcn_plotRoad_demoIcon(iconName, ...
      (SizePixels=sizePixels), (Color=color), ...
      (BackgroundColor=backgroundColor), (FigNum=figNum))
  ```

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

### Repo checks

#### **fcn_plotRoad_checkReadme**

checks README.md against the code

Every function in the Functions folder must have a section here, its FORMAT call (as written in its header) must appear here, and every image this README shows must exist in the Images folder. It returns the problems found, one line each, and changes nothing. Its test script checks this repo's own README, so the check runs with the tests and with the release check.

 **FORMAT:**

  ```Matlab
  [problems, checkCounts] = fcn_plotRoad_checkReadme(repoFolder, ...
      (FunctionPrefix=functionPrefix), (FigNum=figNum))
  ```

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***
<!-- USAGE EXAMPLES -->
### Usage

The quickest way to see what the library does is the demo menu: run script_demo_plotRoad, then click a demo in the menu figure (or type its number). Each demo shows a few functions working together on Test Track data as a short series of panels in one figure: it plays by itself, and the buttons along the bottom (or the arrow keys and space bar) pause it, step back and forward, jump between panels and change the speed. The menu prints the command that runs each demo outside the menu. Each demo is explained panel by panel in the Documents folder (Documentation_PlotRoad_DemoExplanation_&lt;topic&gt;.md); to open a demo at a given panel, set demoStartPanel first, for example `demoStartPanel = 3; script_demo_plotRoad_traces`.

Each of the functions has an associated test script, using the convention

```sh
script_test_fcn_plotRoad_<name>
```

where fcn_plotRoad_&lt;name&gt; is the function's name as listed above; for example, script_test_fcn_plotRoad_plotXY tests fcn_plotRoad_plotXY.

As well, each of the functions includes a well-documented header that explains inputs and outputs. These are supported by MATLAB's help style so that one can type:

```sh
help fcn_plotRoad_<name>
```

for any function to view function details.

NOTE: future versions may add GeoJSON, TopoJSON, or ASCII STL export, which GitHub can display directly in a README.

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

## Release notes

Releases are listed newest first. Each release is installed from GitHub.

### PlotRoad_v2026_12_24

A small release: `fcn_plotRoad_plotTraces` plots only when given a figure number, and the demos use the IVSG template's newer demo window.

**What's new**

* **Newer demo window.** `fcn_plotRoad_demoPanels` follows the IVSG template's version of 2026-12-23. Each step starts with a clean plot, a step may give the plot its own title, a long legend gets smaller text, and a panel may ask for zoom controls (`AnimationControls = true`). The eight menu demos look as before.
* **DebugTools is listed in dependencies.json**, since PlotRoad's functions call two of its functions. The same libraries are installed as before.

**Fixed**

* **`fcn_plotRoad_plotTraces` no longer opens a figure nobody asked for.** With no figure number it plots nothing and only returns its outputs, as PlotRoad's other data-plotting functions do. Before, it plotted the trace on a map in figure 678532.
* **Closing a demo's window while it is drawing** no longer stops with an error.

**What may break**

* **Calls to `fcn_plotRoad_plotTraces` with no figure number no longer show a plot.** To get the map plot back, give a figure number as the sixth input: `fcn_plotRoad_plotTraces(trace, "LLA", [], [], [], 1)`. The outputs are the same as before.
* **Panel demos of your own** that use `fcn_plotRoad_demoPanels`: a step that relied on limits, labels, colors or an erased title from an earlier step must now set them itself.

**How to update**

* Run `script_demo_plotRoad` in a repo that installs PlotRoad: its installer picks up the newest release.

### PlotRoad_v2026_12_20

A drive on a map, replayed smoothly inside any window: a new demo, new options for `fcn_plotRoad_plotDriveOnMap`, and replay frames about twice as fast.

**What's new**

* **Menu demo 8, "A drive on a map"** (`script_demo_plotRoad_driveOnMap`, option 8 of `script_demo_plotRoad`). A simulated campus drive from the Reber Building to the Berkey Creamery, shown in each view of `fcn_plotRoad_plotDriveOnMap` and replayed at the speed chosen with the navigator's speed buttons. Its step-by-step guide is `Documents/Documentation_PlotRoad_DemoExplanation_driveOnMap.md`.
* **`fcn_plotRoad_plotDriveOnMap` draws inside other windows.** `Parent=` draws into an existing figure without clearing it; `Position=` lays the views out inside part of that figure; `AxesTag=` tags the maps, panel and text boxes it makes; `Compact=` uses smaller text and a taller panel, chosen automatically when the space is small.
* **`plotInfo.DrawAtTime(t)`**, a new output of `fcn_plotRoad_plotDriveOnMap`, moves the drive to time `t` without drawing the maps again (about 40 ms a frame), so your own code can animate it.
* **Smooth animations in panel demos.** `fcn_plotRoad_demoPanels` takes an optional `FrameFcn` per panel. While playing, it draws frames between one step and the next by the clock, so an animation is smooth at every speed.
* **New data file** `Data/DriveOnMap_ReberToCreamery.mat`: the simulated drive used by demo 8, from the VDClass repo. Map data © OpenStreetMap contributors (ODbL).

**Faster**

* **Replays draw about twice as many frames.** The panel's legend is no longer redrawn every frame, and the camera's map limits are read only once. Measured: 79 ms a frame before, 42 ms after.
* **No more map jumps.** Before a replay, the camera's map tiles are loaded along the whole drive, with a waitbar saying about how long.

**Fixed**

* **Place names stay on the route map.** A name near the right edge is written to the left of its point, and a distance mark next to a place no longer covers its name.

**What may break**

* **Replays now wait a few seconds before they start**, while the camera's map tiles load: `Animate` on screen, and the first move with `DrawAtTime` to a new time. The wait shows a waitbar. Code that times a replay's start will see the extra seconds.

**How to update**

* Run `script_demo_plotRoad` in a repo that installs PlotRoad: its installer picks up the newest release. Calls to `fcn_plotRoad_plotDriveOnMap` without the new options draw as before.

### PlotRoad_v2026_12_19

Drive a vehicle on a map: the whole route colored by a value, a camera that follows the vehicle drawn to scale with its wheels steering, and live play in real time. Also two demo-window fixes. Tested with MATLAB R2025b: the release check passed (29 of 29 test scripts), the new functions were reviewed on screen, and the demo fixes were checked on screen.

**What's new**

* **`fcn_plotRoad_plotDriveOnMap`: a drive on a map.** Give it a drive (time, east and north positions in meters, yaw, and optionally a value such as speed, the steering angle and the distance along the route) and a reference latitude and longitude. Three views: `View="route"`, the whole route colored by the value; `View="follow"`, a camera that follows the vehicle over a satellite map, the vehicle drawn to scale from its sizes, front wheels turning; `View="all"`, both maps with a panel of the value against distance underneath. The vehicle follows its yaw, so a drifting or spinning car shows as one.
* **Live play.** `Animate=true` plays the drive in real time by default; `PlaySpeed=4` plays it four times faster. Closing the window stops it. `ShowPlayClock=true` shows the drive's time, the time since play began, and their ratio, to check the pace.
* **Smooth at any speed.** The drive is filled in between its samples so the trail's dots stay at most `TrailPixels` (default 4) apart on screen, and read as a line even when the vehicle is fast.
* **Distance marks** every `DistanceMarkStep` meters along the route, light on dark maps and dark on light ones, matched by the panel's ticks. **Reference curves** (a speed plan, a limit) can be drawn on the panel.
* **Files.** `GifFile=` and `PngFile=` write a GIF of the follow camera or a still picture. With files asked for and no figure number, it draws in a hidden figure of its own and closes it.
* **Objects on a map: `fcn_plotRoad_calcObjectLL` and `fcn_plotRoad_plotObjectLL`.** An outline measured in meters in the object's own frame (a building, a vehicle) is placed on the map from one known point on it and its heading, accurate anywhere on Earth. Zoomed out until it is only a few pixels across, it turns into a marker (or hides, or stays: `ZoomedOut=`).
* **`fcn_plotRoad_colorRamp`:** named color ramps, `"redYellowGreen"` and `"blue"`, with `Flip=true` for green-yellow-red.
* **`fcn_plotRoad_writeGifFrame`:** adds one picture of a figure to a GIF per call, its colors fixed by the first frame so they do not flicker; works with hidden figures.
* **`plotLL` and `plotLLI` draw into given map axes** with `Axes=`, so several maps can share one figure. `plotLLI` also takes `IntensityRange=` (the values for the first and last color) and `IntensityLabel=` (adds a colorbar with that label).

**Fixed**

* **Demo 7 no longer leaves the next demo window unpainted.** After demo 7, the next demo's window could stay blank for about 15 s while MATLAB went on running. Demo 7's replay now makes its map plots once and only moves them, and the demo window draws only in its play loop, never inside a button's click.
* **The Play button no longer turns blank white** after a click. Play and Pause are two buttons swapped by showing one and hiding the other; changing one button's picture left it blank on screen.
* Both were found and checked on screen with real mouse clicks; they showed only after demo 7 had run.

**How to update**

* Pull the release, then run `script_demo_plotRoad` once, as before. No existing call has to change.

**What may break, and known problems**

* Nothing existing changes behavior: `Axes=`, `IntensityRange=` and `IntensityLabel=` are new options, off by default.
* The vehicle is drawn as a box with four wheels, built from its sizes; a detailed vehicle outline is to come.
* The demo window's Play / Pause is now two buttons, one shown at a time (Tags `demoPanels_play`, the one shown, and `demoPanels_playHidden`). Code that looked for exactly eight buttons in a demo window finds nine.

### PlotRoad_v2026_12_17b

Every PlotRoad function now follows the IVSG function template v1.2: faster input checks with clear error IDs, a `FigNum=` option, and plots that always land in the figure asked for. Existing calls keep working. Tested with MATLAB R2025b: all 24 test scripts pass (564 sections), and all seven menu demos play through.

**What's new**

* **`FigNum=` option.** Every function except plotTraces takes its figure number as `FigNum=`, for example `fcn_plotRoad_plotXY(XYdata, 'b-', FigNum=1)`. The older form, with the figure number as the last input, still works and gives the same result. Giving both at once is an error.
* **Faster input checks, without DebugTools.** Inputs are checked with MATLAB's own functions instead of `fcn_DebugTools_checkInputsToFunctions`. Each error has its own ID, `plotRoad:<function>:bad<Input>` (for example `plotRoad:plotXY:badXYdata`), and each function's header lists its errors.
* **Plots stay in their own figure.** Every plotting call names its figure or axes, so a plot can no longer land in another figure that happened to be current.
* **The README is checked against the code by a test:** the new function `fcn_plotRoad_checkReadme` and its test script check this README (a section and a matching FORMAT line for every function, every image present). It runs with the other tests and with the release check.
* **plotHeadTailXY and plotHeadTailLL take the figure number last**, as every other function does: `(XYdata, (plotFormat), FigNum=(figNum))`. The old order, figure number second, still works.

**Fixed**

* `animateHandlesDataSlide` draws its trailing points in the axes that hold the animated lines; before, they could go into another figure.
* Function headers now give the column counts their checks have always required (for example `plotXYZ` takes [Nx3], `plotLLI` [Nx3], `plotLLCircle` a [1x3] center).
* `zoomToRegion`'s error for an unknown scenario now names the scenario, not the region.
* `plotLL` called with data and no figure number, `fcn_plotRoad_plotLL(LLdata)`, plots nothing and opens no figure, as the other functions do; before, it stopped with an error.

**How to update**

* Pull the release, then run `script_demo_plotRoad` once, as before. No call has to change.

**What may break, and known problems**

* Three error IDs changed. Code that checks them by ID must use the new ones:
  * `fcn_plotRoad_plotLL:badLLdata` is now `plotRoad:plotLL:badLLdata`
  * `fcn_plotRoad_plotTraces:unknownCoordinateType` is now `plotRoad:plotTraces:badInputCoordinatesType`
  * `fcn_plotRoad_animateHandlesOnOff:badXYdata` is now `plotRoad:animateHandlesOnOff:badXYdata`
* Calling a function with too few inputs now gives MATLAB's `MATLAB:minrhs` error instead of `MATLAB:narginchk:notEnoughInputs`.
* Some errors that came from MATLAB deep inside a function (a failed `assert`, a plotting error) now come at the start, with an ID: bad data to `plotTraceXY`, `plotTraceLL`, `animateHandlesOnOff` and `animateHandlesDataSlide`.
* Known, not yet fixed: demo 7 can keep MATLAB busy at its end; the demo window's Play button can turn blank white after a click.

### PlotRoad_v2026_12_17

Seven step-through demos in a menu window, many plotting fixes, and the move to the IVSG template v1.6. Tested with MATLAB R2025b: the release check passed (23 of 23 test scripts).

**What's new**

* **A demo menu with seven demos.** script_demo_plotRoad ends with a menu window of seven demos: points, 3D points, maps, traces, lanes, animation, and a Test Track drive. Each plays as panels in one window, with buttons to play, pause, step back and forward, change panel and change speed; the menu's Close stops a running demo, and each demo opens beside the menu. Each demo is explained panel by panel in Documents/Documentation_PlotRoad_DemoExplanation_&lt;topic&gt;.md. To open a demo at a panel, set demoStartPanel first, for example `demoStartPanel = 3; script_demo_plotRoad_traces`.
* **New functions for the demos:** fcn_plotRoad_demoMenu, fcn_plotRoad_demoPanels and fcn_plotRoad_demoIcon (from the IVSG template v1.6), with their test scripts.
* **IVSG template v1.6 (bootstrap v1.6).** The libraries PlotRoad needs are listed in dependencies.json at the repo root (see <a href="#dependencies">Dependencies</a>); the install code is the verbatim "IVSG BOOTSTRAP" block, with an offline fallback, the MATLAB release check (R2025b), and a list of dependencies before installing; the demo script's header names the template release it follows; Images/README_IMAGES.md says what the Images folder holds.
* This README documents plotHeadTailXY and plotHeadTailLL, and its FORMAT lines match the function headers.

**Fixed**

* Fast mode (figNum = -1) skips plotting in every function; before, some functions still plotted, opened a figure, or stopped with an error (plotTraceXY, plotTraceLL, plotHeadTailXY, plotHeadTailLL, plotLL, plotTraces).
* Functions no longer open a figure when nothing is plotted, and no longer draw into whichever figure happens to be current.
* animateHandlesOnOff accepts line-segment data ([MxN] matrices, as its header describes); plotTraces gives a clear error for an unknown coordinate type, and accepts lower case ("enu").

**How to update**

* Pull the release, then run script_demo_plotRoad once: it installs DebugTools and GPSClass (the only dependency) into ./Utilities.
* Tests that drove the old Command Window demo menu with MATLABFLAG_DEBUGTOOLS_MENU_RESPONSES now use MATLABFLAG_PLOTROAD_DEMO_MENU_RESPONSES.

**What may break, and known problems**

* PathClass and BreakDataIntoLaps are no longer installed (no PlotRoad function, test or demo used them). Code that relied on PlotRoad to install them must list them itself.
* The deprecated functions (Functions/DEPRECATED) and the old example sections of script_demo_plotRoad are removed; every function is shown in a demo and in its own test script.
* Known, not yet fixed: demo 7 (Test Track drive) can keep MATLAB busy for a while at its end; the demo window's Play button can turn blank white after a click (it works again after a redraw).
* Planned, not in this release: rename the short name plotRoad to PlotRoad, and Name=Value optional inputs for all functions.

The revision history of script_demo_plotRoad for this release, moved here from the script (template v1.6: the script keeps one line per release):

```
% 2026_11_18 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_Laps
%   % * Did a code review in prep for new release
%   % * Removed dependencies that are not being used including:
%   %   % - FeatureExtraction_Association_LineFitting
%   %   % - PathPlanning_GeomTools_FindCircleRadius
%
% 2026_11_29 by Sean Brennan, sbrennan@psu.edu
% - In script_demo_plotRoad
%   % * Moved to IVSG template v1.1: settings this repo changes are in
%   %   % the "EDIT HERE" sections near the top; the install code is the
%   %   % verbatim "IVSG BOOTSTRAP" block at the end of this file, which
%   %   % adds an offline fallback, the MATLAB release check (2025b), and
%   %   % a list of dependencies before installing
%   % * Dependencies: removed PathClass and BreakDataIntoLaps, which no
%   %   % PlotRoad function, test, or demo calls (GPSClass stays). This
%   %   % also ends the circular install between Laps and PlotRoad
%   % * Removed clc, and the switched-off find-and-replace block (use
%   %   % fcn_DebugTools_replaceStringInDirectory directly)
% - Removed Functions/DEPRECATED (5 functions and their tests; they stay
%   % in git history)
% - Documents: kept only the newest release checklist
% - README: corrected installation steps and dependencies; removed the
%   % STL example and the deprecated breakArrayByNans entry; added
%   % release notes
% - .gitignore: added Office lock files
% - Bootstrap v1.2 (from the template): ProjectFolders is the only list
%   % of folders put on the path; no change for this repo
%
% 2026_12_10 by S. Brennan, drafted with Claude
% - In script_demo_plotRoad, script_test_fcn_plotRoad_animatePlot and
%   % script_test_fcn_plotRoad_animateHandlesOnOff
%   % * Animated GIFs are saved into Images/, not into the current folder
%   %   % (one had landed in the repo root, so the README image was missing)
%   % * The demo's animateHandlesDataSlide GIF is off by default, like the
%   %   % others; when on, every demo run rewrote the committed GIF
% - fcn_plotRoad_animateHandlesDataSlide.gif moved from the root to Images/
%
% 2026_12_10 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_plotRoad
%   % * A demo menu at the end (W017), copied from the Templates repo
%   %   % (template v1.4, "The demo menu"); its demos are scripts in the new
%   %   % folder DemoScripts, which is added to ProjectFolders
%   % * First menu demo: script_demo_plotRoad_pointsXY (plotXY, plotXYI,
%   %   % reduceColorMap on the Test Track centerline). The example
%   %   % sections above move into menu demos as those are built
%   % * Six more menu demos (W017): points3D, maps, traces, lanes,
%   %   % animation, and testTrackDrive (a workflow demo). Each has its own
%   %   % step-by-step page, Documents/Documentation_PlotRoad_Demo<name>.md
%   % * The 25 example sections are removed (Q014 A): every function they
%   %   % showed is in a menu demo, and its test script shows every way to
%   %   % call it. The deprecated breakArrayByNans section went with them
%   % * Menu demo 3 tours the 8 named regions and shows them side by
%   %   % side (Q024 A); its menu line and time updated
%
% 2026_12_17 by Sean Brennan, sbrennan@psu.edu (drafted with Claude)
% - In script_demo_plotRoad
%   % * The demo menu is a figure, fcn_plotRoad_demoMenu, copied from the
%   %   % Templates repo (template v1.6), in place of DebugTools' Command
%   %   % Window menu; answers for a test come from
%   %   % MATLABFLAG_PLOTROAD_DEMO_MENU_RESPONSES (W023, D018)
%   % * Every menu demo plays as panels (fcn_plotRoad_demoPanels), with
%   %   % play, pause, step and panel buttons; menu times updated
%   % * Template v1.6 (W012, D021): the IVSG BOOTSTRAP v1.6 block
%   %   % (copied verbatim from the Templates repo, fingerprint checked);
%   %   % the dependency, GPSClass, is listed in dependencies.json at the
%   %   % repo root, no longer in "Settings for this repo"; header release
%   %   % line v1.6 and main demo v1.7; both debug flags spelled out in
%   %   % the RepoShortName comment; an empty "Settings for installed
%   %   % libraries" section; the switched-off data clean-up block
%   %   % removed; the release check installs DebugTools if missing; the
%   %   % released entries of this history moved to README.md, "Release
%   %   % notes", one line each left above
```

### Releases up to PlotRoad_v2026_02_23

The revision history of script_demo_plotRoad for these releases, moved here from the script on 2026_12_17 (template v1.6: the script keeps one line per release). The releases are the tags PlotRoad_v2024_08_14 to PlotRoad_v2026_02_23; "(new release)" marks where one was made.

```
% 2023_06_01 by Sean Brennan, sbrennan@psu.edu and a co-author
% - First write of code using LoadWZ code as starter
%
% 2023_08_10 by Sean Brennan, sbrennan@psu.edu
% - Changed name to PlotRoad to allow more flexibility for non-track plots
%
% 2023_09_04 by Sean Brennan, sbrennan@psu.edu
% - Added animatePlot function
%
% 2024_09_26 by Sean Brennan, sbrennan@psu.edu
% - Updated function fcn_INTERNAL_clearUtilitiesFromPathAndFolders
%
% 2025_07_15 by Sean Brennan, sbrennan@psu.edu
% - Deprecated fcn_plotRoad_extractFormatFromString to move this function
%    % to fcn_DebugTools_extractPlotFormatFromString
% - Updated dependencies to DebugTools_v2025_07_15
% - Updated dependencies to PathClass_v2025_07_06
% - Updated dependencies to BreakDataIntoLaps_v2025_07_05
% - Removed call to geometry library
% - Cleaned some broken test scripts that were failing due to undeclared
%    % variables
%
% 2025_10_31 - Aneesh Batchu
% - Wrote the function "fcn_plotRoad_zoomToRegion" and the script
% - Checked the verification list
%
% 2025_11_02 - Aneesh Batchu
% - Checked the verification list to release the repo
% - Updated all the scripts, functions and demo script to the latest format
% - Ran the fucntion that runs all the scripts to check for errors.
%
% 2025_11_03 by Sean Brennan, sbrennan@psu.edu
% - added LargeData to .gitIgnore
% - deleted global variable commented out sections for FINDEDGE repo
% - Move fcn_plotRoad_breakArrayByNans out of this library, into Debug
%    % * Deprecated fcn_plotRoad_breakArrayByNans
% - updated DebugTools_v2025_11_04c
% - updated PathClass_v2025_08_03
% - updated script_test_all_functions with latest version
%    % * from DebugTools
% - updated fcn_plotRoad_zoomToRegion with minor edits
% - removed incorrect _PLOTCV2X_ global variable in:
%    % * fcn_plotRoad_calcLaneBoundaries
%    % * fcn_plotRoad_calcLaneBoundingBox
% - removed incorrect _PlotTestTrack_ global variable in:
%    % * fcn_plotRoad_calcRectangleXYZ
%
% 2025_11_05 - Aneesh Batchu
% - Functions can handle NaN values in the inputs
% - Ran the script_test_all_fucntions.m
%
% 2025_11_06 - Aneesh Batchu
% - Modified debug options in functions to handle NaNs in the inputs
% - Added test cases with NaNs in the input data
% - Re-checked the verification list
%
% 2025_11_06 - Aneesh Batchu
% - Re-checked the verification list for new release
% - Added updated script_test_all_functions
% (new release)
%
% 2025_11_13 by Sean Brennan, sbrennan@psu.edu
% - set up auto-loading of dependencies using new DebugTools features
% - updated script_test_all_functions
% - updated header flags for clearing path, to do fast checking without
%   % skipping
% - updated checklist
% - fixed minor bug in circle plotting in LLA
% - encountered a weird bug where gps library has everything transposed
%   % * hard-coded fixes but seems something is wrong with the GPS
%   %   % conversions
% (new release)
%
% 2026_02_02 by Sean Brennan, sbrennan@psu.edu
% - Updated revision history to standard form (release ready) in all files
% - Deleted script_test_all_functions and replace with function call in
%   % this main script
%
% 2026_02_03 by Sean Brennan, sbrennan@psu.edu
% - In fcn_plotRoad_plotLLCircle
%   % * Fixed bug where rows/cols of LLA data are swapped
%
% 2026_02_22 by Sean Brennan, sbrennan@psu.edu
% - In fcn_plotRoad_plotLLCircle
%   % * Fixed bug where rows/cols of LLA data are swapped
%
% 2026_02_22 by Sean Brennan, sbrennan@psu.edu, sbrennan@psu.edu
% - In script_test_fcn_plotRoad_plotTraces
%   % * Added output argument testing
%   % * Fixed incorrect input call sizes (STH)
%   % * Fixed assertions to agree even with NaN values
%
% (new release)
%
% 2026_02_23 by Sean Brennan, sbrennan@psu.edu
% - In fcn_plotRoad_plotTraces
%   % * Fixed bug where NaN separated values are not passed out correctly
% - In script_test_fcn_plotRoad_plotTraces
%   % * Added test cases for NaN separated values
%
% (new release)
```

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

***

<!-- LICENSE -->
## License

Distributed under the MIT License. See `LICENSE.txt` for more information.

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>

<!-- CONTACT -->
## Contact

Sean Brennan - <sbrennan@psu.edu>

Project Link: <https://github.com/ivsg-psu/fielddatacollection_visualizingfielddata_plotroad>

<p align="right">(<a href="#fielddatacollection_visualizingfielddata_plotroad">Back to top</a>)</p>
