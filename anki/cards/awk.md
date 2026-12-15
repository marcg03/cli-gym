# awk (gawk)

## program-shape
What is the shape of an awk program?
---
A list of `pattern { action }` rules, run on every input record (line). A rule
with no pattern runs on every line; a pattern with no action prints the line
(`{ print }`). `BEGIN { }` runs before any input, `END { }` after all of it.

## records-fields
What are `$0`, `$1`, `NF`, `$NF` and `NR`?
---
`$0` is the whole record, `$1`..`$NF` its fields, `NF` the number of fields
(so `$NF` is the last one), `NR` the number of records read so far.

## fnr-filename (medium)
`NR` vs `FNR`, and `FILENAME`?
---
`NR` counts records over all input files; `FNR` restarts at 1 for each file;
`FILENAME` is the current file's name. `NR == FNR` is true only while reading
the first file: the two-file join idiom.

## separators
FS, OFS, RS, ORS?
---
- `FS` (`-F`): input field separator.
- `OFS`: output field separator, put between comma-separated `print` items
  and used when `$0` is rebuilt.
- `RS`: input record separator (newline).
- `ORS`: output record separator, added after each `print` (newline).

## default-fs (medium)
How does the default FS (a single space) split, and how does any other FS
differ?
---
The default splits on runs of spaces, tabs and newlines and ignores leading
and trailing blanks. Any other FS (`-F,`, `-F '\t'`, `-F '[ ]'`) splits on
every single occurrence, so two separators in a row make an empty field.

## fs-regex (medium)
When is FS a regex?
---
When it is more than one character: `-F '[,;]'`, `-F ' *: *'`. A single
character is literal (except a space, which is the default blank-splitting,
and `\t`, a tab). `-F '|'` is a literal pipe.

## rebuild (medium, react)
Why doesn't `awk -v OFS=, '{print}'` change the separators?
---
`$0` is only rebuilt with OFS after a field (or NF) is assigned. `{$1 = $1;
print}` (or `{$1 = $1} 1`) forces the rebuild.

## nf-assign (medium)
What happens when you assign NF?
---
Lowering it drops the trailing fields, raising it adds empty ones; either way
`$0` is rebuilt with OFS. `{NF--} 1` drops the last field. Assigning a field
past NF (`$7 = "x"`) also extends the record.

## dollar-expr (react)
`$NF-1` vs `$(NF-1)`?
---
`$` binds tighter than arithmetic: `$NF-1` is the last field minus 1 (`-1`
for a text field); `$(NF-1)` is the next-to-last field. `$i++` is `($i)++`.

## paragraph-mode (medium)
What does an empty RS (`-v RS=`) do?
---
Paragraph mode: records are blocks of lines separated by one or more blank
lines, and a newline always separates fields too (on top of FS). Common:
`-v RS= -F '\n'` for one field per line.

## rs-regex (hard)
What can RS be in gawk, and what is RT?
---
Any regex: `RS='[;,]'` or `RS='\n---\n'`. `RT` holds the text that actually
ended the current record (empty at the end of input). POSIX awk uses only the
first character of RS.

## patterns
What can be an awk pattern?
---
- `/re/`: `$0` matches the regex.
- an expression: `$3 > 100`, `NR > 1`, `$2 == "x" && $3 < 5`.
- `$2 ~ /re/`, `$2 !~ /re/`: one field matches or not.
- `pat1, pat2`: a range, from a line matching pat1 through one matching pat2.
- `BEGIN`, `END` (gawk also `BEGINFILE`, `ENDFILE`).

## comparisons (medium, react)
When does awk compare as numbers and when as strings?
---
Numbers if both sides are numbers or input that looks numeric (fields,
`-v` values, `split` pieces). Strings if either side is a string constant or a
string result: `$1 > "100"` is text comparison, so `"99" > "100"`. Force with
`x + 0` (number) or `x ""` (string).

## numbers (hard, react)
What do `"0x1A" + 0`, `"1e3" + 0`, `"010" + 0` and `"12abc" + 0` give in
gawk?
---
0, 1000, 10, 12. Input text is read as decimal: hex and octal prefixes aren't
honoured (`--non-decimal-data` or `strtonum()` do), exponents are, and
trailing junk is ignored.

## uninitialized
What is an awk variable before it's set?
---
Both 0 and the empty string, whichever the context wants: `count[x]++`,
`sum += $2` and `s = s $1` all work without initialising.

## arrays (medium)
How do awk arrays work?
---
Associative, keyed by strings: `a["x"] = 1`, `a[$1]++`. `for (k in a)` loops
over keys in no set order; `if (k in a)` tests without creating; `delete a[k]`,
`delete a` empty it; `length(a)` counts (gawk). Referencing `a[k]` creates it.

