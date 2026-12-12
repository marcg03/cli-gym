# Answer: Read a pipeline member's exit status

```sh
yes | head -n 1; echo "${PIPESTATUS[@]}"     # 141 0
```

- `head` exits after one line; `yes` then writes to a pipe nobody reads and the
  kernel sends it SIGPIPE. 141 = 128 + 13, killed by signal 13.
- `$?` is the last command's status; `PIPESTATUS` holds them all (bash).
  `set -o pipefail` makes the pipeline fail if any member fails.
- POSIX: SIGPIPE, 128+n. bash only: PIPESTATUS.

**Remember:** `${PIPESTATUS[@]}`; 141 = SIGPIPE.
