# What Is Linux?

You hear the word Linux in many places: on servers, in containers, on phones and in every guide about Kubernetes. Before you type your first command, it helps to know what Linux actually is, and why there are so many different "Linuxes" with names such as Ubuntu, Debian and Fedora.

This module explains the two parts of every Linux system: the kernel and the distribution. It then shows where Linux runs today and why a Cloud Native engineer meets it every day, even when they never install it on their own laptop.

## What you will learn

After this module, you can:

- explain what an operating system and the Linux kernel do;
- explain what a Linux distribution is, and name a few common ones;
- find the distribution and the kernel version of a running system with `cat /etc/os-release` and `uname -r`;
- name the places where Linux runs: servers, the cloud, containers and the nodes of a Kubernetes cluster.

## How the module is laid out

You start with **The Kernel And The Distribution**, which explains the two parts of a Linux system and shows how to ask a system which ones it runs. **Where Linux Runs** follows Linux from a single server to a container and a Kubernetes cluster. The module has no lab: a knowledge check closes it.

## Before you start

You need no Linux knowledge for this module. You only need to open a terminal on your playground, type a command and press Enter.

## Your playground

Your playground is a small Ubuntu 24.04 virtual machine. A virtual machine is a complete computer that a program simulates on your real computer. You are logged in as the user `student`, and nothing is set up for you: it is a fresh Linux system to look around in.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