## sorted-loops (hard)
How do you make `for (k in a)` loop in order in gawk?
---
`PROCINFO["sorted_in"] = "@ind_str_asc"` (keys as text, ascending),
`"@ind_num_asc"`, `"@val_num_desc"` (values, largest first) and so on, set
before the loop. Portable alternative: `print | "sort"`.

## seen-idiom
What does `awk '!seen[$0]++'` do?
---
Prints each line the first time it appears, keeping the original order.
`seen[$0]++` returns the old count (0, false, the first time), and `!` flips
it.

## control
`next`, `exit`, `getline`?
---
- `next`: stop this record, go to the next one.
- `nextfile`: skip the rest of this file.
- `exit [code]`: stop reading; `END` still runs (an `exit` inside END ends for
  good).
- `getline`: read the next record now (rarely needed).

## string-funcs
`length`, `substr`, `index`, `split`, `tolower`, `toupper`?
---
- `length(s)`: characters (no argument: `$0`).
- `substr(s, start[, len])`: counts from 1.
- `index(s, t)`: position of t in s, 0 if absent (plain text).
- `split(s, arr[, sep])`: fills arr[1..n], returns n.
- `tolower(s)`, `toupper(s)`.

## regex-funcs (medium)
`sub`, `gsub`, `match`, `gensub`?
---
- `sub(/re/, repl[, target])`: replace the first match (default `$0`); returns
  1 or 0.
- `gsub(...)`: all matches; returns the count. `&` in repl is the match.
- `match(s, /re/)`: position, sets RSTART and RLENGTH (gawk: groups into a
  third array argument).
- `gensub(/re/, repl, "g" or N[, target])` (gawk): returns the result, supports
  `\\1` groups, doesn't change the target.

## printf
`print` vs `printf` in awk?
---
`print a, b` joins with OFS and ends with ORS. `printf fmt, a, b` prints
exactly the format: no separator, no newline unless you write `\n`. Formats as
in C: `%s`, `%d`, `%5.2f`, `%-10s` (left), `%05d`, `%x`, `%e`. `sprintf`
returns the string instead.

## shell-vars (medium)
How do you pass shell values into awk?
---
`awk -v n="$x" '...'` sets n before BEGIN (escapes like `\t` are processed);
`ENVIRON["HOME"]` reads the environment. Never paste `$x` into the program
text: quotes and code in it would break or run.

## assignment-args (hard)
What does `awk '{...}' x=5 file1 x=6 file2` do?
---
A `var=value` argument among the files is an assignment done when awk reaches
it, so file1 is read with x=5 and file2 with x=6. A file whose name contains
`=` needs `./` in front.

## io (medium)
Redirection and pipes inside awk?
---
`print > "file"` (truncates once, then appends for the whole run), `print >>
"file"`, `print | "sort -n"` (one sort process for all lines), `"cmd" | getline
v` reads a command's output, `close("cmd")` ends it (needed to rerun it or to
let `sort` finish before END prints), `system("cmd")` returns its exit status.

## math (medium)
awk arithmetic: `int`, `%`, `^`?
---
All numbers are floating point. `int(x)` truncates toward zero (`int(-3.7)` is
-3); `%` is the remainder; `^` (or `**` in gawk) is power. `sqrt`, `exp`,
`log`, `sin`, `cos`, `atan2`, `rand()` with `srand()`.

## time-funcs (hard)
`systime()` and `strftime()` in gawk?
---
`systime()`: epoch seconds now. `strftime(fmt, ts[, utc])`: format a time,
like `date +fmt`: `strftime("%F", systime())`. `mktime("2026 12 15 09 00 00")`
turns a date into epoch seconds.

## gawk-extras (hard)
gawk-only options: `--csv`, `FPAT`, `FIELDWIDTHS`, `-i inplace`, `-f`?
---
- `--csv` (5.3+): RFC 4180 CSV fields, quotes removed.
- `FPAT`: a regex for what a field looks like (rather than the separator).
- `FIELDWIDTHS = "2 3 5"`: fixed-width columns.
- `-i inplace`: edit files in place.
- `-f prog.awk`: read the program from a file (`#!/usr/bin/awk -f`).

## awk-variants (medium)
awk, gawk, mawk, busybox awk: what differs?
---
POSIX awk is the common core. gawk (GNU, the NixOS default `awk`) adds
`gensub`, `--csv`, `FPAT`, sorted loops, time functions, `-i inplace`. mawk
(Debian's default) is fast with fewer extensions; busybox awk is minimal.
`gawk --posix` checks a script for portability.
