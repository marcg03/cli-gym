# User namespaces

## uid-map
What does a line `0 100000 65536` in `/proc/PID/uid_map` mean?
---
Inside uids 0 to 65535 are uids 100000 to 165535 outside: inside, outside,
count. `gid_map` works the same for groups.

## unmapped (medium)
How does a uid that isn't in the map show up inside a user namespace?
---
As the overflow uid, 65534 (`nobody`), from `/proc/sys/kernel/overflowuid`.
Files owned by it can't be chowned from inside.

## who-writes (hard)
Who may write a user namespace's `uid_map`, and how often?
---
Once, by a process with `CAP_SETUID` over the parent namespace (or the
namespace's creator mapping just its own uid). Unprivileged users map ranges
through the setuid helpers `newuidmap` and `newgidmap`.

## subuid (medium)
What are `/etc/subuid` and `/etc/subgid`?
---
Ranges of ids each user may map in their namespaces (`alice:100000:65536`),
used by `newuidmap` for rootless containers. On NixOS:
`users.users.alice.autoSubUidGidRange = true` or `subUidRanges`.

## setgroups (hard)
Why must `/proc/PID/setgroups` be `deny` before an unprivileged process writes
`gid_map`?
---
Otherwise it could drop supplementary groups with `setgroups()` and escape
"negative" group permissions (files denied to a group). `unshare -r` writes
`deny` for you.

## caps-scope (medium)
Root in a user namespace has every capability. What can it still not do?
---
Anything on objects owned by the parent namespace: load modules, change the
clock, mount most filesystems, read other users' files. It can mount tmpfs or
procfs and configure namespaces it owns.

## attack-surface (medium)
Why do some distros restrict unprivileged user namespaces?
---
They expose kernel code paths (mounting, netfilter, network config) that used
to need root to any user, a steady source of exploits. Ubuntu limits them with
AppArmor; the sysctl `user.max_user_namespaces=0` disables them.

## map-options (medium)
`unshare -r` versus `unshare --map-auto`?
---
`-r` maps only your uid to 0. `--map-auto` maps the first range of your
`/etc/subuid` and `/etc/subgid` entries (through `newuidmap`), giving a full
65536-id namespace like rootless containers.
