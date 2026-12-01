# Re-run Commands From The Shell History

In an earlier session, someone copied the flight log into `~/shell-148-010-02-01` and then removed the copy by mistake. The commands of that session are still in the shell history of `student`.

1. Find the `cp` command in the shell history that copied the flight log, and save that command line alone, without its history number, to `rerun-command.txt`.
2. Run that command again, so that `flight-log.txt` is back in the workspace.
3. Copy `summary-2026-11-30.txt` from the Canberra station folder in `/srv/telemetry` to `telemetry-summary.txt` in the workspace.

All files go in `~/shell-148-010-02-01`. You are done when `astrona submit --watch` shows every check passing. Do not change the files in `/srv/telemetry`.
