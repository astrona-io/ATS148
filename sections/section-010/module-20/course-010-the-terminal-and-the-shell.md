# Terminal, Shell And Prompt

When you open a terminal on a Linux server, you see a short line of text and a blinking cursor. Two different programs work together to give you that line. Knowing which one does what helps you understand error messages and tells you where a setting lives.

## The terminal

A terminal (also called a terminal emulator) is the program that shows the window. It draws the text, reads the keys you press and sends them on. The Astrona browser terminal, GNOME Terminal on a Linux desktop and Terminal on macOS are all terminals. A terminal does not understand commands. It only moves text between you and the program that runs inside it.

## The shell

The shell is the program inside the terminal that reads your commands and runs them. It shows a prompt, waits for a line, works out which program you asked for, starts it and shows you its output. When the program ends, the shell shows the prompt again.

Linux has several shells. The most common is `bash` (the Bourne Again Shell), the default login shell of the user on Ubuntu, Debian, Fedora and RHEL. Another is `sh`, a small shell that follows the POSIX standard. POSIX (Portable Operating System Interface) is a standard that says how a basic shell and its tools must behave. On Ubuntu, `sh` is the program `dash`, which starts fast but has no history and no Tab completion.

![Diagram: the terminal sends the keys you type to the shell; the shell starts the program and the output goes back to the terminal](images/terminal-and-shell.svg)

The drawing shows the path of one command: from your keys through the terminal to the shell, which starts the program, and back as text on the screen.

## Read the prompt

In `bash` on Ubuntu, the prompt looks like this:

```text
student@starport:~$
```

The prompt tells you four things. `student` is the user you are logged in as, and `starport` is the name of the computer (on your playground, this name is different). `~` is the folder you are in: the tilde is short for your home folder, `/home/student`. The `$` at the end shows that you are a normal user; the administrator user `root` gets a `#` instead.

## Which shell am I in?

The Astrona browser terminal starts the small shell `sh`, and its prompt is only a `$` sign. The shell keeps its own name in the special variable `$0`. A variable is a name that holds a value, and the command `echo` prints its arguments, so `echo $0` prints the name of the shell:

```sh
echo $0
```

```text
sh
```

To get the history and Tab completion, start `bash` by typing its name:

```sh
bash
```

The prompt changes to the long `bash` prompt. Check again:

```sh
echo $0
```

```text
bash
```

Starting `bash` from `sh` runs a new shell inside the old one. To go back, type `exit`: `bash` ends and you are back in `sh`. Typing `exit` in the first shell closes the session.

> [!TIP]
> **Why this matters for Cloud Native:** Many container images have no `bash`, only `sh`. When you open a shell in a container, for example with `kubectl exec -it <pod> -- sh`, you often land in a plain `sh` without history or completion. If `bash` exists in the image, type `bash` to get it; if not, the commands of this course still work, but the shortcuts do not.

You now know that the terminal shows the text and the shell runs the commands. You can read the prompt, check your shell with `echo $0`, start `bash` and leave it with `exit`.

## Common pitfalls

> [!WARNING]
> - The up arrow and the Tab key do nothing useful in `sh`. Type `bash` first.
> - The `#` prompt means you are `root`. Every command then runs with full rights, so check twice before you press Enter.
> - `exit` in your first shell ends the whole session, not only the extra `bash`.
