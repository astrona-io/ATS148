# Welcome To The Course

Welcome, and thank you for joining. This course answers three questions that every new Linux user has: what is Linux, how do I type commands into it, and where do I find help when I am stuck? You will run every command yourself on a practice machine, and you will see the real output of each one.

This page tells you who the course is for, what you will be able to do, and how the course works. Read it once before you start. It takes about five minutes.

## Who this course is for

This course is for people who are new to Linux. You do not need to be a programmer or a system administrator. You only need to know how to use a web browser and a keyboard. The course explains every Linux term the first time it appears.

The course is part of the Linux Fundamentals track. At the end of the whole track, you can work in a Linux shell, manage files, users and permissions, read logs, control processes and services, install software and log in to other machines. These are the skills you need before you learn containers and Kubernetes.

## What you will be able to do

When you finish this course, you will be able to:

- Explain what the Linux kernel and a Linux distribution are, and where Linux runs in the cloud.
- Use the terminal and the `bash` shell: run commands with options and arguments, reuse the command history and complete names with Tab.
- Find the answer to a question about a command with the manual pages, `--help`, `help`, `whatis` and `apropos`, without a web search.

## Words you will see

A few words come back on almost every page. The course uses the real Linux terms, because these are the words you meet in command output, in the manual pages and in other people's guides.

- **Kernel:** the core program of the operating system. It controls the hardware and runs every other program.
- **Distribution:** the Linux kernel together with a chosen set of tools, a package manager and default settings, for example Ubuntu or Fedora.
- **Terminal:** the window where you type commands as text and read their output.
- **Shell:** the program in the terminal that reads your commands and runs them. This course uses `bash`.

Each module defines the other terms it needs when they first appear.

## The examples

The examples use a practice machine whose host name is `starport`, logged in as the user `student`. The files have short, made-up names such as `flight-log.txt` and `cargo-weights.txt`, and the folder `/srv/telemetry` holds a few made-up log files. The names have no technical meaning. They are just easy to tell apart in a command or in its output.

In a lab, the work folder gets a number at the end, for example `shell-148-010-02-01`, so that each lab has its own folder.

## How the course is laid out

The course has one section with a short introduction and a few modules. Each module covers one topic. A module has four kinds of pages. The landing page lists the goals, what you should know first and the order of the parts. The parts do the real teaching, one idea per part. A graded lab comes right after the part it practises. The summary page closes the module and repeats the key ideas.

Each module comes with a playground. A playground is a private, ungraded practice machine that runs on your computer. It is a small Linux virtual machine (a complete computer simulated by a program on your real computer) running Ubuntu 24.04. You use it to follow the hands-on steps in the parts. Labs run in their own separate machine, so you can try things in the playground without any risk to your lab score.

## How to read a page

Each part reads like a short chapter of a book. It opens with the problem it solves, explains how Linux handles it, and then shows it on the playground. You run each command yourself and compare your output with the output on the page. Allow about 15 minutes per part, including the hands-on steps.

The commands on the pages are for Ubuntu, which belongs to the Debian family of distributions. Where Fedora or Red Hat Enterprise Linux (RHEL) work differently, a short note shows the command for them.

Each part ends with a "Common pitfalls" box. It lists the mistakes people make most often with that topic. Read it carefully, because the labs check exactly these details.

When you reach a lab, try to solve the task on your own first. The task says what you start with, what to do and how you know you are done. The platform checks your work when you submit. Open the solution only when you are done or truly stuck.

Ready? The next page shows you how to set up your machine for the course.
