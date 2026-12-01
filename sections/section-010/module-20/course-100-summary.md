# Summary

The terminal is the program that shows the text and reads your keys. The shell is the program inside it that reads each command line and runs it. The prompt `student@host:~$` names the user, the computer and the current folder, and its `$` shows a normal user; `root` gets `#`.

Linux has more than one shell. `bash` is the usual login shell and has history and Tab completion. `sh` is a small POSIX shell without them, and it is common in containers. `echo $0` shows which shell you are in, `bash` starts a new `bash`, and `exit` leaves it.

A command line is split at the spaces. The first word is the command, words that start with `-` or `--` are options, and the other words are arguments, usually files or folders. Short options can be joined, as in `ls -la`. When the shell itself cannot find a program, it says `command not found`.

`bash` remembers your commands in the history and saves them to `~/.bash_history`. `history` lists them, `history | grep <word>` searches them, Ctrl+R searches as you type, `!!` repeats the last command and `!<number>` runs one from the list. Tab finishes command, file and folder names, and two presses list every name that fits.

- `echo $0`: the name of the current shell.
- `history`, Ctrl+R, `!!`, `!<number>`: find and repeat commands.
- Tab, Tab Tab: complete a name, list the names that fit.

<!-- astrona:playground:destroy -->
