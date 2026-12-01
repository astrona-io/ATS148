# Where Linux Runs

Most people never see Linux on their own desk, yet they use it many times a day. Each web page, each phone app that talks to a server and each container in the cloud most likely runs on Linux. If you want to work with servers, containers or Kubernetes, Linux is the system you will log in to.

## Servers and the cloud

A server is a computer that offers a service to other computers over a network, for example a website, a database or an email service. Most servers on the internet run Linux, because it is free to use, stable, and can be changed to fit any job.

Cloud providers such as Amazon Web Services, Microsoft Azure and Google Cloud rent out virtual machines. When you start a virtual machine there, you choose an image, and most of the images are Linux distributions such as Ubuntu, Debian, Fedora, RHEL or the provider's own Linux. You then log in to it over the network with SSH (Secure Shell), a program that opens a shell on another computer. A server usually has no screen and no desktop, so the command line is the only way to work with it.

Your playground is the same kind of machine: an Ubuntu server with no desktop, which you reach through a terminal.

## Containers

A container is a normal program that runs with its own view of the system: its own files, its own network and its own list of processes. A container image is the package of files a container starts from, for example a small Ubuntu or Alpine file tree plus one application.

A container has no kernel of its own. Every container on a computer shares the kernel of that computer, which is a Linux kernel. The Linux kernel provides the features that keep containers apart: namespaces give each container its own view, and control groups (cgroups) limit how much processor time and memory it may use.

![Diagram: three containers, each with its own files, share one Linux kernel on one host](images/containers-share-the-kernel.svg)

The drawing shows why a container image of Ubuntu does not contain an Ubuntu kernel: the kernel always comes from the host. Docker Desktop and Podman on macOS and Windows start a small Linux virtual machine in the background for exactly this reason.

## Kubernetes nodes

Kubernetes is a system that runs containers on a group of computers and keeps them running. Each computer in a Kubernetes cluster is called a node. Every node that runs Linux containers is a Linux machine with a container runtime, the program that starts the containers, and the kubelet, the Kubernetes agent on that node.

When a container in a cluster misbehaves, you often end up on a node or inside a container with a shell, reading files, looking at processes and checking logs. These are exactly the Linux skills this course teaches.

> [!TIP]
> **Why this matters for Cloud Native:** Cloud Native software is built to run in containers on platforms such as Kubernetes. Every one of those layers is Linux: the container image holds Linux tools and files, the container runs on a Linux kernel, and the node is a Linux server. A command such as `cat /etc/os-release` works inside a container just as it works on your playground, and it is often the first command people run to learn which distribution an image is built on.

> [!NOTE]
> Windows containers also exist. They need a Windows host and are much less common. In this course, "container" always means a Linux container.

You now know that Linux runs on servers, in the cloud, under every Linux container and on every Kubernetes node. That is why the rest of this course spends its time on the Linux command line.

## Common pitfalls

> [!WARNING]
> - A container image of Ubuntu is not a full Ubuntu system. It has no kernel and usually no services. `uname -r` inside it shows the kernel of the host.
> - A container is not a virtual machine. A virtual machine simulates a whole computer with its own kernel; a container is a process on the host kernel.
> - Many container images are very small and lack common tools such as `less` or `man`. The commands in this course are on your playground, but may be missing inside a minimal image.
