# systemd slices

## what
What is a slice for?
---
Grouping units, so that they share limits and a share of the machine. It runs
nothing itself: processes live in the services and scopes inside it. To the
kernel, a slice is just a cgroup with child groups.

## three-units
Slice, service, scope: which one holds processes, and who starts them?
---
- Service: processes that systemd started.
- Scope: processes that something else started (a login, a container runtime)
  and handed to systemd to track.
- Slice: no processes, only services, scopes and other slices.

## defaults
Which slice does a unit go to if it doesn't say?
---
System services go to `system.slice`, a login to `user-UID.slice` inside
`user.slice`, containers and VMs to `machine.slice`. `Slice=` changes it
for a service.

## user-tree (medium)
What is inside `user-1000.slice`?
---
One `session-N.scope` per login, and `user@1000.service`: the user's own
systemd, with that user's services below it. A limit on `user-1000.slice`
covers all of it.

## instances (medium)
Which slice do the instances of a template such as `worker@1.service` run in?
---
`system-worker.slice`, inside `system.slice`: systemd makes one slice per
template, so one limit there covers all its instances.

## apply (medium, react)
You changed `MemoryMax=` and `Slice=` in a service's file and ran
`systemctl daemon-reload`. What applies without a restart?
---
`MemoryMax=`: systemd writes it to the running cgroup. `Slice=` waits for the
restart, since the service's group stays where it was created.
