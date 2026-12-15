# rm

## options
`-r`, `-f`, `-i`, `-I`, `-d`, `-v`?
---
- `-r`: remove folders and everything in them.
- `-f`: never ask, ignore missing files.
- `-i`: ask for every file; `-I`: ask once before removing more than three
  files or recursively.
- `-d`: remove empty folders (like rmdir).
- `-v`: print each removal.

## dash-name (react)
How do you remove a file named `-rf`?
---
`rm -- -rf` (`--` ends the options) or `rm ./-rf`. Quotes don't help: rm still
sees a dash.

## symlink-slash (medium, react)
`rm -r link` vs `rm -r link/` for a symlink to a folder?
---
`rm link` (with or without `-r`) removes only the link. `link/` means the
folder behind it: `rm -r link/` deletes the target's contents, then fails to
remove `link/` ("Not a directory"). Tab completion adds that slash.

## root-guard (medium)
What stops `rm -rf /`?
---
`--preserve-root` is the default: rm refuses `/` itself. `/*` is expanded by
the shell into the top folders, so it is not protected. `--one-file-system`
skips other mounts while recursing.

## open-files (medium, react)
Why doesn't removing a big log free disk space?
---
rm removes a name (unlink). The kernel frees the data only when no name and no
open file descriptor is left, so a process still writing the log keeps it
alive. `lsof +L1` lists such files; truncate (`: > file`) instead, or restart
the process.
