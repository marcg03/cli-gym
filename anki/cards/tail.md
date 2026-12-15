# tail

## counts
`tail -n N`, `-n +N`, `-c N`, `-c +N`?
---
- `-n N`: the last N lines; `-n +N`: from line N to the end (`+2` skips a
  header).
- `-c N`: the last N bytes; `-c +N`: from byte N on.

## follow
`tail -f` vs `tail -F`?
---
- `-f`: follow the open file: print what is appended. If the file is renamed
  (log rotation), tail keeps reading the old, renamed file.
- `-F` = `--follow=name --retry`: follow the name, reopen when a new file
  appears under it, and wait if it doesn't exist yet.

## follow-options (medium)
`--pid`, `-s`, `-n 0 -f`?
---
- `--pid=PID`: with `-f`, stop when that process exits.
- `-s N`: check every N seconds (default 1; inotify makes it instant).
- `-n 0 -f`: print nothing old, only new lines.

## several (medium)
How do you follow several logs at once?
---
`tail -F a.log b.log`: each new chunk is preceded by `==> a.log <==` when the
file changes. `-q` drops those headers (but you lose which file a line came
from).
