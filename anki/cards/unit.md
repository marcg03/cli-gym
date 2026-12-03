# systemd unit files

## sections
What are the three usual sections of a service unit file?
---
`[Unit]` (description and dependencies), `[Service]` (how to run it) and
`[Install]` (what `systemctl enable` does).

## type-service
What is a `.service` unit?
---
A process systemd starts, supervises and stops.

## type-socket
What is a `.socket` unit?
---
A socket systemd listens on itself; traffic on it starts the matching
`.service` (socket activation).

## type-timer
What is a `.timer` unit?
---
A schedule that starts another unit, by default the `.service` with the same
name.

## type-target
What is a `.target` unit?
---
A named group of units and a synchronization point, such as
`multi-user.target`. It runs nothing itself.

## type-mount
What is a `.mount` unit?
---
A filesystem mount point managed by systemd. Entries in `/etc/fstab` become
mount units too.

## type-automount
What is an `.automount` unit?
---
A mount point that mounts its `.mount` unit on first access.

## type-path
What is a `.path` unit?
---
A file or folder watch (inotify) that starts a unit, by default the
`.service` with the same name, when the path appears or changes.

## type-slice
What is a `.slice` unit?
---
A node in the cgroup tree that groups units for resource control, such as
`system.slice` or `user.slice`.

## type-scope
What is a `.scope` unit?
---
A group of processes started by someone else (a login session,
`systemd-run --scope`) that systemd tracks but did not start.

## type-device
What is a `.device` unit?
---
A kernel device that udev tagged for systemd, such as `dev-sda1.device`,
so other units can depend on it.

## type-swap
What is a `.swap` unit?
---
A swap device or file that systemd activates, from `/etc/fstab` or its own
unit file.

## exec-start
Which directive gives the command a service runs?
---
`ExecStart=`. `ExecStartPre=` and `ExecStartPost=` run before and after it,
`ExecStop=` and `ExecReload=` for stop and reload.

## no-shell (react)
Why does `ExecStart=/bin/app > /tmp/log` not redirect anything?
---
`ExecStart=` is not run by a shell: `>` and the file name become plain
arguments. Use `StandardOutput=` or `ExecStart=/bin/sh -c '...'`.

## percent (medium, react)
Why is `ExecStart=/bin/date +%H` broken?
---
`%` starts a specifier in unit files (`%H` is the hostname). Write `%%` for a
literal percent sign.

## var-braces (medium)
In `ExecStart=`, what is the difference between `$OPTS` and `${OPTS}`?
---
`$OPTS` is split at whitespace into several arguments; `${OPTS}` stays one
argument.

## exec-prefix-dash (medium)
What does the `-` in `ExecStartPre=-/bin/cleanup` do?
---
A failing exit code of that command is ignored instead of failing the start.

## exec-prefix-plus (hard)
What does the `+` in `ExecStartPre=+/bin/setup` do?
---
Runs that command with full privileges, ignoring `User=` and the sandboxing
settings.

## environment
How do you give a service an environment variable?
---
`Environment=NAME=value` in `[Service]`, or `EnvironmentFile=/path` with
`NAME=value` lines. A service never sees your shell's variables.

## environment-file-dash (medium)
What does the `-` in `EnvironmentFile=-/etc/default/app` mean?
---
A missing file is fine; without `-`, the start fails.

## user
How do you run a service as another user?
---
`User=name` (and optionally `Group=`) in `[Service]`.

## dynamic-user (medium)
What does `DynamicUser=yes` do?
---
Runs the service as a user created on the fly for it, with a fresh UID, so it
needs no account in `/etc/passwd`.

## working-directory
Which directive sets a service's current folder?
---
`WorkingDirectory=`. Without it, a system service starts in `/`.

## state-directory (medium)
What does `StateDirectory=app` do?
---
Creates `/var/lib/app`, owned by the service's user, before start.
`RuntimeDirectory=` does the same under `/run`, `LogsDirectory=` under
`/var/log`.

## type-simple
Service `Type=simple`: when does systemd consider it started?
---
Right after forking the main process, before it has even run. It is the
default when `ExecStart=` is set.

## type-exec (medium)
How does `Type=exec` differ from `Type=simple`?
---
`exec` waits until the binary was actually executed, so a missing or
non-executable binary fails the start instead of failing later.

## type-forking (medium)
Service `Type=forking`: when is it started?
---
When the process it started exits, leaving a daemon child behind, like a
classic Unix daemon. Set `PIDFile=` so systemd finds the child.

## type-oneshot
Service `Type=oneshot`: when is it started?
---
When its main process has finished. It suits one-time jobs, and it may have
several `ExecStart=` lines, run in order.

