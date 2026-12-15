# cut

## modes
`cut -f`, `-c`, `-b`?
---
- `-f LIST`: fields, split by `-d` (tab by default).
- `-c LIST`: characters.
- `-b LIST`: bytes.

LIST: `3`, `1,4`, `2-5`, `3-` (to the end), `-3` (up to 3).

## multibyte (hard)
Does `cut -c` count bytes or characters?
---
GNU coreutils 9.12 (the gym's) counts characters in a UTF-8 locale. Older GNU
cut, busybox and others treat `-c` like `-b`, so `cut -c1-2` on `héllo` can
split the `é` in half. Test before relying on it.

## delimiter (react)
Why can't `cut` handle columns aligned with several spaces?
---
`-d` is exactly one character, and every occurrence starts a new field, so
`a   b` has empty fields between `a` and `b`. Squeeze first (`tr -s ' '`) or
use awk, which splits on runs of blanks.

## order (react)
What does `cut -f3,1` print?
---
Field 1, then field 3: the list is a set, always output in input order. Use
awk to reorder.

## no-delimiter (medium)
What does cut do with a line that has no delimiter?
---
Prints the whole line, whatever field you asked for. `-s`
(`--only-delimited`) drops such lines instead.

## complement-output
`--complement` and `--output-delimiter`?
---
`--complement` selects everything except the list (`-f2 --complement` drops
column 2). `--output-delimiter=STR` joins the selected fields with STR instead
of the input delimiter (may be longer than one character).
