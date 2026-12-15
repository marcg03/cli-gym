# wc

## counts
`wc -l`, `-w`, `-c`, `-m`, `-L`?
---
- `-l`: newlines.
- `-w`: words (runs of non-blanks).
- `-c`: bytes.
- `-m`: characters (by the locale: UTF-8 `é` is 1 character, 2 bytes).
- `-L`: display width of the longest line.

No option prints lines, words, bytes.

## number-only
How do you get just the number from wc?
---
Read from stdin: `wc -l < file` prints `3`, while `wc -l file` prints
`3 file`. With several files wc adds a `total` line.

## last-line (react)
Why does `wc -l` say 2 for a file with 3 lines?
---
It counts newline characters, and the last line has none. `grep -c ''` or
`awk 'END {print NR}'` count the unterminated last line too.

## files0 (hard)
What does `wc --files0-from=F` do?
---
Reads NUL-separated file names from F (`-` for stdin) instead of the command
line: `find . -name '*.c' -print0 | wc -l --files0-from=-`. No argument
limit, safe with any name.
