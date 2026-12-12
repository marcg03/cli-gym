# Answer: Make a disk read-only

```sh
blockdev --setro /dev/vda      # --setrw to undo
blockdev --getro /dev/vda      # 1
lsblk -o NAME,RO
```

- The first step before examining a disk you must not change (a failing disk, a
  forensic copy). Mounting `ro` is not enough: some filesystems replay their journal.
- `blockdev` also shows sizes (`--getsize64`), sector sizes (`--getss`) and flushes
  buffers (`--flushbufs`).

**Remember:** `blockdev --setro dev`.
