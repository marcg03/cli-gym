# mv

## rename-vs-move
When does `mv a b` rename, and when does it move into?
---
If b is an existing folder, a goes inside it (`b/a`). Otherwise a is renamed
to b, replacing a file b. `-T` always renames (onto an empty folder too); `-t
DIR` always moves into DIR.

## same-fs (medium)
Why is `mv` instant on one filesystem and slow across two?
---
On one filesystem it is a rename(2): only the directory entry changes, the
data stays (and open file handles keep working). Across filesystems the
kernel refuses (EXDEV), so mv copies everything and deletes the source.

## options
`-i`, `-n`, `-f`, `-u`, `-b`, `-v`?
---
`-i` ask before overwriting, `-n` never overwrite, `-f` never ask, `-u` only if
newer, `-b` back up the overwritten file as `name~`, `-v` print each move.
The last of `-i`, `-n`, `-f` wins.

## exchange (hard)
What does `mv --exchange a b` do?
---
Swaps a and b atomically (renameat2 with RENAME_EXCHANGE, coreutils 9.5+ on
supporting filesystems): neither name is ever missing.
