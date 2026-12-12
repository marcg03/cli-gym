# Answer: Find out what a command is

```sh
type -t cd sort > out.txt
```

- A command name can be an alias, a function, a shell builtin or a file on PATH.
  `type -t` prints which.
- `type sort` without -t says where the file is. `which` only knows files.
- `cd` must be a builtin: a separate program couldn't change your shell's folder.

**Remember:** `type cmd` tells what cmd is.
