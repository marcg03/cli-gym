# Answer: Use a command's output as a file

```sh
diff <(sort old.txt) <(sort new.txt) > out.txt
```

- `<(cmd)` runs cmd and stands for a file name that reads its output, something
  like `/dev/fd/63`. Try `echo <(true)`.
- It's for commands that want file names, and more than one input: a single
  pipe can only feed one.

**Remember:** `diff <(cmd1) <(cmd2)` compares outputs.
