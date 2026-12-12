# Answer: Find the other end of a pipe

```sh
ls -l /proc/<writer>/fd/1          # pipe:[48211]
ls -l /proc/*/fd/* 2>/dev/null | grep 'pipe:\[48211\]'
lsof | grep 48211
```

- Both ends of one pipe show the same inode number, `pipe:[N]`: the writer as
  fd 1, the reader as fd 0. That's how you match the processes of a pipeline.
- Linux only: `/proc`.

**Remember:** same `pipe:[inode]` = same pipe.
