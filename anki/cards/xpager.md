# Pagers across tools

## which-page
Which tools open a pager on their own, and when not?
---
git (log, diff, show, branch...), systemctl and journalctl, man, and some nix
commands such as `nix log`. All of them skip the
pager when stdout isn't a terminal, so a pipe or redirect never pages.

## turn-off
Turn the pager off for one command?
---
| Tool | Flag | Variable |
|---|---|---|
| git | `git --no-pager log`, `git -P log` | `GIT_PAGER=cat`, `core.pager` |
| systemctl, journalctl, loginctl... | `--no-pager` | `SYSTEMD_PAGER=` (empty) or `cat` |
| man | `man -P cat ls` | `MANPAGER`, then `PAGER` |
| nix (`nix log`...) | none | `NIX_PAGER=cat`, then `PAGER` |

Piping into anything (`| cat`, `| grep`) also turns them off.

## order (medium)
Which variable wins: `GIT_PAGER`, `core.pager`, `PAGER`?
---
git: `GIT_PAGER`, then `core.pager`, then `PAGER`, then `less`. systemd:
`SYSTEMD_PAGER`, then `PAGER`, then `less`. man: `MANPAGER`, then `PAGER`.
An empty `SYSTEMD_PAGER=` or `PAGER=cat` means no pager.

## less-flags (medium)
Why do git and systemd output look right in less (colors, short output exits)?
---
They set `LESS` when you haven't: git uses `FRX`, systemd `FRSXMK`
(`SYSTEMD_LESS`). `-F` quits when it fits one screen, `-R` shows colors, `-X`
leaves the text on screen, `-S` chops long lines (journalctl), `-K` quits on
Ctrl-C.

## follow-end (medium)
Jump to the end, or follow, in journalctl's pager vs plain less?
---
`journalctl -e` opens at the end (`-n 1000` lines), `-f` follows without a
pager. In less: `G` jumps to the end, `F` (or `less +F`) follows, Ctrl-C stops
following.
