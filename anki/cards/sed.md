# sed

## cycle
How does sed process its input?
---
For each line: read it into the pattern space (without its newline), run the
whole script on it, print the pattern space (unless `-n`), then go to the next
line. A second buffer, the hold space, survives from one line to the next.

## n-and-p
What do `-n` and `p` do, and why does `sed p` print every line twice?
---
`-n` turns off the automatic print at the end of each cycle; `p` prints the
pattern space now. Without `-n`, `p` prints a line and then the automatic
print prints it again.

## addresses
What can stand before a sed command as an address?
---
- `5`: line 5. `$`: the last line.
- `/re/`: lines matching the regex (`\%re%` with another delimiter).
- `first~step`: every step-th line from first (GNU).
- none: every line.

## ranges (medium)
What range forms does sed have?
---
- `a,b`: from a to b, each a line number, `$` or `/re/`.
- `a,+N`: a and the N lines after it.
- `a,~N`: from a up to the next line number that is a multiple of N.
- `0,/re/`: from the start to the first match, even on line 1 (GNU).

A range ending in `/re/` looks for the end from the line after the start.

## negate
What does `!` after an address do?
---
Runs the command on every line the address doesn't select: `/^#/!d` deletes
all but comments, `$!N` runs N except on the last line.

## braces (medium)
How do you run several commands on one address?
---
Group them in braces, separated by `;` or newlines: `/start/,/end/{s/a/b/;
/x/d}`. Groups can nest.

## s-flags
What flags does `s///` take?
---
- `g`: every match; `N`: only the Nth; `Ng`: the Nth and later (GNU).
- `p`: print if replaced (with `-n`); `w FILE`: write if replaced.
- `i` / `I`: ignore case (GNU); `m` / `M`: multi-line `^` `$` (GNU).
- `e`: run the result as a command and use its output (GNU).

## replacement-specials (medium)
What is special in the replacement part of `s///`?
---
- `&`: the whole match; `\1`..`\9`: groups.
- `\n`: a newline (GNU).
- `\U`, `\L` until `\E`; `\u`, `\l` for the next character (GNU).
- `\&`, `\\` and `\/` (the delimiter) for the characters themselves.

## delimiter
Can `s` use something other than `/`?
---
Any character: `s|/usr/local|/opt|g`, `s#a#b#`. In an address, start with a
backslash: `\|/usr|d`.

## bre-ere
`sed` vs `sed -E` (or `-r`)?
---
Default is basic regex: `+ ? ( ) { } |` are literal unless backslashed
(`\(...\)`, `\+`, `\|` as GNU extensions). `-E` switches to extended regex,
where they are operators. `\n` matches a newline inside the pattern space.

## empty-regex (medium)
What does an empty regex `//` mean in sed?
---
The last regex used, in an address or in `s`: `/^port=/s//#port=/` reuses
`^port=`. Saves repeating a long pattern.

## commands-basic
`d`, `p`, `q`, `Q`, `=`, `l`?
---
- `d`: delete the pattern space, start the next cycle (nothing printed).
- `p`: print it now.
- `q`: print it and quit; `Q`: quit without printing (GNU). Both take an exit
  code: `q5`.
- `=`: print the line number.
- `l`: print it unambiguously (`\t`, `\001`, `$` at the end).

## insert-append
`i`, `a` and `c` in sed?
---
- `i text`: print text before the line.
- `a text`: print text after the line.
- `c text`: replace the line with text; on a range, the whole range becomes
  one copy of text.

