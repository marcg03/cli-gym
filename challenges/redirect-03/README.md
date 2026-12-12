# Answer: Save the error messages

```sh
cat a.txt missing.txt b.txt 2> errors.txt
```

- A command has two output streams: standard output (number 1), for results, and
  standard error (number 2), for messages. Both show on the screen.
- `>` is short for `1>`. `2>` redirects standard error instead.

**Remember:** `2> file` saves the errors.
