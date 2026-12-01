# Re-run Commands From The Shell History — Solution

You solve this lab with the shell history and Tab completion of `bash`. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

The terminal starts in the small shell `sh`, which has no history and no Tab completion. Start `bash` and check it:

```sh
bash
echo $0
```

```text
bash
```

Move into the workspace and list it:

```sh
cd ~/shell-148-010-02-01
ls
```

The folder is empty: the copy of the flight log is gone.

## Step 2: find the command in the history (check `history-command`)

List the history and keep only the lines with `flight-log`:

```sh
history | grep flight-log
```

```text
    2  less /srv/telemetry/flight-log-2026-11-30.txt
    3  cp /srv/telemetry/flight-log-2026-11-30.txt ~/shell-148-010-02-01/flight-log.txt
    4  rm ~/shell-148-010-02-01/flight-log.txt
    9  history | grep flight-log
```

Command 3 made the copy, and command 4 removed it. Your numbers may be a little different if you ran other commands first. `bash` loaded the history from the file `~/.bash_history`, where each command is one line without a number. Save the `cp` line from that file:

```sh
grep '^cp ' ~/.bash_history > rerun-command.txt
cat rerun-command.txt
```

```text
cp /srv/telemetry/flight-log-2026-11-30.txt ~/shell-148-010-02-01/flight-log.txt
```

`'^cp '` matches lines that start with `cp` and a space. The `>` sign writes the output into the file instead of the screen.

## Step 3: run the command again (check `rerun`)

Run history entry 3 again with `!3` (use your own number). `bash` prints the full command first, then runs it:

```sh
!3
```

```text
cp /srv/telemetry/flight-log-2026-11-30.txt ~/shell-148-010-02-01/flight-log.txt
```

```sh
ls
```

```text
flight-log.txt  rerun-command.txt
```

## Step 4: copy the summary with Tab completion (check `completion-copy`)

Type the start of the command and press Tab after `deep`:

```text
cp /srv/telemetry/deep
```

`bash` completes the line to `cp /srv/telemetry/deep-space-network-station-`, because two folders start that way. Type `c` and press Tab to get `canberra/`, then type `s` and press Tab to get `summary-2026-11-30.txt`. Add the target name and press Enter:

```sh
cp /srv/telemetry/deep-space-network-station-canberra/summary-2026-11-30.txt telemetry-summary.txt
cat telemetry-summary.txt
```

```text
station: Canberra
contacts: 14
lost signals: 0
```

## Step 5: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To clean up on your own machine, remove the copies with `rm` and leave `bash` with `exit`.

## Common pitfalls

> [!WARNING]
> - In `sh`, `history` fails with `history: not found` and `!3` does nothing useful. Type `bash` first.
> - `rerun-command.txt` holds the command line only. A line copied from `history` with its number, such as `3  cp ...`, also passes, but a line with a different path does not.
> - Check the number before you run `!<number>`: a wrong number runs a different command, for example the `rm`.
