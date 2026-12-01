# Guided Practice: Find Answers On The System

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with the manual pages, `man`, `apropos` and the pager `less`. You are logged in as the user `student`.

The terminal starts in the small shell `sh`. Start `bash` first, so that `help` works:

```sh
bash
```

## Things to try

1. Open `man ls`, search for `/human`, and leave with `q`. Then run `ls -l -h /usr/bin/bash`.
2. Compare `man passwd` with `man 5 passwd`.
3. Print the short help with `ls --help`, then keep one line with `ls --help | grep human`.
4. Run `type cd` and `type sort`, then `help cd`.
5. Find commands with `apropos "first part"`, `apropos copy` and `whatis passwd`.

## Clean up

These commands only read information, so there is nothing to undo. Leave `bash` with `exit`. The playground is removed when you finish the module.
