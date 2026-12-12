# Answer: Match regardless of case

```sh
grep -i error app.log > out.txt
```

- `-i` (ignore case) makes `error` match `Error`, `ERROR` and `eRRoR` too.

**Remember:** `grep -i` ignores upper and lower case.
