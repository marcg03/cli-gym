# Answer: See a mount's size, like df

```sh
findmnt -D               # like df: SOURCE FSTYPE SIZE USED AVAIL USE% TARGET
findmnt -D /scratch
findmnt -Db -no AVAIL /persist      # bytes, for scripts
```

**Remember:** `findmnt -D`, like `df`.
