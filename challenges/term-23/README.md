# Answer: foot rejects its config

```sh
foot --check-config
#  err: ... foot.ini:5: [scrollback].line: 5000: not a valid option: line
```

Then fix the key: `lines=5000`.

- `foot -C` parses the config and reports the file, line and key of each
  error; foot itself refuses to start on errors.

**Remember:** `foot --check-config` before restarting foot.