GNU accepts the one-line form `a text`; POSIX needs `a\` and the text on the
next line. Leading spaces are kept after `a\`.

## y-command (medium)
What does `y/abc/xyz/` do?
---
Transliterates characters, like `tr`: every `a` becomes `x`, `b` `y`, `c` `z`.
Both lists must be the same length; no ranges, no regex.

## files
`r`, `R`, `w`, `W` in sed?
---
- `r FILE`: print FILE's contents after the current line.
- `R FILE`: print the next line of FILE after the current line.
- `w FILE`: write the pattern space to FILE.
- `W FILE`: write its first line to FILE (GNU).

`w` files are created (empty) when sed starts, even if nothing is written.

## multiline (hard)
`n` vs `N`, and `P` vs `D`?
---
- `n`: print the pattern space (unless `-n`), replace it with the next line.
- `N`: append a newline and the next line to the pattern space.
- `P`: print up to the first newline.
- `D`: delete up to the first newline, restart the cycle without reading a
  new line (if anything is left).

`$!N;P;D` is the sliding two-line window used to compare neighbour lines.

## hold-space (hard)
`h`, `H`, `g`, `G`, `x`?
---
- `h` / `H`: copy / append (with a newline) the pattern space to the hold
  space.
- `g` / `G`: copy / append the hold space to the pattern space.
- `x`: swap them.

`sed -n '1!G;h;$p'` reverses a file (tac); `1{h;d};$G` moves line 1 to the end.

## branches (hard)
`:label`, `b`, `t`, `T`?
---
- `:a` defines label a.
- `b a`: jump to a (no label: to the end of the script).
- `t a`: jump if an `s` succeeded since the last input line or `t`.
- `T a`: jump if none did (GNU).

`:a;N;$!ba;s/\n/,/g` reads the whole file, then joins it with commas.

## in-place
`-i` vs `-i.bak` (and `-i` on macOS)?
---
`-i` edits the file in place (writes a temporary file, renames it over the
original); `-i.bak` keeps the original as `file.bak`. BSD/macOS sed needs an
argument: `sed -i '' ...`. GNU sed would read `-i ''` as no suffix plus a
script `''`.

## in-place-links (medium, react)
What does `sed -i` do to symlinks and hard links?
---
It renames a new file over the name: a symlink becomes a plain file (the
target is untouched), and a hard link is split (the other names keep the old
content). `--follow-symlinks` edits a symlink's target. Ownership and mode
are copied, but not every attribute.

## separate (medium)
What does `sed -s` change with several files?
---
Each file gets its own line numbers and its own `$` (last line); without
`-s`, sed reads all files as one long stream. `-i` implies `-s`. `F` prints
the file name.

## null-data (medium)
What does `sed -z` do?
---
Splits input on NUL bytes instead of newlines. A file with no NUL is one big
"line", so `sed -z 's/\n/,/g'` can replace newlines, and NUL-separated lists
from `find -print0` can be edited.

## multiple-scripts
`-e`, `-f` and `;` in sed?
---
`-e script` adds a script piece (repeatable); `-f file` reads the script from a
file (`#!/usr/bin/sed -f` scripts). `;` separates commands on one line, but not
after `a`, `i`, `c`, `r`, `w` or labels, which take the rest of the line.

## debug (hard)
What does `sed --debug` print?
---
The script in canonical form, then for each input line the pattern space and
every command as it runs (GNU 4.6+). Useful for branches and hold space.

## unbuffered (hard)
What do `-u` and `--posix` do?
---
`-u` reads and writes without buffering (line by line in pipes: `tail -f log |
sed -u ... | other`). `--posix` turns off GNU extensions to test portability.

## special-in-var (medium, react)
Why does `sed "s/X/$val/"` break when `$val` holds a path or `&`?
---
The shell pastes the value into the script before sed runs: a `/` ends the
replacement early ("unknown option to s"), a `&` inserts the match. Escape
first, e.g. `${val//\//\\/}`, or use a delimiter `val` can't contain.

## line-end-cr (medium, react)
`s/foo$/bar/` misses lines that clearly end in foo. Why?
---
The file has Windows line endings: each line ends in `\r` before the newline,
so `$` comes after `\r`. `sed -n l` shows `foo\r$`. Strip them with
`sed 's/\r$//'`.
