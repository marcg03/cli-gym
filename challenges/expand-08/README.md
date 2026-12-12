# Answer: Match file names with a star

```sh
cat *.log > out.txt
```

- `*` matches any run of characters in a file name. The shell replaces `*.log`
  with the matching names, sorted, before cat runs.
- It doesn't match names starting with `.` unless you write the dot.
- If nothing matches, bash leaves `*.log` as it is, and cat complains.

**Remember:** `*.log` expands to the matching file names.
