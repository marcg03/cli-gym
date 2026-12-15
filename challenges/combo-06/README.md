# Answer: Archive only what changed since the last backup

```sh
find data -type f -newer .last-backup -print0 | tar --null -T - -czf incr.tar.gz
```

- `-newer FILE` compares modification times with FILE's: touch the stamp after each backup and the next run picks up only what changed.
- `-type f` matters: a folder whose contents changed is newer too, and tar adds a folder with everything inside it, old files included (`--no-recursion` is the other fix).
- `-T -` (`--files-from`) reads names from stdin; `-print0` with `--null` keeps names with spaces or newlines intact.
- `tar -tzf incr.tar.gz` lists what went in. GNU tar's own `--listed-incremental` does real incremental backups with a snapshot file.
- Modification times are inode data the kernel updates on every write.

**Remember:** `find ... -type f -newer STAMP -print0 | tar --null -T - -czf out.tar.gz`: find picks the files, tar reads the list from stdin.
