# diff and patch (GNU diffutils, GNU patch)

## exit-codes
What exit status does diff return?
---
0: no differences. 1: differences found. 2: trouble (missing file, bad
option). So `set -e` scripts must write `diff a b || true` or test for 1.

## normal-format
How do you read diff's default output: `2c2`, `3a4`, `5d4`?
---
`LINEScLINES`: change, `a`: add, `d`: delete; left numbers are in the first
file, right numbers in the second. `<` lines are from the first file, `>`
from the second, `---` separates them in a change.

## unified
What does `diff -u` print?
---
Unified format: `---`/`+++` headers with names and times, then hunks headed
`@@ -2,3 +2,4 @@` (start and line count in the old and the new file), lines
prefixed with space (context), `-` (removed) or `+` (added). 3 lines of
context by default, `-U N` to choose. The format git and patch use.

## context-side
What do `diff -c` and `diff -y` print?
---
- `-c`: context format, an older patch format: `***`/`---` sections, with `!`
  for changed, `+` and `-` for added and removed lines.
- `-y`: side by side, `|` changed, `<` only left, `>` only right. `-W N` sets
  the width, `--suppress-common-lines` hides equal lines.

## brief
How do you only learn whether files differ?
---
`diff -q` (`--brief`): prints `Files a and b differ` and nothing else. `-s`
(`--report-identical-files`) also says when they are identical. For a plain
yes/no in scripts, `cmp -s a b` is cheaper.

## ignore-space
What do diff's whitespace options ignore?
---
- `-b`: changes in the amount of whitespace (`a b` = `a  b `), not whether
  there is any.
- `-w`: all whitespace (`a b` = `ab`).
- `-B`: added or removed blank lines.
- `-Z`: trailing whitespace. `--strip-trailing-cr`: a CR at line end (CRLF
  files from Windows).
- `-i`: case.

## ignore-matching (medium)
What does `diff -I REGEX` do?
---
Ignores a hunk when every changed line in it matches REGEX. If one hunk
mixes a matching line with a real change, the whole hunk is still shown,
matching lines included.

## recursive
Which options compare whole folders?
---
- `-r`: recurse into subfolders. Files on one side only show as `Only in
  dir: name`.
- `-N`: treat a missing file as empty, so its content shows as added or
  removed (needed when the diff becomes a patch).
- `-x PATTERN`: skip names matching a glob (`-x .git`); `-X FILE`: patterns
  from a file.
- `-q` with `-r`: only list which files differ.

## binary
What does diff do with binary files?
---
It prints `Binary files a and b differ` (exit 1) without details, when it
sees a NUL in the start of a file. `-a` (`--text`) compares them as text
anyway. For bytes, `cmp -l` or a hex dump diff.

## labels-color
How do you change the file names in a diff header, or color it?
---
`--label NAME` (twice: old then new) replaces the names and times in the
`---`/`+++` headers: handy with `<(cmd)` inputs. `--color=auto|always`
colors removed and added lines (`always` when piping to `less -R`).

## patch-basics
What does `patch` read, and how does it find the file?
---
A diff (unified, context or normal) on stdin or with `-i FILE`. It applies
it to the files named in the headers, or to the file you name: `patch
app.conf < fix.patch`. Hunks may move (offset) or apply with a little fuzz;
patch says so.

## patch-p
What does `patch -p1` mean?
---
Strip that many leading path components from the names in the patch. A
`diff -ru a b` or git patch names `a/src/f` and `b/src/f`; from inside the
project folder, `-p1` turns that into `src/f`. `-p0` keeps names as they are.

## patch-reverse
How do you undo an applied patch, or test one first?
---
- `-R`: apply in reverse (undo).
- `--dry-run`: report what would happen without changing files.
- `-N` (`--forward`): skip hunks that look already applied instead of asking
  whether to reverse them.

## rej-orig (react)
After `patch`, you find `f.rej` and `f.orig`. What are they?
---
`.rej`: hunks that failed to apply, in diff form; fix them by hand. `.orig`:
the file before patching, kept when some hunk didn't match exactly (or
always with `-b`). patch exits 1 when hunks failed. Delete both when done.
