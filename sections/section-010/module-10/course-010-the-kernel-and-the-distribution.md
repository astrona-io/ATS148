# The Kernel And The Distribution

When people say "this server runs Linux", they mean two different things at once: one program called the Linux kernel, and a large set of other programs packed around it. To understand error messages, install software or follow a guide, you need to know which part is which.

## The operating system

Every computer needs an operating system. An operating system is the software that controls the hardware (the processor, the memory, the disks and the network cards) and lets other programs use it. Without it, every program would need its own code to read a disk or send a network packet.

Windows and macOS are operating systems. Linux is one too. The heart of each operating system is its kernel.

## The kernel

The kernel is the program that starts first when the computer boots and runs until it shuts down. It decides which program may use the processor and when, it gives each program its own memory, and it is the only program that talks to the hardware directly. Other programs ask the kernel for help with system calls, for example "open this file" or "send these bytes over the network".

Linux, in the strict sense, is only this kernel. Linus Torvalds wrote the first version in 1991, and thousands of developers work on it today. The kernel is free software: anyone may read, change and share its source code.

Ask your playground which kernel it runs. The command `uname` prints system information, and its option `-r` asks for the kernel release:

```sh
uname -r
```

```text
6.8.0-<build>-generic
```

The output is one line. Ubuntu 24.04 ships the Linux kernel 6.8, so the line starts with `6.8.0`. The number after it is Ubuntu's own build number, which grows with every kernel update, so this page shows it as `<build>`. The word `generic` names the kernel flavour that Ubuntu builds for most machines.

## The distribution

A kernel alone is not useful to a person. You also need a shell to type commands in, tools to copy files, a way to install programs, and services such as an SSH server. A Linux distribution (often shortened to "distro") is a complete operating system built from the Linux kernel plus all of these programs, tested together and shipped as one product.

Most of the everyday tools come from the GNU project, which is why you sometimes read "GNU/Linux". Each distribution also chooses a package manager: the tool that installs, updates and removes software. Common distributions are:

- **Ubuntu** and **Debian**, which use the package manager `apt`. Ubuntu is built on Debian.
- **Fedora**, **Red Hat Enterprise Linux (RHEL)**, **Rocky Linux** and **AlmaLinux**, which use the package manager `dnf`.
- **Alpine Linux**, a very small distribution that is popular in containers. It uses `apk`.

All of them run the same Linux kernel, so most commands in this course work the same everywhere. The differences are mainly the package manager, some file locations and the default settings.

![Diagram: the Linux kernel at the bottom talks to the hardware; a distribution adds the shell, the tools and the package manager on top](images/kernel-and-distribution.svg)

The drawing shows the layers: programs ask the tools and the kernel for work, and only the kernel talks to the hardware.

## Which distribution is this?

Every modern distribution describes itself in the file `/etc/os-release`. The command `cat` prints the content of a file:

```sh
cat /etc/os-release
```

```text
PRETTY_NAME="Ubuntu 24.04.5 LTS"
NAME="Ubuntu"
VERSION_ID="24.04"
VERSION="24.04.5 LTS (Noble Numbat)"
VERSION_CODENAME=noble
ID=ubuntu
ID_LIKE=debian
HOME_URL="https://www.ubuntu.com/"
SUPPORT_URL="https://help.ubuntu.com/"
BUG_REPORT_URL="https://bugs.launchpad.net/ubuntu/"
PRIVACY_POLICY_URL="https://www.ubuntu.com/legal/terms-and-policies/privacy-policy"
UBUNTU_CODENAME=noble
LOGO=ubuntu-logo
```

`ID=ubuntu` names the distribution, and `ID_LIKE=debian` says it is built on Debian. `VERSION_ID="24.04"` is the release: Ubuntu 24.04 came out in April 2024. LTS means Long Term Support, so the release gets security updates for at least five years. The last number of the point release (`.5` here) may be different on your playground.

> [!NOTE]
> On Fedora or RHEL, the same file exists and the same command works. It shows, for example, `ID=fedora` or `ID="rhel"` and `ID_LIKE="fedora"`.

Reading a file changes nothing, so there is nothing to clean up after these commands. You now know the two parts of a Linux system and how to ask a running system which kernel and which distribution it has.

## Common pitfalls

> [!WARNING]
> - "Linux" alone does not tell you which commands to use for installing software. Check `/etc/os-release` first: `apt` belongs to Debian and Ubuntu, `dnf` to Fedora and RHEL.
> - `uname -r` shows the kernel version, not the distribution version. Ubuntu 24.04 and Fedora can run kernels with similar numbers.
> - The build number of the kernel changes with every update. A different number on your playground is normal and changes nothing in the course.
