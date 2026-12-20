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

## regex-modes
`grep` vs `grep -E` vs `grep -F` vs `grep -P`?
---
- default (`-G`): basic regex (BRE): `+ ? | ( ) { }` are literal unless
  backslashed.
- `-E`: extended regex (ERE): `+ ? | ( ) { }` are operators.
- `-F`: fixed strings, no regex at all (fast, `.` is a dot).
- `-P`: Perl-compatible (PCRE2): `\d`, `\s`, lookaround, `\K`, lazy `*?`.

`egrep` and `fgrep` are obsolescent spellings of `-E` and `-F`.

## bre-vs-ere (medium)
How do you write "one or more digits" and "a or b" in BRE and ERE?
---
- ERE (`grep -E`): `[0-9]+`, `a|b`, `(ab){2}`.
- BRE (plain grep): `[0-9]\+`, `a\|b`, `\(ab\)\{2\}` (the `\+`, `\?`, `\|`
  forms are GNU extensions).

In BRE, `+` alone matches a plus sign.

## classes (medium)
What are POSIX bracket classes, and why prefer them to `[a-z]`?
---
`[[:digit:]]`, `[[:alpha:]]`, `[[:alnum:]]`, `[[:upper:]]`, `[[:lower:]]`,
`[[:space:]]`, `[[:blank:]]` (space and tab), `[[:punct:]]`, `[[:xdigit:]]`.
They go inside brackets (`[[:digit:]]`, not `[:digit:]`). Ranges like `[a-z]`
follow the locale's character order; classes ask the locale what is a letter,
digit or space, so `[[:lower:]]` finds `é` in a UTF-8 locale and `[a-z]`
doesn't.

## space-vs-blank
`[[:space:]]` vs `[[:blank:]]`?
---
- `[[:blank:]]`: space and tab, the characters that separate words on a line.
- `[[:space:]]`: those plus newline, `\r`, vertical tab and form feed.

Line tools (grep, sed) never see the newline, so the difference shows up as
`\r` (CRLF files) in grep and sed, and as the newline in tr.

## print-graph-cntrl (medium)
`[[:print:]]`, `[[:graph:]]` and `[[:cntrl:]]`?
---
- `[[:cntrl:]]`: control characters, ASCII 0-31 and 127. Tab, newline, `\r`
  and escape are all in it.
- `[[:graph:]]`: visible characters (no space).
- `[[:print:]]`: `[[:graph:]]` plus space.

`[^[:print:]]` finds lines holding anything invisible except spaces.

## punct-alnum-xdigit
`[[:punct:]]`, `[[:alnum:]]`, `[[:xdigit:]]`?
---
- `[[:alnum:]]`: letters and digits, `[[:alpha:]]` + `[[:digit:]]`.
- `[[:punct:]]`: visible characters that are neither, in ASCII
  ``!"#$%&'()*+,-./:;<=>?@[\]^_`{|}~``. `_` is in it; space is not.
- `[[:xdigit:]]`: `0-9a-fA-F`.

## negated-class (medium)
How do you say "not a digit" and "a letter, `_` or `-`" with classes?
---
Classes are items inside a bracket expression, so they combine and negate
like any item: `[^[:digit:]]`, `[[:alpha:]_-]`. In a bracket, `]` is literal
only first (`[]x]`, `[^]x]`), `-` only first or last, `^` anywhere but first.

## class-without-brackets (react)
What does `grep '[:space:]'` do?
---
GNU grep and sed stop with "character class syntax is [[:space:]], not
[:space:]". POSIX reads it as a bracket listing `: s p a c e`, and that is
what gawk silently does: `gsub(/[:digit:]/, "")` deletes letters. The class
needs its own brackets inside the bracket: `[[:space:]]`.

