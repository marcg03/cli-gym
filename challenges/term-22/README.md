# Answer: Programs use the wrong size

```sh
stty size                    # 10 40
stty rows 50 cols 160        # your window's size; or just resize the window
```

- Programs ask the tty for its size; the emulator updates it when the window
  changes. Something set it wrong, so any resize of the window fixes it too.
- On a serial console nothing updates it: set it with `stty`, or with
  `resize` (from xterm), which asks the terminal.

**Remember:** wrong layout: `stty size`, then `stty rows R cols C`.
