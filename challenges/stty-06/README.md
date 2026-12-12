# Answer: Turn off line buffering

```sh
stty -icanon
cat                 # each key comes back at once
stty icanon
```

- `icanon` (canonical mode) makes the kernel collect a line, with Backspace
  editing, before `read()` returns. Without it, reads return byte by byte.
- Signals (`isig`) and echo stay on: only line buffering goes.

**Remember:** `stty -icanon`: key by key, no line editing.
