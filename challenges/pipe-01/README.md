# Answer: Pipe one command into another

```sh
ls logs | wc -l > out.txt
```

- `|` connects the standard output of the left command to the standard input of
  the right one. No file is written in between.
- When its output is a pipe instead of the screen, ls prints one name per line.
- Pipes chain: `a | b | c | d`.

**Remember:** `cmd1 | cmd2` feeds output into input.
