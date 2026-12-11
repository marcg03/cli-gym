Write `/root/box.sh`, which runs its arguments (`"$@"`) with `setpriv` as uid
`nobody` and gid `nogroup`, with no supplementary groups at all.
