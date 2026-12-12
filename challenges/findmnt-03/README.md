# Answer: Check whether a mount is read-only

```sh
findmnt -n -o OPTIONS /nix/store > out.txt
```

- `ro`/`rw`, `noexec`, `nosuid`, `nodev` explain `Read-only file system` and
  `Permission denied` on scripts that look fine.

**Remember:** mount options: `ro`, `noexec`, `nosuid`.
