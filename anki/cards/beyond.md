# Isolation beyond containers

## shared-kernel
What is the weak point of every container?
---
All containers share the host's kernel: one kernel bug reachable through a
system call can break out of namespaces, seccomp and cgroups at once.

## gvisor (medium)
What is gVisor?
---
Google's user-space kernel: its Sentry, written in Go, handles the container's
system calls itself and uses only a small set of host calls. An OCI runtime
(`runsc`) for podman, Docker or Kubernetes. Stronger isolation, slower system
calls and I/O.

## gvisor-platforms (hard)
How does gVisor intercept a container's system calls?
---
Through a "platform": `systrap` (seccomp traps, the default), `ptrace` (slow,
works anywhere) or `KVM` (the Sentry runs as a guest kernel, fast where
virtualization is available).

## firecracker (medium)
What is Firecracker?
---
Amazon's microVM monitor (Rust, on KVM) for AWS Lambda and Fargate: a minimal
virtual machine (virtio net and block, no BIOS, no PCI) that boots a Linux
kernel in about 125 ms. Isolation of a VM, nearly the startup of a container.

## microvm (medium)
What makes a VM a "microVM"?
---
A tiny device model and direct kernel boot: no firmware, no emulated legacy
hardware, few virtio devices. Firecracker, cloud-hypervisor, crosvm and QEMU's
`microvm` machine type; microvm.nix runs NixOS on any of them (this gym does).

## kata (hard)
What are Kata Containers?
---
An OCI runtime that starts each container (or pod) in its own lightweight VM,
with an agent inside: container tooling outside, VM isolation inside.

## flatpak
What is Flatpak?
---
A way to ship and sandbox desktop apps: each app runs with bubblewrap on a
shared runtime (a base set of libraries, from Flathub), with access to files,
devices and services limited by its permissions.

## portals (medium)
What are XDG desktop portals?
---
D-Bus services outside the sandbox that act for a sandboxed app with the
user's consent: a file chooser that grants one file, screenshots, opening
links. Flatpak (and Snap) apps reach the host through them.

## flatpak-perms (medium)
How do you see and change a Flatpak app's permissions?
---
`flatpak info --show-permissions APP`, `flatpak override --user
--nofilesystem=home APP` (or `--filesystem=`, `--share=network`,
`--socket=wayland`). Flatseal is a GUI for the same overrides.

## steam (medium)
How does Steam on Linux isolate games?
---
Its Steam Runtime ("pressure-vessel") runs each game in a bubblewrap container
on a fixed set of Debian-based libraries, so games see the same libraries on
every distro. On NixOS, `steam-run` and buildFHSEnv do something similar for
other programs.
