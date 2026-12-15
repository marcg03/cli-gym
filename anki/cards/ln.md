# ln

## hard-vs-soft
Hard link vs symbolic link?
---
- Hard link (`ln a b`): a second name for the same inode. Same filesystem
  only, no folders, survives deleting the other name.
- Symlink (`ln -s target name`): a small file holding a path, resolved when
  used. Can cross filesystems and point to folders; breaks if the target
  moves.

## relative-text
How is a symlink's target resolved?
---
Relative to the folder the link is in, not where you were when you made it:
`ln -s data.txt sub/l` points to `sub/data.txt`. `ln -sr` computes the
relative path for you.

## replace (medium)
`ln -sf` vs `ln -sfn` when the link points to a folder?
---
`ln -sf new current`: if `current` is a link to a folder, ln follows it and
creates `current/new` inside. `-n` (`--no-dereference`) treats the link as a
plain file, so `-sfn` replaces it. `-T` does the same.

## options
`-s`, `-f`, `-n`, `-r`, `-v`, `-b`?
---
`-s` symbolic, `-f` remove an existing target name, `-n` don't follow a
target that is a link to a folder, `-r` relative, `-v` verbose, `-b` back up
the replaced name.

## readlink (medium)
`readlink` vs `readlink -f` vs `realpath`?
---
`readlink l` prints the link's text as stored. `readlink -f` (and `realpath`)
resolve every link and `..` to an absolute canonical path; `-e` also requires
it to exist, `-m` doesn't.
