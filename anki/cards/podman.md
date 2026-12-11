# podman

## what
What is podman?
---
A daemonless container engine with a Docker-compatible CLI: each `podman`
command does its work and exits, containers are children of `conmon` and the
OCI runtime. It runs rootless by default for normal users.

## rootless (medium)
How does rootless podman work?
---
In a user namespace: your uid becomes root inside, your `/etc/subuid` range
covers the others (through `newuidmap`); storage is in
`~/.local/share/containers`; networking through pasta (or slirp4netns).

## images-local
Where do podman's images live?
---
In containers-storage: `/var/lib/containers/storage` for root,
`~/.local/share/containers/storage` per user. Root and users don't share
images.

## short-names (medium, react)
How does podman resolve `podman run nginx`?
---
The tag defaults to `:latest`. A short name is looked up in local images, then
in `unqualified-search-registries` of `/etc/containers/registries.conf`
(asking which one, or using `short-name-mode`).

## pods (medium)
What is a podman pod?
---
A group of containers sharing namespaces (network, IPC, UTS) through an
`infra` container, like a Kubernetes pod: `podman pod create`, `--pod NAME`.
`podman kube play` runs Kubernetes YAML.

## quadlet (medium)
What is Quadlet?
---
podman's systemd generator: `.container`, `.pod`, `.volume`, `.network`,
`.kube` files in `/etc/containers/systemd/` (or `~/.config/containers/systemd/`)
become services at `daemon-reload`. The way to run containers as services.

## security-defaults (medium)
Which defaults sandbox a podman container?
---
New namespaces, a reduced capability set, a seccomp profile, SELinux labels
(on SELinux systems), a read-write overlay root, and rootless user namespaces.
`--privileged` turns most of it off.

## volumes (medium)
`-v /host/path:/dest` versus `-v name:/dest`?
---
A path binds a host folder; a bare name uses (creating if needed) a named
volume managed by podman (`podman volume ls`, under the storage folder).

## nixos (medium)
How do you run podman containers on NixOS?
---
`virtualisation.podman.enable = true`, and declaratively
`virtualisation.oci-containers.containers.NAME = { image = ...; };`
(services named `podman-NAME`), or Quadlet files. Images can come from
`dockerTools`.
