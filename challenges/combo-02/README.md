# Answer: Find the busiest clients in an access log

```sh
awk '{print $1}' access.log | sort | uniq -c | sort -rn | head -n 3 > out.txt
```

- `uniq -c` counts runs of equal adjacent lines: without the first `sort`, the same address scattered through the log gives many small counts.
- The second sort puts the biggest counts first: `-rn`. `uniq -c` pads counts to seven characters, so plain `sort -r` happens to work too, until a count is wider; `-n` doesn't depend on that.
- `cut -d' ' -f1` works as the first step too; `awk` also handles runs of spaces and any field (`$9` is the status code: the same pipeline gives the status mix).
- uniq -c pads the count with spaces; `awk '{print $2}'` after it keeps only the address.
- All of this is the shell's pipes between userspace programs.

**Remember:** Count by a field: `awk '{print $1}' | sort | uniq -c | sort -rn | head`. uniq only merges adjacent lines, so sort first; then sort the counts numerically.
