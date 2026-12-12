# Answer: Turn off echo

```sh
stty -echo
gym check
stty echo
```

- The `echo` flag makes the line discipline show each key you type. `stty
  -echo` turns it off; programs that read passwords do the same, then put it
  back.
- Readline follows the flag too, so even your prompt line stays invisible.

**Remember:** `stty -echo` hides typing, `stty echo` shows it again.
