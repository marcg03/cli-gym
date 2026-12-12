# Answer: Find where a device is mounted

```sh
findmnt -rn -S /dev/vdb -o TARGET > out.txt
findmnt -S /dev/vdb           # every mount of vdb
findmnt -S LABEL=archive      # by label or UUID= too
findmnt /dev/vdb              # a device given alone works the same
```

- `-S` is the source, `-T` the target. A device can be mounted many times,
  and every bind mount from it counts too.

**Remember:** `findmnt -S dev`.
