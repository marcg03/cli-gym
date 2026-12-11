# Answer: Match whole lines only

```sh
grep -x ok status.txt > out.txt
```

- `grep -x` matches whole lines, like `^ok$`; `-w` matches whole words.
- `-x` elsewhere: `tar -x` extract, `set -x` trace, `xargs -x` exit if a line is
  too long, `chmod +x` executable, `ssh -X` X11 forwarding.

**Remember:** `grep -x` = the whole line; `tar -x` = extract.
