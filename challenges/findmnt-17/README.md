# Answer: Script the binds from /persist

```sh
dev=$(findmnt -n -o SOURCE /persist)
findmnt -rn -S "$dev" -o TARGET,FSROOT | awk '$2 != "/" { print $1 }'
```

- Look the device up instead of writing `/dev/vdb`: it is a different disk on the
  next machine, or after a reinstall.
- `-S` finds every mount of the device; FSROOT not `/` keeps the binds and drops
  `/persist` itself.

**Remember:** `findmnt -no SOURCE dir`, then `-S "$dev"`.
