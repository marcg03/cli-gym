# Answer: Stop after the first match in each file

```sh
grep -m 1 ERROR logs/*.log > out.txt
```

- `-m N` (`--max-count`) stops reading a file after N matching lines, then
  moves on to the next file. `| head` can only cut the combined output.
- With `-c` it caps the count; with `-v` it counts non-matching lines.

**Remember:** `grep -m N`: stop after N matching lines (per file).
