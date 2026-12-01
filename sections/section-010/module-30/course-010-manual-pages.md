# Manual Pages

You know that `ls` lists files, but you want the sizes in a form that is easy to read, such as `1.5M` instead of `1543048`. Somewhere `ls` has an option for that. The manual page of `ls` lists every option, and it is already on your system.

## Open a manual page

A manual page (often called a man page) is the reference document of one command, file or function. The command `man` opens the page whose name you give it:

```sh
man ls
```

The top of the page looks like this (the page is longer; this is only the start):

```text
LS(1)                            User Commands                           LS(1)

NAME
       ls - list directory contents

SYNOPSIS
       ls [OPTION]... [FILE]...

DESCRIPTION
       List  information  about  the FILEs (the current directory by default).
       Sort entries alphabetically if none of -cftuvSUX nor --sort  is  speci-
       fied.
```

Every manual page has the same parts. **NAME** gives the name and one line on what it does. **SYNOPSIS** shows how to type the command: words in square brackets are optional, and `...` means "one or more". **DESCRIPTION** explains the command and lists its options. Many pages end with **SEE ALSO**, which names related pages.

## Move through the page

`man` shows the page in a pager. A pager is a program that shows long text one screen at a time; on Ubuntu, it is `less`. These keys work in `less`:

- Space or Page Down: one screen down. `b` or Page Up: one screen up.
- The arrow keys: one line up or down.
- `/` and a word, then Enter: search forward for the word. `n` jumps to the next match, `N` to the one before.
- `g`: go to the top. `G`: go to the end.
- `q`: quit and go back to the shell.

## Search the page

Search the `ls` page for the option you need. Type `/human` and press Enter. `less` jumps to the first match:

```text
       -h, --human-readable
              with -l and -s, print sizes like 1K 234M 2G etc.
```

The option has a short form, `-h`, and a long form, `--human-readable`. The line also says that it works with `-l`. Press `q` to leave the page, and try the option:

```sh
ls -l -h /usr/bin/bash
```

```text
-rwxr-xr-x 1 root root 1.5M Mar 31  2024 /usr/bin/bash
```

The size is `1.5M` (about 1.5 megabytes) instead of a long number of bytes. On your playground the size may differ a little.

## Manual sections

The manual is split into numbered sections, and the number after a name, such as `LS(1)`, tells you which section the page comes from. The three you meet most are:

- **1**: commands that any user can run, such as `ls` and `passwd`.
- **5**: file formats, such as the file `/etc/passwd`.
- **8**: system administration commands, usually for `root`, such as `useradd`.

The same name can be in more than one section. `man passwd` opens section 1, the command that changes a password. To read about the file `/etc/passwd` instead, put the section number before the name:

```sh
man 5 passwd
```

```text
PASSWD(5)            File Formats and Configuration            PASSWD(5)

NAME
       passwd - the password file
```

Press `q` to leave the page. Reading a manual page changes nothing, so there is nothing to undo.

> [!NOTE]
> `man` works the same on Fedora and RHEL. Minimal installations and many container images leave the manual pages out. On Ubuntu, `unminimize` puts them back; on Fedora, install the package `man-pages` and the `man-db` tool with `sudo dnf install man-db man-pages`.

You now know how to open a manual page, read its parts, search it and leave it, and how to pick a manual section by number.

## Common pitfalls

> [!WARNING]
> - Press `q` to leave the pager. Ctrl+C does not close `less`.
> - `No manual entry for ...` means the page is not installed or the name is wrong. Check the spelling, or try `--help`.
> - Searches in `less` are case-sensitive when the word has capital letters. Search in lower case to match both.
