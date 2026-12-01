# Summary

Linux has its documentation on board, and it matches the version you run. Three kinds of help cover most questions.

The manual page is the full reference. `man <name>` opens it in the pager `less`, where Space moves down, `/` searches, `n` finds the next match and `q` quits. Every page has the parts NAME, SYNOPSIS and DESCRIPTION. The manual has numbered sections: 1 for user commands, 5 for file formats and 8 for administration commands. `man 5 passwd` picks a section when a name is in more than one.

The short help is faster. Most commands print their options with `--help`, and `| grep <word>` keeps only the lines you need. Shell built-ins such as `cd` have no manual page of their own; `type` shows that a name is a built-in, and `help` prints its help in `bash`.

When you do not know the name of a command, search the one-line descriptions of all manual pages. `apropos <word>` (or `man -k <word>`) lists every page whose description matches, and `whatis <name>` prints the description of one name.

- `man <name>`, `man <section> <name>`: the full manual page.
- `<command> --help`, `help <built-in>`: short help.
- `type <name>`: a program or a built-in.
- `apropos <word>`, `whatis <name>`: search and describe.

<!-- astrona:playground:destroy -->
