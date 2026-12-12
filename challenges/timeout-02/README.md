# Answer: Stop a command that ignores TERM

```sh
timeout -k 1 2 ./stubborn.sh; echo $? > out.txt      # 137 = 128 + 9 (KILL)
```

- `-k DURATION` sends KILL that long after the first signal if the command is
  still running. `-s KILL` sends KILL right away (no cleanup chance).

**Remember:** `timeout -k 1 2 cmd`; 137 = killed.
