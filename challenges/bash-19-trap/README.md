# Answer: Clean up when a script exits

```sh
#!/usr/bin/env bash
set -e
trap 'rm -f work.tmp' EXIT
...
```

- `trap 'commands' EXIT` runs the commands when the script ends, whether it
  succeeds, fails or is stopped by `set -e`.
- Other signals work too: `trap '...' INT` for Ctrl-C.

**Remember:** `trap 'cleanup' EXIT`.
