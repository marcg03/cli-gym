# Answer: Read a mount as shell variables

```sh
findmnt -P -o SOURCE,FSTYPE /media/archive > out.txt
# SOURCE="/dev/vdb" FSTYPE="ext4"
eval "$(findmnt -P -o SOURCE,FSTYPE /media/archive)"; echo "$SOURCE"
```

- `-P` prints pairs a shell can `eval`. Columns like `USE%` become `USE_PCT`
  so the names stay valid.

**Remember:** `findmnt -P` then `eval`.
