# Answer: Count matching lines

```sh
grep -c ERROR app.log > out.txt
```

- `grep -c` counts *lines* that match (a line with two matches counts once;
  `grep -o ERROR | wc -l` counts matches). `wc -c` counts bytes, `wc -l`
  lines.
- `-c` elsewhere: `tar -c` create, `bash -c` run a string, `uniq -c` prefix
  counts, `head -c` / `tail -c` bytes, `stat -c` format, `git -c` set config.

**Remember:** `grep -c` counts matching lines; `wc -c` counts bytes.
