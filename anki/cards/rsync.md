# rsync

## archive
What does `rsync -a` stand for?
---
`-rlptgoD`: recursive, symlinks as symlinks, permissions, times, group, owner
(as root), devices and specials. Not included: hard links (`-H`), ACLs (`-A`),
xattrs (`-X`).

## trailing-slash (react)
`rsync -a src dst/` vs `rsync -a src/ dst/`?
---
Without the slash, the folder itself is copied: `dst/src/...`. With it, its
contents: `dst/...`. Only the source's slash matters.

## quick-check (medium, react)
How does rsync decide a file needs copying?
---
By size and modification time: equal means skipped, even if the contents
differ. `-c` (`--checksum`) compares contents; `--size-only` ignores times;
`-I` copies regardless.

## delete (medium)
`--delete`, `--delete-excluded`, `--delete-after`?
---
`--delete` removes files on the destination that the source doesn't have;
excluded names are protected. `--delete-excluded` deletes those too.
`--delete-after` / `--delete-delay` delete at the end instead of during.

## dry-run-itemize
`-n` and `-i`?
---
`-n` (`--dry-run`) shows what would happen without changing anything; `-i`
(`--itemize-changes`) prints one line per change with a code. Always
`-ni` before a `--delete` you're not sure about.

## itemize-codes (hard)
How do you read an itemize line like `>f.st......`?
---
First character: `>` received, `<` sent, `c` created, `.` not updated, `*`
message (`*deleting`). Second: type (`f` file, `d` folder, `L` link). Then
attribute letters: `c` checksum, `s` size, `t` time, `p` perms, `o` owner,
`g` group; all `+` (`>f+++++++++`) for a new file.

## progress
`-v`, `-h`, `-P`, `--info=progress2`?
---
`-v` lists files, `-h` human sizes, `-P` = `--partial --progress` (keep partial
files and show per-file progress), `--info=progress2` one overall progress
line.

## remote
How does rsync talk to another machine?
---
`rsync -a dir/ host:path/` runs `rsync --server` over ssh on the other side;
`-e 'ssh -p 2222'` changes the remote shell, `-z` compresses in transit.
`host::module` or `rsync://` talks to an rsync daemon instead.

## filters (medium)
`--exclude`, `--include`, `--exclude-from`, order?
---
Rules are checked in order and the first match wins: `--include='*/'
--include='*.md' --exclude='*'` copies only Markdown files (folders must be
included to be descended). A pattern with `/` anchors to the transfer root;
`dir/` matches folders only.

## update-modes
`-u`, `--ignore-existing`, `--existing`?
---
- `-u`: skip files newer on the destination.
- `--ignore-existing`: skip files that exist there at all.
- `--existing`: only update files that already exist there.

## backups (medium)
`--backup`, `--backup-dir`, `--suffix`?
---
`-b` keeps files that would be overwritten or deleted, as `name~`;
`--backup-dir=DIR` moves them into DIR (relative to the destination) with
their paths; `--suffix` changes the `~`.

## link-dest (hard)
What does `--link-dest=DIR` do?
---
Files unchanged compared with DIR become hard links to DIR's copies instead
of new copies: each snapshot looks complete, only changes take space. DIR is
relative to the destination.

## move-files (medium)
How do you move files with rsync?
---
`--remove-source-files` deletes each source file after it is transferred.
Folders stay behind.

## relative-lists (medium)
`-R` and `--files-from`?
---
`-R` (`--relative`) keeps each source path as given under the destination
(`/./` marks where the kept part starts). `--files-from=FILE` reads paths
relative to the source folder and implies `-R`.

## size-limits
`--max-size`, `--min-size`?
---
Skip files bigger or smaller than the limit: `--max-size=100k`. `k`, `m`, `g`
are 1024-based (`kb`, `mb` 1000-based).

## perms (medium)
`--chmod`, `--no-perms`, `--numeric-ids`?
---
`--chmod=D755,F644` changes modes as written (`D`/`F` limit to folders or
files). `--no-p` doesn't copy modes. `--numeric-ids` keeps UIDs/GIDs as
numbers instead of mapping names between machines.

## links (medium)
`-l`, `-L`, `-H`, `--copy-unsafe-links`?
---
`-l` (in `-a`) copies symlinks as symlinks; `-L` copies what they point to;
`--copy-unsafe-links` copies only links pointing outside the tree; `-H`
keeps hard links as hard links.

## partial-inplace (hard)
`--partial`, `--inplace`, `--append`?
---
`--partial` keeps a half-transferred file to resume later. `--inplace` writes
straight into the destination file (no temp copy; good for huge files or
CoW filesystems, but readers see it half-written). `--append` only adds data
to the end of shorter files.

## one-fs-mkpath (medium)
`-x` and `--mkpath`?
---
`-x` (`--one-file-system`) doesn't cross mount points. `--mkpath` creates the
destination's missing parent folders (rsync 3.2.3+).
