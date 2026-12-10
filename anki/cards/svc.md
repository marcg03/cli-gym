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
