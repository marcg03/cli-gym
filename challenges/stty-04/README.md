# Answer: Set the terminal size

```sh
stty rows 30 cols 100
```

- Programs ask the kernel for the size (`TIOCGWINSZ`); `stty rows N cols N`
  changes what it answers and sends SIGWINCH to the foreground job.
- Your terminal emulator sets it again the next time you resize the window.
  On a serial console nothing does, so you set it by hand.

**Remember:** `stty rows R cols C`.
