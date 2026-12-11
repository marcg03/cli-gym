# Ranges and addressing across tools

## lines-n-to-m
Lines 10 to 20 of a file in sed, awk, head/tail?
---
`sed -n '10,20p'`, `awk 'NR >= 10 && NR <= 20'` (or `NR==10, NR==20`),
`head -n 20 | tail -n +10`. All count from 1 and include both ends.

## tail-plus
`tail -n 5` vs `tail -n +5`; `head -n 5` vs `head -n -5`?
---
`tail -n 5`: last 5 lines. `tail -n +5`: from line 5 to the end.
`head -n 5`: first 5. `head -n -5`: all but the last 5. Same for `-c` bytes.

## fields
Fields 2 to 4, and field 3 to the end, in cut, awk and sort?
---
`cut -f 2-4`, `cut -f 3-` (also `-f -3` = 1 to 3). awk has no field ranges:
loop, or `{$1=""; print}` to drop fields. `sort -k2,4`; `sort -k3` runs to the
end of the line; `sort -k3,3` is field 3 only.

## base (medium)
Which count from 0, which from 1?
---
From 1: sed and awk line numbers, `NR`, `$1`, cut, `sort -k`, `substr()`,
`head`/`tail`, vim, `ls | sed -n 3p`. From 0: bash `${v:0:3}` and array
indexes (but `${@:2}` starts at `$2`), jq `.[0]`, Python, `dd skip=`,
`xxd -s`.

## sed-addr (medium)
sed address forms?
---
`5` one line, `$` the last, `/re/` matching lines, `5,10` a range, `/a/,/b/`
from a match to the next match of b, `5,+3` (GNU) line 5 and 3 more,
`1~2` (GNU) every 2nd line from 1, `0,/re/` (GNU) up to the first match even on
line 1, `!` negates (`5!d`).

## git-dots (medium)
`git log A..B` vs `A...B`; `git diff A..B` vs `A...B`?
---
log: `A..B` = in B but not in A; `A...B` = in either but not both (add
`--left-right` to see the side). diff: `A..B` = `A B` (the two tips);
`A...B` = from the merge base of A and B to B, "what B changed since it
branched".

## seq-brace
Number ranges in seq, bash braces and awk?
---
`seq 1 10`, `seq 0 5 100` (first, step, last), `{1..10}`, `{0..100..5}`
(first, last, step: the step moves!), `{01..10}` zero-pads, `for ((i=1;
i<=10; i++))`, awk `for (i = 1; i <= 10; i++)`. Braces can't take variables:
`{1..$n}` doesn't expand, use `seq 1 "$n"`.

## range-first-line (hard, react)
`sed '1,/^---$/d'` on a file whose line 1 is `---` deletes too much. Why?
---
The end of a `1,/re/` range is searched from line 2, so the range ends at the
second `---`. GNU sed's `0,/re/` ends at the first match, line 1 included. awk
ranges behave the same: `NR==1, /re/`.