## shorthand-escapes (medium)
Do `\s`, `\w` and `\d` work in plain grep?
---
`\s` (`[[:space:]]`), `\S`, `\w` (`[_[:alnum:]]`) and `\W` are GNU extensions
that grep, sed and gawk accept. `\d` is not one: grep matches the letter
`d` (newer versions also warn about the stray `\`). POSIX scripts use the
classes.

## word-boundaries (medium)
`-w` vs `\b` vs `\<` `\>`?
---
- `-w`: the match must have non-word characters (or line edges) on both
  sides. Word characters are letters, digits and `_`, so `-w cat` misses
  `my_cat` but finds `cat` in `cat-dog`.
- `\b`: a word boundary; `\<` / `\>`: start / end of a word (GNU).

## multiple-patterns
How do you give grep several patterns?
---
- `-e A -e B`: each `-e` adds one (also protects a pattern starting with `-`).
- `-f FILE`: one pattern per line from a file (`-f -` reads stdin).
- `-E 'A|B'`: alternation in one regex.

A line is selected if any pattern matches.

## case
`-i` vs `--no-ignore-case` vs `(?i)`?
---
`-i` (`--ignore-case`) ignores case in pattern and data. `--no-ignore-case`
turns it off again (handy after an alias). With `-P`, `(?i)` inside the
pattern does it for part of a regex.

## count-list
`-c`, `-l`, `-L`, `-o`, `-q`: what does each print?
---
- `-c`: the number of matching lines (per file).
- `-l` / `-L`: only the names of files with / without a match.
- `-o`: each matched part on its own line.
- `-q`: nothing; the exit status says whether anything matched.

## exit-status (react)
What are grep's exit statuses?
---
0: a line was selected. 1: no line selected. 2: an error (missing file, bad
regex), even if other files matched (unless `-q` already found a match).
`set -e` scripts die on a `grep` that simply finds nothing.

## max-count (medium)
What does `-m N` do with several files and with `-A`?
---
Stops reading each file after N matching lines, then goes on to the next file.
Trailing context (`-A`) after the last match is still printed.

## file-names
`-H` vs `-h`, and when does grep print file names by itself?
---
With more than one file (or `-r`), each line is prefixed `file:`. `-H` forces
the prefix even for one file (`find ... -exec grep -H x {} \;`), `-h` drops it.

## line-prefixes (medium)
What do `-n`, `-b` and `-T` add to each output line?
---
- `-n`: the line number.
- `-b`: the byte offset of the line (with `-o`, of the match).
- `-T`: a tab after the prefixes, so the text lines up.

## context
`-A`, `-B`, `-C` and the `--` lines?
---
`-A N` after, `-B N` before, `-C N` (or `-N`) both. Groups that don't touch
are separated by `--`; `--no-group-separator` removes it,
`--group-separator=SEP` changes it.

## recursive
`-r` vs `-R`?
---
Both search folders recursively. `-r` follows symlinks only when they are
named on the command line; `-R` (`--dereference-recursive`) follows every
symlink it meets. With no file, `-r` searches `.`.

## include-exclude
What do `--include`, `--exclude`, `--exclude-dir` and `--exclude-from` match?
---
Globs on names during recursion: `--include='*.c'` keeps only matching files,
`--exclude='*.min.js'` skips files, `--exclude-dir=.git` skips folders at any
depth, `--exclude-from=FILE` reads globs from a file. The glob matches the
base name, not the path.

## binary (medium, react)
What do "binary file matches", `-a`, `-I` and `--binary-files` mean?
---
A file with NUL bytes (or bytes invalid in the locale) counts as binary: grep
prints only "binary file matches". `-a` (`--binary-files=text`) prints the
lines anyway; `-I` (`--binary-files=without-match`) skips such files.

## null-separated (medium)
`-z` vs `-Z` in grep?
---
- `-z` (`--null-data`): input and output lines end in NUL instead of newline,
  so a "line" can span many lines of text.
- `-Z` (`--null`): put a NUL after each file name (`grep -lZ x * | xargs -0`).

## color (medium)
`--color=auto` vs `always`, and `GREP_COLORS`?
---
`auto` colours only when writing to a terminal; `always` also into pipes
(then `less -R` shows it, but other tools see escape codes). `GREP_COLORS`
sets the colours (`ms=01;31` for matches).

## dash-pattern (react)
How do you search for a pattern that starts with `-`?
---
`grep -e -v file` or `grep -- -v file`. Quotes don't help: the shell removes
them, and grep still sees an option.

## empty-pattern (hard, react)
What does an empty pattern match, and what does an empty pattern file match?
---
`grep ''` matches every line (the empty string is everywhere), and so does a
pattern file with an empty line in it. An empty pattern file (`-f /dev/null`)
matches nothing.

## backrefs (medium)
What is a back-reference?
---
`\1`..`\9` match the exact text a group captured earlier: `\b(\w+) \1\b`
finds doubled words. Groups are `\(...\)` in BRE, `(...)` in ERE and PCRE.

## pcre-tools (hard)
`\K`, lookahead and lookbehind in `grep -P`?
---
- `\K`: forget what matched so far, so `-o` prints only what follows.
- `(?=X)` / `(?!X)`: followed / not followed by X.
- `(?<=X)` / `(?<!X)`: preceded / not preceded by X (fixed length).

None of them consume text, so `-o` prints only the main part.

## line-buffered (hard)
What does `--line-buffered` do?
---
Flushes each output line at once. Without it grep buffers when writing to a
pipe, so `tail -f log | grep x | other` shows lines in bursts.

## label (hard)
What does `--label=NAME` do?
---
Names standard input in the output: `gzip -dc a.gz | grep -H --label=a.gz x`
prints `a.gz:line`.
