---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one command.

## history prints "not found"

The terminal starts in `sh`, which has no history. Type `bash` and run `history` again.

## The history is empty

`bash` reads `~/.bash_history` when it starts. If you started `bash` as a different user, for example with `sudo bash`, you see that user's history. Leave it with `exit` and start `bash` as `student`.

## rerun-command.txt has extra lines

`grep cp ~/.bash_history` also matches other lines that contain the letters `cp`. Use `grep '^cp '`, which matches only lines that start with `cp` and a space, and write the file again: `>` replaces the old content.

## !3 ran the wrong command

The numbers in your history may differ from the solution. Run `history | grep flight-log` and use the number in front of the `cp` line. If you ran the `rm` by mistake, run the `cp` line again.

## telemetry-summary.txt holds the Madrid summary

Tab completion stops where the two folder names differ. Type `c` for Canberra before you press Tab again, then copy the file once more: `cp` replaces the old copy.
