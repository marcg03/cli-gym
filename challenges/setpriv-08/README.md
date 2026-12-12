# Answer: Drop root's groups too

```sh
/root/as-alice id                      # uid=1000(alice) gid=0(root) groups=0(root)
# in /root/as-alice:
exec setpriv --reuid=alice --regid=users --init-groups -- "$@"
```

- Kernel: uid, gid and the supplementary groups are separate fields of a
  process's credentials. `setuid()` changes only the uids, so the process
  keeps root's gid 0 and group list, and the group bits of `root:root 640`
  files let it in.
- Userspace: switching user properly is three calls, in this order:
  `setgroups()`, `setgid()`, `setuid()`. `su`, `runuser` and `login` do all
  three; with `setpriv` you ask for each. `--init-groups` reads alice's groups
  from `/etc/group` (here `devs`).

**Remember:** `setpriv --reuid` alone keeps root's groups: add `--regid` and
`--init-groups`.
