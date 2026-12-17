# README_IMAGES.md

IVSG template: README_IMAGES v1.2 (2026-12-16)

This folder keeps, for the long term, the images the repo's documentation uses: the README and the Markdown documents in `Documents/`. Nothing else goes here.

## What goes here, and what does not

- **Here:** an image the README or a document in `Documents/` links to, kept as long as that document uses it.
- **Not here:** scratch pictures, pictures made for a review or a chat, test output, photos and other large files. A picture made for a review stays in the session's scratch folder (outside the repo) and is shown from there; it moves here, under its use's name, only when a document keeps it.

## Names: after the image's use, never a work item

Name each image after where it is used, so its name points to its document (Sean Brennan, 2026-12-14, VDClass L024: "Ideally, the image name should directly point to its usage"):

- **For a document:** `<DocTopic>_<what>.<ext>`, where `<DocTopic>` is the document's name without `Documentation_PlotRoad_`. Example: `Documents/Documentation_PlotRoad_DemoExplanation_pointsXY.md` uses `DemoExplanation_pointsXY_lastPanel.png`.
- **For the README:** named after the function it shows, for example `fcn_plotRoad_plotXY.jpg` (an animation as a GIF, for example `fcn_plotRoad_animatePlot_plotLL_global.gif`).
- **Never** a work-item number (W031, T002) in the name, above all not at its start: those numbers are reset or run past 600, and the name then no longer says what the image is for.

## Linking and size

Link an image by a relative path from the document, for example:

    ![The Test Track centerline in 5 color bands](../Images/DemoExplanation_pointsXY_lastPanel.png)

The README links images as `./Images/<name>`. GitHub and the Claude app's file pane show these images; VS Code's preview shows them only when the repo folder is open. Keep each image small (a PNG of a figure, or a short GIF) and commit it with the document. Every file must stay under the repo's 20 MB limit; anything larger goes to `LargeData/`, which is never committed.

## Renaming old images

An image named otherwise (after a work item, or a test's output name) is renamed after its use with `git mv`, and every link to it is updated in the same commit. The Templates repo's README.md, "Updating an existing repo", has the step.

<!-- Copied from the Templates repo (README_IMAGES v1.2, release Templates_2026_12_16) on 2026-12-17 for PlotRoad's move to template v1.6 (W012); the examples name PlotRoad's own images. -->
