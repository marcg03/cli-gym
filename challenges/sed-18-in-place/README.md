# Answer: Edit the file itself

```sh
sed -i 's/debug = true/debug = false/' app.conf
```

- `-i` (in place) writes the result back to the file instead of printing it.
- There's no undo. Run it without `-i` first to see what it would do.
- `sed 's/...//' file > file` doesn't work: the shell empties the file before sed
  reads it.

**Remember:** `sed -i` edits the file.
