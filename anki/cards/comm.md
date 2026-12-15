# comm

## columns
What are comm's three columns, and `-1`, `-2`, `-3`?
---
Column 1: lines only in file 1. Column 2: only in file 2. Column 3: in both.
`-1`, `-2`, `-3` hide a column: `comm -12` = common lines, `comm -23` = only
in file 1, `comm -13` = only in file 2.

## sorted (react)
What does comm need from its input?
---
Both files sorted the same way (same locale). Otherwise it says "file 1 is not
in sorted order" and the results are wrong. `comm <(sort a) <(sort b)`.

## options (medium)
`--output-delimiter`, `--total`, `--nocheck-order`?
---
- `--output-delimiter=STR`: instead of tabs before columns 2 and 3.
- `--total`: a final line with the count of each column.
- `--check-order` / `--nocheck-order`: force or skip the sortedness check.
