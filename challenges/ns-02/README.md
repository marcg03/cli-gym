# Answer: Run a program in its own network

```sh
unshare -n sleep 1000 &
unshare -n ip link        # inside one: only a lo, down
readlink /proc/$!/ns/net  # net:[4026532...]: differs from yours
```

- `unshare` starts a program in new namespaces: `-n` network, `-m` mounts,
  `-p --fork` PIDs, `-u` hostname, `-U` user, `-i` IPC. Containers are these plus
  cgroups.
- `ip netns add name` makes named network namespaces that last.

**Remember:** `unshare -n command`.
