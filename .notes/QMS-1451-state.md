# QMS-1451 — state (2026-12-11)

Committed on branch `QMS-1451` with `QMS-1451-test/`. Delete both on the branch before the PR.

Ticket posted: ascent and descent show 2147482745m after a point without elevation. Branch `QMS-1451` holds only these notes; the fix is not started.

## Next

1. Branch `QMS-1451` from `dev`.
2. Fix in `CGisItemTrk::deriveSecondaryData()` (`CGisItemTrk.cpp:1022-1039`): it checks `lastEle` for `NOINT`, not
   `trkpt.ele`. Cause from reading the code, no fix tried. Points without elevation: skip, continue from the last valid
   elevation. Look also at a track that starts without elevation.
3. Check the table of track points, the "Invalid points" dialog, the range tool's table (`CListTrkPts`) and the activity
   summary (`CActivityTrk`).
4. Changelog line for QMS-1451.
5. `track-details-plan.md` on `track-details-redesign`, section "Point table (T1)": "No ticket yet" is now QMS-1451.

## Left over

- Merged branches to delete, denied to Claude by the auto mode classifier: `git branch -D QMS-1444`,
  `git push origin --delete QMS-1444 QMS-1447`.
- After that: ticket 6 of `track-details-plan.md`, track point info list.

## Test helpers

Copy `QMS-1451-test/` to a scratch folder and `export T=<that folder>`. `up.sh <gpx>` starts Xephyr :7 on the internal
screen (user, 2026-12-11: not on the right monitor) and the app with its own HOME, `down.sh` stops both by PID, `x.sh
<png> <cmd>...` clicks and takes a screenshot, `open1.sh <png>` opens the first track's details, `lib.sh` has `flt`,
`sc`, `mon`. `mkmap.py` makes a small map in `maps/`. `F_filter.gpx`: points 50-52 and 200 have no elevation.
The user allowed Claude to build and test in this session; `CLAUDE.md` still says never build: ask again.
