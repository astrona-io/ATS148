# Guided Practice: Look At A Linux System

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04. You are logged in as the user `student`. Nothing else is set up: it is a fresh Linux server with no desktop.

## Things to try

1. Print the kernel release with `uname -r`, then the kernel name with `uname -s`.
2. Print the distribution with `cat /etc/os-release`. Find the lines `ID`, `ID_LIKE` and `VERSION_ID`.
3. Print the processor type with `uname -m`. `x86_64` is an Intel or AMD processor, `aarch64` an ARM processor.
4. List the folders at the top of the file tree with `ls /`. Most Linux systems, and most container images, have the same folders.

## Clean up

These commands only read information, so there is nothing to undo. The playground is removed when you finish the module.
