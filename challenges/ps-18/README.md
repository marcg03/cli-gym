# Answer: Find a script that ps can't find by name

```sh
ps -eo pid=,args= | awk '$0 ~ /janitor[.]py/ {print $1}' > out.txt
```

- The kernel names a task (comm) after the file it execs. The shebang
  `#!/usr/bin/env python3` makes the kernel run `env`, which execs `python3`:
  comm ends up `python3`. Only args, the command line, still has the script.
- With `#!/usr/bin/python3` (no env) comm stays `janitor.py`.
  `pgrep -f janitor.py` searches the command line too.
- The `[.]` keeps awk's own command line from matching.

**Remember:** `-C` matches comm; search `args` for scripts.
