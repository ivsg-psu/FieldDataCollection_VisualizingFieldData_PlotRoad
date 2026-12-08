# Work queue: PlotRoad   (updated 2026-12-08)
Next IDs: Q006 · S001 · W007 · D008 · T001 · B001 · L003 · R001
<!-- Kit v0.9. Read at session start by the startup hook (first ~120 lines), so keep the important parts near the top and the file under ~150 lines. Claude updates the ID ledger in the same edit that assigns an ID. -->

## Now
*What Claude is actively doing; at most two items, each with what "done" looks like.*
- 

## Priorities
*W- and T-items, highest first, grouped High / Medium / Low / Someday. Redrawn after each finished item; finished items are ticked and struck through: `- [x] ~~W031 Title~~`. Format: `- [ ] W### Title — done when: … — links: Q/D/B IDs`*
### High
- [x] ~~W001 Commit the kit setup files on a claude/ branch — done 2026-12-08: 18da2f7, merged by Sean (origin/main 0a2786f) — links: Q001, D002~~
- [ ] W002 Fill in CLAUDE.md placeholders (Purpose, Commands, Layout, Related repos) from README.md — done when: committed and pushed on claude/2026-12-08-plotroad-claudemd-fillins and Sean has merged — links: Q001, D002, D006
- [ ] W003 Waiting on _Kit: REQ_PlotRoad_W003 (item 1, a third git mode, withdrawn by W004; still open: merge-request wording, missing zzGit.m) — done when: Done receipt checked — links: L001, D006
- [ ] W004 Waiting on _Kit: REQ_PlotRoad_W004 (withdraws item 1 of REQ_PlotRoad_W003) — done when: receipt checked — links: D006
- [x] ~~W006 Review all PlotRoad code, tests and README for template compliance, argument bugs, missing tests, README errors — done 2026-12-08: Documents/Documentation_PlotRoad_review_2026-12-08.md — links: Q005~~
- [ ] W005 Waiting on _Kit: REQ_PlotRoad_W005 (branch-mode settings do not deny force-push; a kit-wide rule for GitHub Desktop's git.exe) — done when: Done receipt checked — links: D007
### Medium
- [ ] 
### Low
- [ ] 
### Someday
- [ ] 

## Waiting on the user
*Only what is still undecided or untested; answered items come off as soon as they are read. A BUG answer closes the test and the fix moves to Next or Bugs.*
### Questions
*Self-contained: files, items, options (recommended first), what each leads to.*
- Q005 (2026-12-08) Which review work (Documents/Documentation_PlotRoad_review_2026-12-08.md, section 7) first, on a new claude/ branch? (A) bug fixes A1–A13 with a failing test first each, plus MUST 11 fixes M1–M3; (B) README fixes R1–R10 (no code change); (C) template migration to v1.4 first.

### Tests to run
*T-step ranges and the design file they are in.*
- 

## Blocked
- 

## Bugs (open)
*Full B-items are kept here until closed (skill debugging).*
- 

## Parked / Someday
- 

## Rules learned (to place into the kit)
*`L### (<who>, YYYY-MM-DD HH:MM) "<their words>" → proposed layer: global / skill / project`*
- L001 (Sean, 2026-12-08 15:21) "Please use GitHub desktop as staging area. It's easiest to see changes for me." Context: Claude had committed and pushed W001 from the command line, so the files never showed in GitHub Desktop's Changes tab and Sean could not find them. → proposed layer: skill (git-workflow: in branch mode, leave changes uncommitted for the owner to see and commit in GitHub Desktop), D003, Q002. Superseded 15:28 by D006 (Sean: "No, please use branch mode. Claude commits and pushes only to branches."); what remains for the kit is the wording: a merge request says where Claude's committed files are seen (W003 item 2).
- L002 (Sean, 2026-12-08 15:29) "The comment about GitHub desktop is that it's the app that I'm using, not to set a mode. The prior commit by PlotRoad went through a git command, bypassing GitHub desktop. Please do not bypass GitHub." Commits 18da2f7 and 6b0cb7f were both made with the git on Claude's shell path. How to follow it: Q004 A → D007 (GitHub Desktop's own git.exe for every git command). → proposed layer: skill (git-workflow)

## Done (last two weeks)
- 2026-12-08 Project set up from Claude_BrennanStarterKit (core, matlab).