## type-notify (medium)
Service `Type=notify`: when is it started?
---
When the program itself sends `READY=1` with `sd_notify()`.

## type-dbus (hard)
Service `Type=dbus`: when is it started?
---
When the name given in `BusName=` appears on the D-Bus.

## type-idle (hard)
What does `Type=idle` change?
---
Like `simple`, but the start is delayed until other jobs are done (up to 5
seconds), to keep console output clean.

## remain-after-exit
What does `RemainAfterExit=yes` do?
---
The unit stays `active (exited)` after its process ends, instead of going
`inactive`. Common for oneshot setup jobs.

## main-pid-oneshot (medium, react)
Why does `systemctl show -p MainPID --value` print 0 for an `active (exited)` oneshot?
---
`MainPID` is the main process running *now*; it has exited. The unit is only
active because of `RemainAfterExit=yes`. `ExecMainPID` keeps the PID it had.

## exec-main-pid (medium)
`MainPID` versus `ExecMainPID` in `systemctl show`?
---
`MainPID`: the main process running now (0 if none). `ExecMainPID`: the last
main process started, kept after it exits, with `ExecMainStatus` and
`ExecMainCode` for how it ended.

## restart-default
What is the default of `Restart=`?
---
`no`: a service that dies stays dead.

## restart-on-failure
When does `Restart=on-failure` restart a service?
---
On a non-zero exit code, a killing signal, a timeout or a watchdog timeout;
not after a clean exit.

## restart-always
When does `Restart=always` restart a service?
---
Whenever its process ends, even with exit code 0. A manual `systemctl stop`
still stops it for good.

## restart-sec (medium)
How long does systemd wait before an automatic restart?
---
`RestartSec=`, 100 ms by default.

## start-limit (medium, react)
A crashing service with `Restart=always` stops being restarted and shows `start-limit-hit`. Why?
---
More than `StartLimitBurst=` starts (5) within `StartLimitIntervalSec=`
(10 s). Both are set in `[Unit]`. `systemctl reset-failed` clears it.

## timeout-stop (medium)
How does systemd stop a service?
---
`ExecStop=` if set, then SIGTERM to every process in its cgroup, then SIGKILL
after `TimeoutStopSec=` (90 s by default).

## kill-mode (hard)
What does `KillMode=` decide, and what is its default?
---
Which processes get the stop signal. Default `control-group`: every process
in the unit's cgroup. `mixed` sends SIGTERM to the main process only and
SIGKILL to all.

## stdout
Where does a service's standard output go by default?
---
To the journal (`StandardOutput=journal`), so `journalctl -u name` shows it.

## wants
`Wants=other.service`: what happens?
---
Starting this unit also starts `other`. If `other` fails, this unit starts
anyway. The weak, recommended dependency.

## requires
`Requires=other.service`: what happens?
---
Starting this unit starts `other`; if `other` fails to start (with
`After=other`), this unit fails. Stopping or restarting `other` stops or
restarts this unit too.

## requires-without-after (medium, react)
A unit has `Requires=db.service` but starts before the database is up. Why?
---
`Requires=` doesn't order anything: both start at the same time. Add
`After=db.service`.

## after
What does `After=other.service` do?
---
Orders only: if both are starting, this one waits until `other` has started.
It never starts `other` by itself.

## before
What is `Before=`?
---
The inverse of `After=`: `A Before=B` equals `B After=A`. On shutdown the
order is reversed.

## binds-to (medium)
How does `BindsTo=` differ from `Requires=`?
---
This unit also stops whenever the other unit stops for any reason, such as a
device being unplugged.

## part-of (medium)
What does `PartOf=main.service` do?
---
Stopping or restarting `main` also stops or restarts this unit. Only one way,
and it never starts anything.

## requisite (hard)
What does `Requisite=other.service` do?
---
`other` must already be active; this unit fails at once instead of starting
it.

## conflicts (medium)
What does `Conflicts=other.service` do?
---
Starting this unit stops `other`, and the other way round.

## condition-vs-assert (medium)
`ConditionPathExists=` versus `AssertPathExists=`?
---
A failed condition skips the unit quietly (not an error); a failed assert
makes the start fail.

## default-dependencies (hard)
What does `DefaultDependencies=no` turn off?
---
The implicit dependencies, such as ordering after `sysinit.target` and
stopping at shutdown. Needed for units that run very early or very late.

## install-section
When is the `[Install]` section used?
---
Only by `systemctl enable` and `disable`. It has no effect when the unit runs.

## wanted-by
What does `systemctl enable` do with `WantedBy=multi-user.target`?
---
Creates a symlink in `/etc/systemd/system/multi-user.target.wants/`, so the
target pulls the unit in at boot.

