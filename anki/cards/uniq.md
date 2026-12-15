# uniq

## adjacent (react)
Why does `uniq` leave duplicates in?
---
It only collapses repeated lines that are next to each other. Sort first
(`sort | uniq`), or use `sort -u`, or `awk '!seen[$0]++'` to keep the order.

## modes
`-c`, `-d`, `-D`, `-u`?
---
- `-c`: prefix each line with how many times it repeated.
- `-d`: only lines that repeat, one copy each.
- `-D` (`--all-repeated`): every copy of the repeated lines.
- `-u`: only lines that don't repeat.

## compare-part (medium)
`-f N`, `-s N`, `-w N`, `-i`?
---
- `-f N`: skip the first N fields (blank-separated) when comparing.
- `-s N`: then skip N characters.
- `-w N`: compare at most N characters.
- `-i`: ignore case.

The first line of each run is the one printed.

## group (hard)
What do `--group` and `--all-repeated=separate` do?
---
`--group` prints every line, with a blank line between groups of equal lines
(`=prepend`, `=append`, `=both` move the blank lines). `-D` with `=separate`
does the same for repeated groups only.

## count-format (medium)
How do you get "most frequent first" from uniq?
---
`sort | uniq -c | sort -rn`. The counts are right-aligned with leading spaces:
`awk '{print $1}'` or `sort -rn` handle that; `cut -d' '` doesn't.
