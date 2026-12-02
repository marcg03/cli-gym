# Answer: Run a command on many files at once

```sh
parallel gzip ::: *.log          # arguments after :::
ls *.log | parallel gzip         # or one per input line
```

- One job per argument, as many at a time as there are CPUs (`-j N` to
  change). `--dry-run` prints the commands instead.

**Remember:** `parallel cmd ::: args` / `| parallel cmd`.
