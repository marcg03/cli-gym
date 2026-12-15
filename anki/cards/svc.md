# systemctl

## start-vs-enable
`systemctl start` versus `systemctl enable`?
---
`start` runs the unit now; `enable` makes it start at boot (and doesn't start
it now unless you add `--now`).

## status-vs-show
`systemctl status` versus `systemctl show`?
---
`status`: a human summary with the last log lines. `show`: every property as
`Name=value`, for scripts; `-p Name --value` prints one value.

## active-states
What does the second word of `Active:` in `systemctl status` tell you, such as `active (running)`?
---
The sub-state: `running` (a process runs), `exited` (finished but kept active),
`waiting` (a timer or path waiting), `listening` (a socket), `mounted`,
`plugged`, `dead`.

## failed-state
When is a unit `failed`?
---
When its process exited with an error, was killed, timed out, or the start
limit was hit. It stays failed until restarted or `systemctl reset-failed`.

## load-states (medium)
What do the load states `not-found`, `masked` and `bad-setting` mean?
---
No unit file exists; the unit is linked to `/dev/null`; the file has an
invalid setting (read the journal for which).

## enable-states (medium)
What does `static` mean in `systemctl is-enabled`?
---
The unit has no `[Install]` section: it can't be enabled, only started
directly or pulled in by another unit.

## exit-codes (medium)
What exit codes do `systemctl is-active` and `status` return?
---
`is-active`: 0 if active, non-zero otherwise. `status`: 0 running, 3 not
running, 4 no such unit. Use them in scripts instead of parsing text.

## mask
What does `systemctl mask` do?
---
Links the unit to `/dev/null`, so nothing can start it, not even by hand or as
a dependency.

## restart-vs-reload
`restart` versus `reload`?
---
`restart` stops and starts the process (new PID); `reload` runs `ExecReload=`
so the process rereads its config and keeps its PID.

## reload-or-restart (medium)
What does `systemctl reload-or-restart` do?
---
Reloads if the unit supports it (has `ExecReload=`), restarts otherwise.
`try-restart` restarts only if it is already running.

## daemon-reload (react)
You edited a unit file but `systemctl restart` still uses the old settings. Why?
---
systemd hasn't reread the file: run `systemctl daemon-reload` first.

## daemon-reexec (hard)
`daemon-reload` versus `daemon-reexec`?
---
`daemon-reload` rereads unit files; `daemon-reexec` restarts the systemd
binary itself (after an upgrade of systemd), keeping state.

## list-units-vs-files (medium)
`systemctl list-units` versus `list-unit-files`?
---
`list-units`: units loaded in memory and their state (add `--all` for inactive
ones). `list-unit-files`: installed unit files and whether they are enabled.

## cat
What does `systemctl cat name` show?
---
The unit file and all its drop-ins, each with its path.

## isolate (hard)
What does `systemctl isolate rescue.target` do?
---
Starts that target and stops every unit it doesn't need, like switching
runlevel. Only targets with `AllowIsolate=yes`.

## targets-runlevels (medium)
Which targets match the old runlevels 1, 3 and 5?
---
`rescue.target`, `multi-user.target` and `graphical.target`.
`default.target` is a link to the one to boot into.

## user-manager
What is `systemctl --user`?
---
Your own service manager, started at your login, with units from
`~/.config/systemd/user`.

## linger (medium, react)
Your user service stops when you log out and doesn't start at boot. What fixes it?
---
`loginctl enable-linger user`: the user's service manager then starts at boot
and keeps running without a login.

## kill-vs-stop (medium)
`systemctl kill` versus `systemctl stop`?
---
`kill` only sends a signal (`-s SIGNAL`, all processes by default); the unit
may keep running. `stop` runs the full stop logic.

## n-restarts (medium)
How do you see how often a service was restarted automatically?
---
`systemctl show -p NRestarts --value name`.

## reset-failed (medium)
What does `systemctl reset-failed` do?
---
Clears the `failed` state and the start-limit counter, so the unit can be
started again and leaves `systemctl --failed`.

## list-columns
In `systemctl list-units`, what are LOAD, ACTIVE and SUB?
---
LOAD: was the unit file loaded (`loaded`, `not-found`, `masked`...).
ACTIVE: the high-level state (`active`, `inactive`, `failed`, `activating`,
`deactivating`, `reloading`). SUB: the low-level state, by unit type
(`running`, `exited`, `dead`, `listening`, `mounted`...).

