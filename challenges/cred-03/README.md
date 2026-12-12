# Answer: Drop root for good

```python
os.setgroups([])
os.setgid(100)       # before setuid: afterwards you may no longer change it
os.setuid(1000)
```

- Kernel: each process has a real, effective and saved uid (and gid).
  `seteuid(1000)` changes only the effective one and keeps saved = 0, so the
  process may `seteuid(0)` again: a temporary drop. `setuid()` called with
  privilege sets all three, so there is no way back.
- Same for groups: `setegid` keeps saved gid 0. And `setgroups([])` must come
  first, while still root, or root's supplementary groups stay.
- `os.getresuid()` shows all three.

**Remember:** `seteuid` = temporary, `setuid` as root = for good
(setgroups, setgid, setuid).
