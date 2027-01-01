# systemd-run

## service-vs-scope (medium)
`systemd-run cmd` versus `systemd-run --scope cmd`?
---
Without `--scope`, systemd starts `cmd` as a transient service, with the whole
unit sandbox available. With it, `systemd-run` itself moves into a new cgroup
and turns into `cmd`, a child of your shell: resource limits work, sandboxing
doesn't.

## pipe-wait
What do `--wait`, `--pipe` and `-P` do?
---
`--wait` blocks until the service ends and returns its status; `--pipe`
connects its stdin, stdout and stderr to yours; `-P` is both.

## pty (medium)
What do `--pty` and `--shell` do?
---
`--pty` runs the service on a new pseudo terminal attached to yours (for
interactive programs). `--shell` (`-S`) starts your shell that way, in the
current folder: an interactive sandboxed shell with any `-p` settings.

## environment (medium, react)
Why does a command run with `systemd-run` miss variables from your shell?
---
Services start with systemd's environment, not the caller's. `-E NAME=VALUE`
sets one, `-E NAME` copies one from yours, `--same-dir` keeps the folder.

## collect (medium)
What does `--collect` (`-G`) do?
---
Unloads the transient unit when it ends, even if it failed; otherwise a failed
unit stays until `systemctl reset-failed`.

## run0 (medium)
What is `run0`?
---
systemd's `sudo` replacement (v256+): it asks polkit, then starts the command
as a transient service through the service manager, so no setuid binary is
involved; it accepts `--property=` sandbox settings too.
