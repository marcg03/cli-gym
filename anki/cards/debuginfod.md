# debuginfod

## debuginfod
What is debuginfod?
---
An HTTP server (elfutils) that hands out debug info, executables and sources
by build ID: `/buildid/<id>/debuginfo`, `/executable`, `/source/<path>`.
Clients (gdb, `debuginfod-find`, perf, valgrind, systemd-coredump) read the
server list from `DEBUGINFOD_URLS` and cache downloads in
`~/.cache/debuginfod_client`. Fedora, Debian, Ubuntu, Arch run public ones.

## debuginfod-gdb (medium, react)
`DEBUGINFOD_URLS` is set, yet gdb downloads nothing?
---
gdb asks "Enable debuginfod for this session?" first; in batch mode or
without a terminal the answer is no. Set it before loading files:
`gdb -iex 'set debuginfod enabled on' ...`, or put the line in `~/.gdbinit`.

## debuginfod-find (medium)
What does `debuginfod-find` do?
---
Fetches one file from the servers in `DEBUGINFOD_URLS` into the cache and
prints its path: `debuginfod-find debuginfo <build-id or binary>`,
`executable <id>`, `source <id> /path/file.c`. For tools that don't speak
debuginfod themselves.

## nix-debuginfod (hard)
Does NixOS have debuginfod?
---
Not from the official binary cache by default. Packages built with
`separateDebugInfo = true` have a `debug` output; `environment.enableDebugInfo
= true` installs those for system packages, and `services.nixseparatedebuginfod2`
runs a local debuginfod that fetches `debug` outputs from the binary cache on
demand.
