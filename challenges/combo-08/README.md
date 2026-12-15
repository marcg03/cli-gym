# Answer: Find the biggest files in a tree

```sh
find srv -type f -printf '%s %p\n' | sort -nr | head -n 5 > out.txt
```

- `%s` is the size in bytes, `%p` the path; `-type f` keeps folders out.
- `ls -S` sorts one folder only, and `du -a` mixes in folders and counts blocks, not bytes (`du -ab` is bytes, still with folders).
- `sort -nr` sorts the numbers biggest first; `-h` would be for `1.2M`-style sizes.
- Swap `%s` for `%T@` (modification time) to find the newest files the same way.

**Remember:** `find DIR -type f -printf '%s %p\n' | sort -nr | head`: find prints each file's exact size and path, sort ranks them.
