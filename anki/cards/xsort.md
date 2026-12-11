# Sorting across tools

## flags
Sort the output in ps, ls, git, lsblk, lvs, du, df?
---
| Tool | Flag |
|---|---|
| `ps` | `--sort=-%mem` (`-` = descending) |
| `ls` | `-t` time, `-S` size, `-v` version, `-X` extension, `-r` reverse |
| `git branch`, `tag`, `for-each-ref` | `--sort=-committerdate`, `--sort=version:refname` |
| `lsblk` | `--sort SIZE` |
| `lvs` | `-O lv_size` (`-O -lv_size` descending) |
| `du`, `df`, `find`, `fd`, `systemctl` | none: pipe to `sort` (`sort -h` for sizes) |
| `journalctl` | `-r` newest first |

## descending (medium)
"Descending" in sort, ps, git, lvs, ls?
---
`sort -r`, `ps --sort=-field`, `git --sort=-field`, `lvs -O -field`, `ls -r`
(which *reverses* ls's own order: `ls -t` is already newest first, so `ls -tr`
is oldest first). `journalctl -r`, `git log --reverse`.

## version-sort
Natural version order (2 before 10) in sort, ls, git?
---
`sort -V`, `ls -v`, `git tag --sort=version:refname` (`v:refname`). Plain text
order puts `v1.10` before `v1.2`.

## human-sizes (medium)
Sort `du -h` output by size?
---
`du -h | sort -h`: `-h` in sort reads `K M G` suffixes. `sort -n` would put
`2G` before `10K`. `ls -S` and `ps --sort` sort on the raw numbers already.

## unsorted (medium, react)
Which tools don't sort their output?
---
find, fd (parallel, order changes between runs), `rg` (parallel too; `--sort
path` sorts, slower), `du` (directory order), `ls -U`, `xargs -P`.
Sort before comparing outputs or writing tests.
