# grep

## line-regexp
What does `grep -x` (`--line-regexp`) do?
---
The pattern must match the whole line, as if it had `^` before and `$` after.
`grep -x 'ok'` is `grep '^ok$'`, and `grep -x '#.*'` selects the same lines
as `grep '^#'`.

## only-matching
What does `grep -o` (`--only-matching`) do?
---
It prints only the matched text, not the whole line, each match on its own
line. A line with two matches gives two output lines; a line with none gives
nothing.

## leftmost-longest (medium)
Where does a regex match start, and how long is it?
---
As far left as possible, then as long as possible (POSIX leftmost longest).
`#.*` on `a #b #c` matches `#b #c`. It only shows with `-o` (or colour):
without it grep prints the whole line anyway.
