# Short Help And Searching

A manual page is complete, but long. Often you only need a quick look at the options, or you do not know the name of the command yet. Linux has faster tools for both cases.

## Short help with --help

Most commands print a short help text when you give them the option `--help`. It goes straight to the terminal, without a pager:

```sh
ls --help
```

The output starts with the usage line and then lists the options, one per line. Here are the first lines (the full list is long):

```text
Usage: ls [OPTION]... [FILE]...
List information about the FILEs (the current directory by default).
Sort entries alphabetically if none of -cftuvSUX nor --sort is specified.
```

The short help is long for `ls`, so search it with `grep`. The `|` sign (a pipe) sends the output of `ls --help` into `grep`, which keeps only the lines that contain the word:

```sh
ls --help | grep human
```

```text
  -h, --human-readable       with -l and -s, print sizes like 1K 234M 2G etc.
```

## Built-ins and help

Not every command is a program on the disk. A shell built-in is a command that the shell runs itself, without starting a program. `cd` is one: it changes the current folder of the shell, which no outside program can do. The command `type` tells you what a name is:

```sh
type cd
```

```text
cd is a shell builtin
```

```sh
type sort
```

```text
sort is /usr/bin/sort
```

Built-ins have no manual page of their own. In `bash`, the command `help` prints the help of a built-in:

```sh
help cd
```

The first lines are (the rest lists the options):

```text
cd: cd [-L|[-P [-e]] [-@]] [dir]
    Change the shell working directory.
```

## Find a command with whatis and apropos

Every manual page has a one-line description in its NAME part. `whatis` prints that line for a name you know:

```sh
whatis passwd
```

```text
passwd (1)           - change user password
passwd (5)           - the password file
```

`apropos` works the other way round: it searches all the one-line descriptions for a word and lists every match. Use it when you know what you want to do, but not which command does it:

```sh
apropos "first part"
```

```text
head (1)             - output the first part of files
```

`man -k` does the same as `apropos`. A broad word such as `copy` gives a long list; a more exact phrase gives a short one.

![Diagram: man opens the full page in the pager, --help prints a short option list, apropos searches all one-line descriptions](images/three-kinds-of-help.svg)

The drawing compares the three kinds of help and when to use each one.

These commands only read information, so there is nothing to undo.

> [!TIP]
> **Why this matters for Cloud Native:** Cloud Native tools follow the same habits. `kubectl --help`, `docker --help` and `helm --help` print short help, and `kubectl explain` describes the fields of a Kubernetes object. When you meet a new tool, `--help` is the first thing to try.

You now have a fast path for every question: `--help` for a quick look at the options, `help` for shell built-ins, `type` to see what a name is, `whatis` for a one-line description, and `apropos` when you do not know the name yet.

> [!NOTE]
> On Fedora and RHEL, `whatis` and `apropos` need the manual index, which `mandb` builds. If `apropos` finds nothing on a fresh system, run `sudo mandb` once.

## Common pitfalls

> [!WARNING]
> - `apropos` searches only the descriptions of installed manual pages. If it says `nothing appropriate`, try another word, or check that the manual pages are installed.
> - `man cd` finds no page on most systems, because `cd` is a shell built-in. Use `help cd`.
> - A few programs print their help with `-h` instead of `--help`. For `ls`, `-h` means human-readable sizes, not help.
