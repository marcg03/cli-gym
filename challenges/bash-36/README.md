# Answer: Find the line where a script fails

```sh
c=$(bash -x build.sh 2>&1 | grep '^+' | tail -n 1 | sed 's/^+ //')
grep -nxF "$c" build.sh | cut -d: -f1 > out.txt
bash -x build.sh          # last + line: grep -q release out/VERSION (line 9)
```

- `bash -x` (or `set -x` inside) prints each command before running it. With
  `set -e`, the last traced command is the one that failed.
- `PS4='+${LINENO}: '` adds line numbers, but bash ignores a PS4 from the
  environment when run as root: set it inside the script, before `set -x`.

**Remember:** `bash -x script`; `PS4='+${LINENO}: '`.
