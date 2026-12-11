# firejail

## what
What is firejail?
---
A setuid-root sandbox for desktop programs: namespaces, seccomp, capabilities,
and filesystem rules taken from a profile per program in `/etc/firejail`.

## setuid-risk (medium)
What is the main criticism of firejail's design?
---
It is a large setuid-root program parsing user input (options, profiles), so
its own bugs have given local root several times. bwrap keeps the privileged
part small instead.

## profiles
Where does firejail find a program's profile?
---
`~/.config/firejail/NAME.profile`, then `/etc/firejail/NAME.profile`, for the
program NAME; `default.profile` otherwise. `--profile=FILE` picks one,
`--noprofile` uses none.

## profile-syntax (medium)
What is in a firejail profile?
---
Command-line options without `--`, one per line (`net none`, `private-tmp`,
`blacklist ${HOME}/.ssh`), plus `include other.profile` and `ignore OPTION`.

## blacklist-whitelist (medium)
`--blacklist=` versus `--whitelist=`?
---
`--blacklist=PATH` hides one path, a deny list. `--whitelist=PATH` makes the
folder it's in (home, `/tmp`, `/opt`...) show only the listed paths, an allow
list.

## private-etc (hard)
What does `--private-etc=passwd,group,hostname` do?
---
Builds a temporary `/etc` holding only copies of the listed files.

## firecfg (medium)
What does `firecfg` do?
---
Creates symlinks in `/usr/local/bin` that point to firejail for every
installed program with a profile, so launching `firefox` runs it sandboxed.
On NixOS, `programs.firejail.wrappedBinaries` does that.

## list-join
How do you see and enter running firejail sandboxes?
---
`firejail --list` (or `--tree`) shows them; `--join=NAME|PID` runs a command
inside one; `--shutdown=NAME` stops one. `--name=` names it at start.