## status-output
How do you read `systemctl status UNIT`?
---
`Loaded:` unit file path, enabled state and vendor preset (drop-ins listed
below it). `Active:` state, sub-state and since when. `Main PID`, `Tasks`,
`Memory`, `CPU`, then the `CGroup` tree with every process, then the last
10 journal lines (`-n 30` for more, `-l` for full lines). `status PID`
finds the unit a process belongs to.

## try-restart
`restart` vs `try-restart`?
---
`restart` stops and starts, starting the unit even if it was stopped.
`try-restart` (`condrestart`) only restarts units that are running, so a
stopped service stays stopped. `try-reload-or-restart` combines it with a
reload where supported.

## edit-cmd
What does `systemctl edit UNIT` do?
---
Opens an editor on a new drop-in, `/etc/systemd/system/UNIT.d/override.conf`,
then runs daemon-reload when you save. `--full` edits a full copy of the
unit in /etc instead, `--runtime` writes under /run (gone at reboot),
`--drop-in=NAME` picks the file name. Restart the unit to apply it.

## revert
What does `systemctl revert UNIT` undo?
---
All local changes: drop-ins in /etc and /run, a copy in /etc overriding the
vendor unit (in /usr or, on NixOS, the store), and a mask. A unit that only
exists in /etc is kept. It reloads systemd; restart the unit afterwards.

## set-property (medium)
How do you change a service's resource limits live?
---
`systemctl set-property worker MemoryMax=200M CPUQuota=50%`: applies to the
running cgroup at once and persists in `/etc/systemd/system.control/`.
`--runtime` puts it in `/run/systemd/system.control/` instead, until reboot.
Only resource-control settings work this way.

## reverse-deps (medium)
How do you find what would go down with a unit?
---
`systemctl list-dependencies --reverse UNIT`: units that require or want
it. Without `--reverse` you get what UNIT pulls in; `--all` expands every
unit, not just targets; `--plain` drops the tree glyphs.

## show-props
How do you read unit properties in scripts?
---
`systemctl show UNIT` dumps every property as `Key=value`. `-p A,B` (or
`-p A -p B`) picks some, `--value` prints only values, `-P A` is short for
`-p A --value`. Names differ from the unit file at times (`ExecMainPID`,
`ActiveEnterTimestamp`, `NRestarts`, `MemoryCurrent`).

## output-flags
Which systemctl options make its output script-friendly?
---
`--no-pager` (or `SYSTEMD_PAGER=`), `--no-legend` (no header or footer),
`--plain` (no tree glyphs, no `●`), `-l`/`--full` (don't cut columns), `-q`
(quiet, for `is-*` tests), `-o json` with some list commands, `--value`
with show.

## is-tests
What do `is-active`, `is-enabled`, `is-failed` print and return?
---
They print the state (`active`, `enabled`, `failed`...) for each unit and
exit 0 only if the answer is yes for all of them (any, for `is-failed`).
`-q` prints nothing: `systemctl is-active -q nginx || alert`.

## jobs (medium)
What are systemd jobs, and what does `--no-block` change?
---
A start or stop request becomes a job in the manager's queue; `systemctl
start` waits until the job finishes (up to the unit's timeout).
`--no-block` queues it and returns at once. `systemctl list-jobs` shows what
is queued: a job stuck there explains a hanging boot or command.

## remote (medium)
How do you run systemctl against another machine or container?
---
`-H user@host` over ssh (systemd must run there), `-M container` for a local
container (nspawn, machinectl), `--user` for your own user manager, and
`--root=DIR` (or `--image`) for offline commands like enable on a mounted
system.

## power
Which systemctl commands change the system state?
---
`poweroff`, `reboot`, `halt`, `suspend`, `hibernate`, `hybrid-sleep`,
`rescue` (single user, mounts kept), `emergency` (minimal, root read-only),
`soft-reboot` (restart userspace, keep the kernel). `reboot --firmware-setup`
reboots into the UEFI setup.

## freeze (hard)
What do `systemctl freeze` and `thaw` do?
---
Freeze every process of a unit through the cgroup freezer (kernel side:
`cgroup.freeze`): they stop running without a signal they could notice,
unlike SIGSTOP. `thaw` lets them continue. Handy to pause a runaway job
while you look at it.

## clean (medium)
What does `systemctl clean UNIT` remove?
---
The directories systemd manages for the unit: `--what=state` (StateDirectory,
under /var/lib), `cache`, `logs`, `runtime`, `configuration`, `fdstore`, or
`all`. The unit must be stopped. A clean slate for a service's data.
