# OCI runtimes (crun, runc)

## oci
What is the OCI runtime spec?
---
The Open Container Initiative's standard for running a container from a bundle:
a folder with `config.json` (process, root, mounts, namespaces, cgroups,
capabilities, seccomp, hooks) and a root file system. crun, runc, youki,
gVisor's runsc and Kata implement it.

## engine-vs-runtime (medium)
Container engine versus container runtime?
---
The engine (podman, Docker, containerd, CRI-O) pulls and stores images, sets up
networks and storage, and writes a bundle. The low-level runtime (crun, runc)
only turns that bundle into running processes.

## lifecycle (medium)
What are an OCI container's states?
---
`creating`, `created` (set up, process waiting), `running`, `stopped` (process
exited). `create` then `start` splits `run`; `delete` removes a stopped
container's state.

## crun-vs-runc (medium)
crun versus runc?
---
Same spec, same commands. runc is Go (Docker's default); crun is C, smaller and
faster to start, with cgroup v2 first support (podman's default on many
distros).

## spec-defaults (medium)
What does the default `config.json` from `crun spec` set up?
---
`sh` on a terminal, the folder `rootfs` read-only, new PID, network, IPC, UTS
and mount namespaces, a few default mounts (`/proc`, `/dev`, `/sys`...) and a
small capability set. `--rootless` adds a user namespace.

## hooks (hard)
What are OCI hooks?
---
Programs the runtime calls at points of the lifecycle (`createRuntime`,
`createContainer`, `startContainer`, `poststart`, `poststop`), declared in
`config.json`: used for GPU setup, network plugins, logging.

## shim (hard)
What does a container shim (`conmon`, `containerd-shim`) do?
---
It stays as the container's parent after the engine exits: holds its stdio and
logs, reports the exit code, so the engine can restart or upgrade without
killing containers.
