# Answer: Type signal keys as characters

```sh
stty -isig
```

- With `isig` on, the line discipline turns intr, quit and susp into SIGINT,
  SIGQUIT and SIGTSTP. With it off, the bytes (3, 28, 26) go to the program.
- Editors and terminal multiplexers turn it off to use those keys themselves.

**Remember:** `stty -isig`: no signal keys.
