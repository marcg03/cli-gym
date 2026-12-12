# Answer: List mounts that don't propagate

```sh
findmnt -rn -o TARGET,PROPAGATION | awk '$2 != "shared" { print $1 }' > out.txt
```

- Each mount is `shared` (mounts under it reach its peers), `slave` (it gets
  its master's mounts but sends none), `private` (neither) or `unbindable`
  (private, and can't be bind-mounted). systemd makes everything shared at
  boot.
- `findmnt -o +PROPAGATION`, or the `shared:N` and `master:N` fields of
  `/proc/self/mountinfo`.

**Remember:** `findmnt -o TARGET,PROPAGATION`.
