# touch

## options
`touch -d`, `-t`, `-r`, `-a`, `-m`, `-c`, `-h`?
---
- `-d 'DATE'`: a date string (`'2026-01-01 12:00'`, `'2 days ago'`).
- `-t [[CC]YY]MMDDhhmm[.ss]`: a compact stamp.
- `-r FILE`: copy FILE's times.
- `-a` / `-m`: only access / only modification time.
- `-c`: don't create a missing file.
- `-h`: change a symlink's own times.

## ctime (medium, react)
Can touch set a file's change time (ctime)?
---
No: the kernel sets ctime to "now" on every inode change, including touch
itself. Only access and modification times can be set; ctime gives away that
a file was touched.
