# Answer: Compare two commands' speed

```sh
hyperfine ./grep.sh ./awk.sh --export-markdown out.md
```

- hyperfine runs each command many times and prints mean, spread and a
  "faster than" ratio. Quote commands with spaces or pipes. `-N` runs without a
  shell (better for very fast commands).

**Remember:** `hyperfine 'cmd1' 'cmd2'`, `--export-markdown`.
