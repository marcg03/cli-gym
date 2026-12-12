`/srv/payroll.txt` was made `600` (owner root) so that `alice` can't read it,
yet her service `watcher` still copies every new line of it to
`/tmp/watcher.log`. Cut her off for good, without changing, moving or deleting
the file.
