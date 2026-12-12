# Answer: Repeat the last command

```sh
cat notes.txt
!! > out.txt
```

- `!!` expands to the whole previous command. The shell shows the expanded line
  before running it, and saves that in history.
- The classic: `sudo !!` after "Permission denied".
- The Up arrow does the same, letting you edit first.

**Remember:** `!!` is the last command.
