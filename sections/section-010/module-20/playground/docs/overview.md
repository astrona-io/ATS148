# Guided Practice: Use The Shell

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`. The folder `/srv/telemetry` holds a flight log and two folders with long names. Your shell history already holds five commands, and the empty folder `~/copies` is ready for copies.

The terminal starts in the small shell `sh`. Start `bash` first, so that the history and Tab completion work:

```sh
bash
```

## Things to try

1. Check your shell with `echo $0` before and after you type `bash`.
2. Run `ls`, `ls -a`, `ls -la` and `ls -l /etc/hostname`, and name the command, the options and the arguments of each.
3. List the history with `history`, then search it with `history | grep flight-log`.
4. Press Ctrl+R, type `cp` and press Enter to run the copy again. Check the copy with `ls ~/copies`.
5. Type `ls /srv/telemetry/deep` and press Tab, then Tab twice, then complete the Canberra folder.

## Clean up

Remove the copy with `rm ~/copies/flight-log.txt`. Leave `bash` with `exit`. The playground is removed when you finish the module.
