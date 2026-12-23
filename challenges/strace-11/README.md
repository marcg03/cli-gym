# Answer: Find what one sensor reported

```sh
grep cellar trace.txt     # 1005 openat(... "/run/sensors/cellar" ... <unfinished ...>
grep '^1005 ' trace.txt   # 1005 <... read resumed>, "11.4\n", 64) = 5
echo 11.4 > out.txt
```

- When strace has to print another process's line during a call, it cuts the
  call in two: `<unfinished ...>`, and `<... read resumed>` with the rest and
  the result when the call returns.
- The two halves have the same process ID. The file descriptor doesn't help:
  each process has its own table, and here all four use fd 3.
- The sensors answered in another order than they were opened.

**Remember:** match `unfinished` and `resumed` by process ID and call.
