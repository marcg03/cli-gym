# Answer: Read a file as input

```sh
sort < names.txt > out.txt
```

- `< file` connects a file to a command's standard input, the other way from `>`.
- The command never sees the file name; it just reads lines. Commands like tr
  only read standard input, so they need it.
- Redirections can go in any order and anywhere on the line: `< names.txt sort
  > out.txt` works too.

**Remember:** `cmd < file` feeds a file to standard input.
