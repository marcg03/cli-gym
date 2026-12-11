# Headers and legends across tools

## drop-header
Drop the header line in ps, lvs, systemctl, lsblk, findmnt, ss, df?
---
| Tool | Flag |
|---|---|
| `ps` | `--no-headers` (or `h`), or `-o pid=,comm=` (empty names) |
| `lvs`, `vgs`, `pvs` | `--noheadings` |
| `systemctl list-units` | `--no-legend` (also drops the footer) |
| `lsblk`, `findmnt` | `-n` (`--noheadings`) |
| `ss` | `-H` (`--no-header`) |
| `df`, `free` | none: `tail -n +2` or `awk 'NR > 1'` |

## add-header
Which tools print *no* header unless asked?
---
sqlite3 in `list` and `csv` mode (`-header` or `.headers on`), `who` (`-H`),
`column -t` (`-N names`), `cut`, `awk`. `jq`, `git` and `find` have no headers
at all.

## legend (medium)
What else besides the header do `systemctl list-units` and `journalctl` add?
---
systemctl adds a legend and a "N loaded units listed" footer: `--no-legend`
removes both. journalctl adds `-- Boot ... --` separators and hint lines:
`-q` (`--quiet`) hides them. `lvs` has no footer.

## ps-equals (medium)
What does `ps -o pid=` do, and `ps -o pid=PID`?
---
`-o name=` renames a column; an empty name for *every* column drops the header
line. `ps -o pid= -p 1` prints just the number. `ps -o pid=PROCESS` sets a
custom header text.

## columns-unaligned (hard)
Remove alignment padding as well as the header, for scripts?
---
`lvs --noheadings --separator ,` (still leading spaces: `--nosuffix
--units b` for numbers), `lsblk -nr` (raw, one space), `findmnt -nr`,
`systemctl --no-legend --plain`, `nmcli -t` (terse, `:`-separated), `ps -o
pid=,comm=` (still padded: `awk '{$1=$1}1'`).
