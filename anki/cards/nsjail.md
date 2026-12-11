# nsjail

## what
What is nsjail?
---
Google's process isolation tool: namespaces, cgroups, rlimits and seccomp
(Kafel policies) around one command, built for CTF services, fuzzing and
untrusted code.

## modes
nsjail's modes `-Mo`, `-Ml`, `-Mr`, `-Me`?
---
`ONCE` runs once; `LISTEN_TCP` serves the command on a port, a new jail per
connection (inetd style); `RERUN` runs it again after each exit; `EXECVE`
execs it with no supervisor.

## defaults (medium)
What does nsjail isolate or limit by default?
---
Every namespace including the network, an empty environment, hostname
`NSJAIL`, a read-only root, and rlimits: 1 MB files, 32 open files, 4096 MB
address space, 600 s CPU, a 600 s wall-clock time limit, nice 19.

## time-limit (medium, react)
A job under nsjail always dies after 10 minutes. Why?
---
`--time_limit` (`-t`) defaults to 600 seconds of wall time; `-t 0` disables
it. `--rlimit_cpu` caps CPU time separately (also 600).

## root (medium)
What is a jail's root without `-c`?
---
Empty: only the mounts you add with `-R`, `-B`, `-T` and `-m` exist. `-c DIR`
binds DIR as the root, read-only unless `--rw`.

## execv (medium, react)
`nsjail -Mo -c / -- sh` fails with `execve('sh') failed`. Why?
---
nsjail calls `execv`, which doesn't search `PATH` (and the environment is
empty anyway): give the full path, `/bin/sh`.

## config (medium)
What format do nsjail config files use?
---
Protobuf text, following `config.proto`: `name:`, `mode: ONCE`,
`hostname:`, `envar:`, `mount { src: dst: is_bind: rw: }`, `seccomp_string:`.
`-C FILE` loads one.

## kafel (hard)
What is Kafel?
---
The seccomp policy language nsjail uses: `ALLOW { read, write } DEFAULT KILL`
or named `POLICY p { ... } USE p DEFAULT ...`, compiled to BPF. Actions:
`ALLOW`, `KILL`, `ERRNO(n)`, `TRAP`, `LOG`.
