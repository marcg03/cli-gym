# Answer: Follow the history of a function

```sh
git log -L :login:app.py > out.txt
```

- `-L :FUNC:file` follows one function through history, `-L 10,20:file` a range
  of lines. Each commit shows only the diff for those lines.

**Remember:** `git log -L :func:file`.
