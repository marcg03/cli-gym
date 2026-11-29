# Answer: Run a script file

```sh
chmod +x report.sh
./report.sh > out.txt
```

- Its first line, `#!/bin/sh` (the shebang), says which program runs the file.
  Bash scripts often start with `#!/usr/bin/env bash`, which finds bash on PATH.
- `chmod +x` makes it executable. `./` is needed because the current folder is
  not in PATH.
- `bash report.sh` also works, without the executable bit.

**Remember:** shebang, `chmod +x`, `./script`.
