# Answer: See a mount's size, like df

```sh
findmnt -D -n -o SIZE /scratch > out.txt
findmnt -D /scratch
findmnt -Db -no AVAIL /persist      # bytes, for scripts
```

**Remember:** `findmnt -D`, like `df`.
