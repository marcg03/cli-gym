# Answer: Pipe the errors too

```sh
cat a.txt missing.txt nope.txt b.txt 2>&1 | grep 'No such' > out.txt
```

- A pipe carries only standard output. Errors skip it and go to the screen, so
  grep would see nothing.
- `2>&1` before the `|` sends them into the pipe too. bash also has `|&` for the
  same.

**Remember:** `cmd 2>&1 | grep` searches the errors too.
