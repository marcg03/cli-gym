# Answer: Load variables from a file

```sh
source app.env
echo "port is $PORT" > out.txt
```

- `source file` (or `. file`) runs the file in the current shell, so its
  variables and functions stay.
- `bash app.env` would run it in a new shell, and the variables would be lost.

**Remember:** `source file` loads it into your shell.
