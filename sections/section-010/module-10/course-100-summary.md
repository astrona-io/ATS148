# Summary

Linux, in the strict sense, is a kernel: the program that starts first, controls the hardware and gives every other program its share of the processor and the memory. Programs ask the kernel for work with system calls, and only the kernel talks to the hardware directly.

A Linux distribution packs the kernel with a shell, the everyday tools and a package manager into one operating system. Ubuntu and Debian use `apt`, Fedora and RHEL use `dnf`, and Alpine uses `apk`. Most commands work the same on all of them, because they share the same kernel and mostly the same tools.

A running system tells you what it is. `cat /etc/os-release` shows the distribution and its version, and `uname -r` shows the kernel release.

Linux runs most servers and cloud virtual machines, and it runs under every Linux container: containers share the kernel of their host, which keeps them apart with namespaces and control groups. Every node of a Kubernetes cluster that runs Linux containers is a Linux machine, which is why Linux skills come first for cloud native work.

- Kernel: controls the hardware and runs programs.
- Distribution: kernel plus tools, shell and package manager.
- `cat /etc/os-release`: which distribution and version.
- `uname -r`: which kernel release.

<!-- astrona:playground:destroy -->
