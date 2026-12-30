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

## entrypoint-cmd (medium)
An image's Entrypoint vs Cmd, and what `podman run IMAGE ARGS` changes?
---
The container runs Entrypoint + Cmd as one argv. Words after the image
replace Cmd only; `--entrypoint PROG` replaces Entrypoint and also drops the
image's Cmd (podman's `makeCommand`, like Docker), so the words after the
image become PROG's arguments. No Entrypoint (most base images): the Cmd is
the whole command, which is why `podman run IMAGE cat /msg` just works.
`--entrypoint ''` clears it.

## entrypoint-set (medium)
How do you set an Entrypoint and Cmd, on the command line, in a
Containerfile and with Nix?
---
- `podman run --entrypoint PROG IMAGE ARG...`; with arguments in it, a JSON
  array: `--entrypoint '["cat", "-n"]'`. A plain string is one program
  name, never split on spaces.
- Containerfile, exec form: `ENTRYPOINT ["/bin/greet"]`, `CMD ["world"]`
  (default arguments, replaced by run arguments).
- `dockerTools.buildImage { config = { Entrypoint = [ "/bin/greet" ];
  Cmd = [ "world" ]; }; }`.
- Check: `podman image inspect IMG --format '{{.Config.Entrypoint}}
  {{.Config.Cmd}}'`.

## entrypoint-shell-form (medium, react)
`ENTRYPOINT greet --loud` in a Containerfile: why are the arguments you give
`podman run` ignored?
---
Shell form runs as `/bin/sh -c 'greet --loud'`, and Cmd or run arguments
are appended after that string, where sh takes them as `$0`, `$1`... of
the script, which never uses them. The Dockerfile reference says it plainly:
shell-form ENTRYPOINT ignores CMD and run arguments. It also makes sh PID 1,
so `podman stop`'s SIGTERM doesn't reach the program. Use the exec form,
`ENTRYPOINT ["greet", "--loud"]`.

## cgroup-who (medium)
`podman run --memory 100m`: what do podman, crun, systemd and the kernel each
do?
---
- podman prepares the container and calls crun, with conmon to watch it.
- crun asks systemd for a scope (`libpod-ID.scope`), makes the group `container`
  in it, and starts the process there in new namespaces.
- systemd creates the scope's cgroup, in `machine.slice`.
- The kernel enforces the limit. It has no idea that this is a container.

## cgroup-path (medium)
Where is a container's cgroup, for root and for a normal user?
---
- root: `/machine.slice/libpod-ID.scope/container`
- user 1000: `/user.slice/user-1000.slice/user@1000.service/user.slice/libpod-ID.scope/container`,
  below the user's own systemd, which had that subtree delegated.

## exit-137
A container ended with exit code 137. What do you know?
---
Only that signal 9 (`SIGKILL`) ended it: 128 + 9. It may be the kernel at the memory
limit (`.State.OOMKilled` is true), `podman kill`, or `podman stop` after its timeout.

## namespace-vs-cgroup
A container is a process with namespaces and a cgroup. What does each one do?
---
Namespaces decide what it sees (its own PIDs, mounts, network). The cgroup
decides how much it can use (memory, CPU, processes). They are independent:
a systemd service has a cgroup and usually no namespaces.

## free-lies (medium, react)
Why does `free` in a container with a 100 MB limit show 16 GB?
---
It reads `/proc/meminfo`, which is about the whole machine: no namespace covers
it. The container's own limit is in `/sys/fs/cgroup/memory.max`.
