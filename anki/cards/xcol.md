# Choosing columns across tools

## flags
Pick output columns in ps, lsblk, findmnt, lvs, df, systemctl, nmcli?
---
| Tool | Flag | Example |
|---|---|---|
| `ps` | `-o` | `ps -eo pid,comm,%mem` |
| `lsblk` | `-o` | `lsblk -o NAME,SIZE,MOUNTPOINTS` |
| `findmnt` | `-o` | `findmnt -o TARGET,FSTYPE` |
| `lvs` | `-o` (`+` adds) | `lvs -o +devices` |
| `df` | `--output=` | `df --output=target,pcent` |
| `systemctl show` | `-p` | `systemctl show -p MainPID --value sshd` |
| `nmcli` | `-f` | `nmcli -f NAME,DEVICE con` |
| `journalctl` | `--output-fields=` | with `-o json` or `verbose` |

## formats
Format strings for one-line records in stat, find, date, git, ps?
---
`stat -c '%n %s %y'`, `find -printf '%p %s %TY-%Tm-%Td\n'`, `date
+'%F %T'`, `git log --format='%h %an %s'`, `git for-each-ref
--format='%(refname:short)'`, `docker --format '{{.Name}}'`. Each has its
own letters: `%s` is size in stat and find, epoch seconds in date, subject in
git.

## list-fields (medium)
Find out which columns a tool can show?
---
`ps L` (format specifiers), `lsblk --help`
(bottom), `findmnt --help`, `lvs -o help`, `df --help` (`--output` list),
`systemctl show unit` (all properties), `man stat` (FORMAT section), `man
git-log` (PRETTY FORMATS).

## value-only (medium)
Print a value only, no `Key=` or header?
---
`systemctl show -p MainPID --value u`, `ps -o pid= -p 1`, `lsblk -no SIZE
/dev/sda`, `findmnt -no SOURCE /`, `stat -c %s f`, `git log -1 --format=%h`,
`lvs --noheadings -o lv_size vg/lv`, `nmcli -g IP4.ADDRESS dev show eth0`
(`-g` = terse values).
