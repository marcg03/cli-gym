# Answer: Send output and errors to one file

```sh
./noisy > log.txt 2>&1     # right
./noisy 2>&1 > log.txt     # errors still on the screen
```

- Redirections run left to right. `2>&1` is `dup2(1, 2)`: fd 2 becomes a copy
  of what fd 1 points to *now*. Point 1 at the file first, then copy it.
- `&> log.txt` is bash's short form of the right one.
- POSIX: the order rule and `2>&1`; `&>` is bash only.

**Remember:** `> file 2>&1`, in that order.