## alias-also (hard)
`Alias=` and `Also=` in `[Install]`?
---
`Alias=` makes enable create another name for the unit; `Also=` enables or
disables other units together with this one.

## search-path (medium)
Where does systemd look for system unit files, and which wins?
---
`/etc/systemd/system` (admin) beats `/run/systemd/system` (runtime) beats
`/usr/lib/systemd/system` (packages). NixOS links `/etc/systemd/system` into
the store.

## user-search-path (medium)
Where do user units go?
---
`~/.config/systemd/user/` for your own; `/etc/systemd/user/` for every user.
Manage them with `systemctl --user`.

## drop-in
What is a drop-in?
---
A file `name.service.d/*.conf` that adds or overrides settings without
editing the unit. `systemctl edit name` creates one.

## drop-in-order (medium)
In what order are drop-ins applied?
---
All `*.conf` files of the unit, from every unit folder, sorted by file name;
a later file overrides an earlier one. A file in `/etc` hides one of the same
name in `/run` or `/usr/lib`.

## drop-in-reset (medium, react)
A drop-in sets `ExecStart=/bin/new` and the unit fails with "more than one ExecStart". Why?
---
List settings add up. Clear the list first with an empty line:
`ExecStart=`, then `ExecStart=/bin/new`.

## edit-full (medium)
`systemctl edit name` versus `systemctl edit --full name`?
---
The first writes a drop-in; `--full` copies the whole unit to
`/etc/systemd/system` and edits the copy, which then hides the original.

## template
What is a template unit?
---
A unit named `name@.service`. `name@foo.service` is an instance of it, with
`foo` filled in wherever the template says `%i`.

## specifier-i (medium)
`%i` versus `%I` in a template?
---
`%i` is the instance as written in the unit name (escaped); `%I` is unescaped,
for example `/` instead of `-`.

## specifiers (medium)
What do `%n`, `%N` and `%h` expand to?
---
`%n` the full unit name, `%N` the name without its suffix, `%h` the home of the
user the unit runs as.

## systemd-escape (medium)
How do you turn a path or string into a unit name?
---
`systemd-escape`: `-p` for paths (`/` becomes `-`, a real `-` becomes
`\x2d`), `--suffix=mount`, and `-u` to undo it.

## mount-name (medium, react)
A mount unit for `/var/lib/data` is called `data.mount` and is refused. What must it be called?
---
`var-lib-data.mount`: the name must be the escaped mount path
(`systemd-escape -p --suffix=mount /var/lib/data`).

## automount-fstab (hard)
How do you make an `/etc/fstab` entry mount on first access?
---
Add `x-systemd.automount` to its options; systemd then creates an automount
unit for it.

## socket-accept (hard)
`Accept=no` versus `Accept=yes` in a socket unit?
---
`no` (default): one `name.service` gets the listening socket and handles every
connection. `yes`: systemd accepts each connection and starts a
`name@.service` instance for it.

## socket-fds (hard)
How does a socket-activated service receive its socket?
---
As file descriptor 3 onward, with `$LISTEN_FDS` saying how many
(`sd_listen_fds()`).

## path-directives (hard)
`PathChanged=` versus `PathModified=` in a path unit?
---
`PathChanged=` fires when a file written to is closed; `PathModified=` fires on
every write. `PathExists=` fires when the path exists.

## memory-max (medium)
`MemoryHigh=` versus `MemoryMax=`?
---
`MemoryHigh=` throttles and reclaims memory above the value; `MemoryMax=` is
the hard limit, beyond which the OOM killer kills inside the unit.

## cpu-quota (medium)
What does `CPUQuota=50%` mean?
---
The unit gets at most half of one CPU's time; `200%` is two CPUs.

## tasks-max (hard)
What does `TasksMax=` limit?
---
The number of processes and threads in the unit's cgroup (a fork bomb guard).

## protect-system (hard)
`ProtectSystem=` values `true`, `full` and `strict`?
---
`true`: `/usr` and `/boot` read-only. `full`: `/etc` too. `strict`: the whole
filesystem read-only except `/dev`, `/proc`, `/sys`; allow paths with
`ReadWritePaths=`.

## private-tmp (medium)
What does `PrivateTmp=yes` do?
---
Gives the service its own empty `/tmp` and `/var/tmp`, invisible to others.

## no-new-privileges (hard)
What does `NoNewPrivileges=yes` prevent?
---
The service and its children gaining privileges through setuid binaries or
file capabilities.

## protect-home (hard)
What does `ProtectHome=yes` do?
---
Makes `/home`, `/root` and `/run/user` inaccessible to the service.
