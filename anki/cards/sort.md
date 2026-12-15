# sort

## default-order
How does plain `sort` compare lines?
---
Whole lines as text, by the locale's collation (`LC_COLLATE`). In `C` and
`C.UTF-8` that is byte order: `A B a b`, digits before letters. In `en_US.UTF-8`
case and punctuation are mostly ignored at first: `a A b B`. `LC_ALL=C sort`
gives the same result everywhere.

## modes
`-n`, `-g`, `-h`, `-V`, `-M`, `-R`?
---
- `-n`: numeric (leading digits, sign, decimal point).
- `-g`: general numeric: also `1e3`, `inf`, hex floats (slower).
- `-h`: human sizes: `2K` < `1M` < `1G`.
- `-V`: version: digit runs as numbers (`1.9` < `1.10`).
- `-M`: month names (`Jan` < `Feb`).
- `-R`: random order, but equal keys stay together (`shuf` mixes all).

## n-stops (medium, react)
Why does `sort -n` put `1,000` before `999`, and `1e3` before `20`?
---
`-n` reads only the leading number: `1,000` is 1 (the comma ends it, unless
the locale uses `,` as thousands separator) and `1e3` is 1. Use `-g` for
exponents; strip separators first.

## key-syntax
What does `-k F1[.C1][opts][,F2[.C2][opts]]` mean?
---
The key starts at field F1 (character C1 of it) and ends at field F2
(character C2). No end means the end of the line. Options after a part apply
to that key only: `-k2,2nr`. Several `-k` are tie-breakers in order.

## k2-vs-k22 (medium, react)
`sort -k2` vs `sort -k2,2`?
---
`-k2` is from field 2 to the end of the line; `-k2,2` is field 2 only. With
`-k2 -k1`, field 3 onwards already breaks ties, so `-k1` rarely matters.

## field-sep
How does sort split fields, with and without `-t`?
---
Without `-t`, a field is a run of non-blanks plus the blanks before it (so
character positions count those blanks; `b` skips them). `-t,` splits on each
comma; it takes a single character only (`-t $'\t'` for tab).

## reverse-stable (medium)
`-r`, `-s`, and the last-resort comparison?
---
`-r` reverses the result (globally, or per key as `-k2,2r`). When all keys are
equal, sort compares whole lines as a last resort; `-s` (stable) turns that
off, so equal lines keep their input order.

## unique-key (medium)
What does `-u` do together with `-k`?
---
Keeps one line per distinct key (the first of each run of equal keys), not
per distinct line: `sort -u -t: -k1,1` keeps one line per user. Without `-k`,
one per identical line.

## case-dict (medium)
`-f`, `-d`, `-b`, `-i`?
---
- `-f`: fold case (`a` = `A`).
- `-d`: dictionary order: only letters, digits and blanks count.
- `-b`: ignore leading blanks of each key.
- `-i`: ignore non-printing characters.

## output-file (react)
`sort f > f` vs `sort -o f f`?
---
The shell truncates `f` before sort runs, so `sort f > f` sorts an empty file.
`-o f` writes only after reading all input, so it may name an input file.

## check-merge (medium)
`-c`, `-C` and `-m`?
---
- `-c`: check if sorted; report the first disorder, exit 1.
- `-C`: the same, silently (exit status only).
- `-m`: merge files that are already sorted, without sorting again (fast for
  big sorted chunks).

## debug (medium)
What does `sort --debug` show?
---
Which locale rules apply, and under each line the characters of each key it
compares (`___`). The quickest way to see why a key isn't doing what you
meant.

## big-data (hard)
`-S`, `-T`, `--parallel`, `-z`?
---
- `-S 2G`: memory buffer size.
- `-T DIR`: where temporary files go when data doesn't fit in memory.
- `--parallel=N`: sort threads.
- `-z`: lines end in NUL (for `find -print0 | sort -z`).
