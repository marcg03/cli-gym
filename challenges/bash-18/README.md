# Answer: Stop a script at the first error

```sh
#!/usr/bin/env bash
set -e
cd build
rm -f *.o
```

- Without `set -e`, a script carries on after a failed command. Here cd fails,
  and rm runs in the wrong folder.
- `set -e` stops at the first failing command (outside if, `&&` and `||`).
  Scripts often start with `set -euo pipefail`.

**Remember:** `set -e` stops on errors.
