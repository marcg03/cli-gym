# find

## time-tests
Which find tests check a file's times?
---
`-mtime` / `-mmin` modification, `-atime` / `-amin` access, `-ctime` / `-cmin`
status change: `-time` counts days, `-min` minutes.

## time-sign
What do `-mtime 3`, `-mtime -3` and `-mtime +3` mean?
---
Exactly 3, less than 3, more than 3: in whole days (24-hour periods), counted
back from now.

## mtime-rounding (medium, react)
Why does `find -mtime +1` miss a file that is 36 hours old?
---
find drops the fraction: 36 hours is 1 whole day, and `+1` needs more than 1,
so 2 days at least. Use `-mtime +0` or `-mmin +1440` for "older than a day".

## newermt
How do you find files modified after a date?
---
`-newermt 'DATE'` (in `date -d`'s grammar), `! -newermt` for before. `-newer
FILE` compares with another file.

## daystart (hard)
What does `find -daystart` change?
---
Times count from the start of today instead of now, so `-daystart -mtime 0`
is "modified today".
