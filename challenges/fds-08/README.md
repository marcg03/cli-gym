# Answer: Find the rows a report loses

```sh
read -r header; echo "$header"     # instead of head -n 1
sort -t, -k3,3nr
```

- `head -n 1` asks for a block of 8 KiB, prints the first line of it and exits. On a
  file it then moves the position back to just after that line (`lseek`), so `sort`
  starts at the second line.
- A pipe has no position to move back (kernel: `lseek` gives ESPIPE). What `head`
  read beyond the line is gone, and `sort` gets the rest.
- The shell's `read` takes one byte at a time from a pipe, so it stops right after
  the newline. `sed -u 1q` does the same; plain `sed 1q` reads ahead.
- With a small table every row disappears, not just some: it all fits in the block.

**Remember:** on a pipe, take the first line with `read` or `sed -u 1q`, not `head -n 1`.
