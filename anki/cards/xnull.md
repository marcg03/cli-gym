# NUL-separated lists across tools

## why-nul
Why pass file names separated by NUL?
---
A path may hold spaces, tabs, quotes and even newlines; the only bytes it can't
hold are `/` (inside a name) and NUL. Splitting on NUL is the only split that is
always right.

## producers
Which flags *write* NUL-separated names?
---
`find -print0` (or `-printf '%p\0'`), `grep -lZ` (`--null`), `rg -0` (`--null`,
with `-l`), `fd -0` (`--print0`), `git ls-files -z` (and `git status -z`,
`git diff --name-only -z`), `du -0`, `ls --zero` (coreutils 9.1+), `printf
'%s\0' "${arr[@]}"`.

## consumers
Which flags *read* NUL-separated input?
---
`xargs -0`, `sort -z`, `uniq -z`, `head -z`, `tail -z`, `cut -z`, `grep -z`,
`sed -z`, `tar --null -T -`, `rsync -0 --files-from=-`, `du --files0-from=-`,
`wc --files0-from=-`, bash `read -d ''` and `mapfile -d ''`.

## grep-z-vs-Z (medium, react)
`grep -z` vs `grep -Z`?
---
`-z` (`--null-data`): input records end in NUL instead of newline, so a match
can span lines. `-Z` (`--null`): the file names grep *prints* end in NUL. For
`grep -l ... | xargs -0`, you want `-Z`.

## xargs-default (react)
What does plain `xargs` do with `my file.txt`?
---
Splits it into `my` and `file.txt`: xargs splits on blanks and newlines and
reads quotes and backslashes. `xargs -0` splits on NUL only; `xargs -d '\n'`
(GNU) on newlines only.

## avoid-pipe (medium)
How to act on found files without any separator problem?
---
Let find run the command: `find ... -exec cmd {} +` (many at once) or `\;`
(one each), or `-delete`. `fd -x cmd` / `fd -X cmd` do the same. No names
travel through a pipe.

## read-loop (hard)
Read NUL-separated names in a bash loop?
---
`while IFS= read -r -d '' f; do ...; done < <(find . -print0)`. `-d ''` reads to
NUL, `IFS=` keeps edge spaces, `-r` keeps backslashes; process substitution
keeps the loop in the current shell. Or `mapfile -d '' -t arr < <(...)`.
