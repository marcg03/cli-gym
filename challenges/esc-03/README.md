# Answer: Set the window title

```sh
printf '\e]2;build done\a'
```

- `ESC ] 2 ; TEXT` then BEL (`\a`) or ST (`ESC \`) is OSC 2, the window
  title; OSC 0 sets the icon name too. OSC sequences talk to the emulator and
  print nothing.
- Shells put it in the prompt (`PS1`, or bash's `PROMPT_COMMAND`) to show the
  directory or the running command.

**Remember:** `\e]2;title\a`.
