# Answer: Take a snapshot with top

```sh
top -b -n 1 > out.txt
```

- `-b` batch mode writes plain text instead of the screen, `-n 1` one
  iteration: top in scripts and logs. Inside top: `P` sort by CPU, `M` by
  memory, `1` per CPU, `k` kill.

**Remember:** `top -b -n 1`.
