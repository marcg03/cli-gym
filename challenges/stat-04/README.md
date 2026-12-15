# Answer: Name the type of each file

```sh
stat -c '%n:%F' box/* > out.txt
```

- `%F` says `regular file`, `regular empty file`, `directory`, `symbolic
  link`, `fifo`... `%N` shows a link with its target. `-L` reports on the
  target instead of the link.

**Remember:** `stat -c %F`: file type in words.
