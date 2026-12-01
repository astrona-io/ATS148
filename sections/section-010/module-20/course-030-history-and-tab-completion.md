# History And Tab Completion

You often run the same command many times, or a command that is almost the same as the last one. Long paths such as `/srv/telemetry/deep-space-network-station-canberra` are easy to mistype. `bash` solves both problems: it remembers what you typed, and it finishes names for you when you press Tab.

Both features belong to `bash`. If your prompt is only `$`, type `bash` first.

## The shell history

The shell history is the list of commands you ran. `bash` keeps it in memory while it runs and saves it to the file `~/.bash_history` in your home folder when it ends, so the next `bash` remembers it too. The command `history` prints the list with a number in front of each command:

```sh
history
```

```text
    1  ls /srv/telemetry
    2  less /srv/telemetry/flight-log-2026-11-30.txt
    3  cp /srv/telemetry/flight-log-2026-11-30.txt ~/copies/flight-log.txt
    4  rm ~/copies/flight-log.txt
    5  df -h /
    6  history
```

This is the history of the playground, which starts with five commands. The newest command, `history` itself, is last. A number such as `5` shows only the last commands: `history 5`.

## Search the history

A long history is easier to read when you keep only the lines you want. The `|` sign (a pipe) sends the output of one command into the next one, and `grep` keeps only the lines that contain a word:

```sh
history | grep flight-log
```

```text
    2  less /srv/telemetry/flight-log-2026-11-30.txt
    3  cp /srv/telemetry/flight-log-2026-11-30.txt ~/copies/flight-log.txt
    4  rm ~/copies/flight-log.txt
    7  history | grep flight-log
```

You can also search while you type: press Ctrl+R and type part of a command. `bash` shows the newest match. Press Ctrl+R again for an older match, Enter to run the match, or Ctrl+G to stop the search without running anything.

## Run a command again

The arrow keys move through the history: the up arrow shows the command before, the down arrow the one after. You can change the line before you press Enter.

`bash` also has short forms that start with `!`. `!!` runs the last command again, and `!` with a number runs that command from the list. `bash` first prints the full command, then runs it:

```sh
!3
```

```text
cp /srv/telemetry/flight-log-2026-11-30.txt ~/copies/flight-log.txt
```

The copy is back in `~/copies`. To undo it, remove the copy with `rm ~/copies/flight-log.txt`. Check the number with `history` before you use `!`: the numbers change when the history grows, and the command runs at once.

## Tab completion

Tab completion finishes a name for you. Type the start of a command, a file name or a folder name and press Tab. If only one name fits, `bash` writes the rest. If several names fit, it writes the part they share; press Tab twice to list them all.

Try it with the long folder names in `/srv/telemetry`. Type this and press Tab:

```text
ls /srv/telemetry/deep
```

`bash` completes the line to `ls /srv/telemetry/deep-space-network-station-`, where the two folder names start to differ. Press Tab twice, and `bash` lists both:

```text
deep-space-network-station-canberra/  deep-space-network-station-madrid/
```

Type `c` and press Tab again. Now only one folder fits, and `bash` writes `canberra/`. Press Enter to run the command. Completion also works for command names: type `hist` and press Tab to get `history`.

On Ubuntu, the package `bash-completion` teaches `bash` to complete options and arguments of many commands too, such as the subcommands of `systemctl`.

> [!TIP]
> **Why this matters for Cloud Native:** Kubernetes names are long: a pod is often called something like `web-7d9c5b6f4-x2kqp`. With `kubectl` completion turned on, Tab finishes these names for you. The history lets you repeat a long `kubectl` or `docker` command with one change, instead of typing it again.

You now know how to list and search the history, run an earlier command again and let `bash` finish long names. Both save time and prevent typing mistakes.

> [!NOTE]
> History and Tab completion work the same in `bash` on Fedora and RHEL. There, the package `bash-completion` is installed with `sudo dnf install bash-completion`.

## Common pitfalls

> [!WARNING]
> - `!` with a number runs the command at once. If the number is wrong, a different command runs. Check `history` first, or use the up arrow, which lets you read the line before Enter.
> - A command typed in `bash` reaches `~/.bash_history` only when that `bash` ends. A second terminal opened earlier does not see it yet.
> - If Tab does nothing, either no name fits or several names fit. Press Tab twice to see the list, and check that you are in `bash`, not `sh`.
