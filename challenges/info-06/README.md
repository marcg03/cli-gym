# Answer: info shows a man page instead of the manual

```sh
export INFOPATH=~/info:
```

- A set `INFOPATH` replaces info's search path. A trailing `:` (or an empty
  part) adds the default folders back.
- When info finds no manual of that name, it shows the man page instead,
  without an error: `info -w NAME` says where it looks.

**Remember:** `INFOPATH=dir:` (trailing colon keeps the defaults).
