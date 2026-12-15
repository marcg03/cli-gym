# Answer: Stop at the first blank line

```sh
sed '/^$/q' mail.txt > out.txt
```

- `q` ends sed at once: the rest of a huge file is never read. `/^$/Q` would
  leave the blank line out. `q5` also sets the exit status to 5.
- `sed -n '1,/^$/p'` prints the same but reads to the end.

**Remember:** `q` prints the current line and quits; `Q` quits without printing it.
