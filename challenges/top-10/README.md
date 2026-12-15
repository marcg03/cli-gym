# Answer: Hide processes that are doing nothing

```sh
top -b -n 1 -i > out.txt
```

- `-i` hides idle tasks: those with no CPU time since the last refresh.
  Interactive: `i`. Like `-c`, it reverses the toggle remembered in toprc.
- Handy on a busy server: only what is running now is left.

**Remember:** `top -i`, `i` inside.
