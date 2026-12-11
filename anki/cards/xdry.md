# Dry runs across tools

## flags
Dry run in each tool?
---
| Tool | Flag |
|---|---|
| rsync | `-n` (`--dry-run`), with `-v` or `-i` to see the list |
| make | `-n` (`--just-print`) |
| git clean, add, push, mv, rm | `-n` (`--dry-run`) |
| nix store gc, nix-collect-garbage | `--dry-run` |
| nixos-rebuild | `dry-build`, `dry-activate` (subcommands) |
| patch | `--dry-run` |
| apt | `-s` (simulate) |
| find | leave out `-delete` / `-exec`: it just prints |
| sed | leave out `-i`: it prints to stdout |

## no-dry (medium, react)
Which common tools have *no* dry run, and what to do?
---
rm, mv, cp, chmod, chown, ln, systemctl. Preview the targets first (`ls`,
`find ... -print`), or use `-i` (ask each time) or `-v` (report as it goes),
or put `echo` in front: `echo rm -- *.tmp`.

## xargs (medium)
`xargs -t` vs `xargs -p`?
---
`-t` prints each command before running it (a trace, not a dry run). `-p` asks
before each one. For a true preview, `xargs echo cmd` or put `echo` in front of
the command.

## rebuild (hard)
`nixos-rebuild dry-build` vs `dry-activate` vs `build`?
---
`dry-build` shows what would be built or downloaded, without doing it.
`build` builds into `./result` without switching. `dry-activate` builds, then
shows which services the switch would restart, without switching.
