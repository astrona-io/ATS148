# Commands, Options And Arguments

Every guide, error message and manual page shows command lines such as `ls -l /etc`. To read them and change them for your own needs, you need to know how the shell splits a command line into parts. The rule is the same for almost every Linux command.

## The parts of a command line

The shell splits a command line at the spaces. The first word is the command: the name of the program to run. The words after it are its arguments. Arguments that start with a dash (`-`) are options: they change how the command works. The other arguments name what the command works on, usually files or folders.

![Diagram: the command line ls -l /etc split into the command ls, the option -l and the argument /etc](images/command-line-parts.svg)

The drawing shows `ls -l /etc` split into its three parts.

## A command with no arguments

Start with the command alone. `ls` lists the files in the current folder:

```sh
ls
```

In a new home folder, `ls` prints nothing. The folder is not empty: it holds hidden files. A file whose name starts with a dot is hidden, and `ls` skips it unless you ask for it.

## Add an option

The option `-a` (all) tells `ls` to show hidden files too:

```sh
ls -a
```

```text
.  ..  .bash_logout  .bashrc  .profile
```

`.` is the current folder itself and `..` is the folder above it. `.bashrc` is the settings file of `bash`. Your list may have a few more names, which is normal.

Most options also have a long form, which starts with two dashes and is easier to read. `--all` does the same as `-a`:

```sh
ls --all
```

```text
.  ..  .bash_logout  .bashrc  .profile
```

## Combine options

The option `-l` (long) prints one file per line with details. You can give two short options separately, `ls -l -a`, or join them behind one dash:

```sh
ls -la
```

```text
total 12
drwxr-x--- 2 student student   57 Dec  1 11:45 .
drwxr-xr-x 1 root    root      21 Dec  1 11:45 ..
-rw-r--r-- 1 student student  220 Mar 31  2024 .bash_logout
-rw-r--r-- 1 student student 3771 Mar 31  2024 .bashrc
-rw-r--r-- 1 student student  807 Mar 31  2024 .profile
```

Each line shows the permissions, the owner, the size in bytes, the date of the last change and the name. The dates and sizes on your playground are different: this output comes from a test machine.

## Add an argument

An argument tells the command what to work on. Here, `ls` lists one file instead of the current folder:

```sh
ls -l /etc/hostname
```

```text
-rw-r--r-- 1 root root 9 Dec  1 11:45 /etc/hostname
```

The file `/etc/hostname` holds the name of the computer, and `root` owns it. You can give several arguments, for example `ls -l /etc/hostname /etc/passwd`.

## When the shell cannot find a command

If you mistype the command name, the shell cannot find the program:

```sh
ech hello
```

```text
bash: ech: command not found
```

The message comes from the shell, not from a program, because no program ran. If the command is right but an argument is wrong, the program itself complains, for example `ls: cannot access '/nothing': No such file or directory`. Reading who complains tells you which part to fix.

These commands only read information, so there is nothing to undo. You now know how to split any command line into the command, its options and its arguments.

> [!NOTE]
> The command `ls` and its options work the same on Fedora and RHEL. On those systems, `ls -l` may add a dot after the permissions, such as `-rw-r--r--.`, which marks a file with an SELinux label.

## Common pitfalls

> [!WARNING]
> - Separate every part with a space. `ls-l` is one word, and the shell looks for a command named `ls-l`.
> - Linux is case-sensitive. `LS` is not `ls`, and `-A` is a different option from `-a`.
> - Long options use two dashes: `--all`, not `-all`. `ls -all` is read as `-a -l -l`.
