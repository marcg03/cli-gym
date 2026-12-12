# Answer: Find why an added user vanished

```sh
grep -o '/nix/store/[^ ]*users-groups.json' /run/current-system/activate
jq .mutableUsers /nix/store/...-users-groups.json     # false
echo 'users.mutableUsers = false' > out.txt
```

- NixOS activation regenerates `/etc/passwd`, `/etc/shadow` and `/etc/group`
  from `users.users`. With `users.mutableUsers = false` it keeps only declared
  accounts, so imperative ones vanish. Their homes stay with a bare uid.
- With `true` (the default) it merges in existing accounts. Either way it
  rewrites `/etc/subuid` and `/etc/subgid` from declared users only.
- Userspace from start to end: the kernel never knew carol. Declare her in
  `users.users.carol` instead.

**Remember:** `mutableUsers = false`: `useradd` lasts until the next activation.
