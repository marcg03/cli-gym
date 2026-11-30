# Answer: List the libraries a program needs

```sh
readelf -d agent | grep NEEDED
```

- `-d` shows the dynamic section: `NEEDED` libraries, `RUNPATH` where to look.
  Unlike ldd, it only reads the file and runs nothing.

**Remember:** `readelf -d` NEEDED.
