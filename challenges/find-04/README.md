# Answer: Find a name in any case

```sh
find project -iname 'readme*' > out.txt
```

- `-iname` is `-name` ignoring case, so `readme*` matches `README.md` and
  `ReadMe.html`.

**Remember:** `-iname` matches names in any case.
