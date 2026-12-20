# tr

## stdin-only (react)
Why does `tr a b file.txt` fail with "extra operand"?
---
tr reads only standard input and takes two sets, no file names: `tr a b <
file.txt`. To change a file, write to a temporary file and `mv` it back.

## sets
How are tr's sets written?
---
Plain characters (`abc`), ranges (`a-z`), classes (`[:upper:]`, `[:digit:]`,
`[:space:]`, `[:alnum:]`, `[:punct:]`), escapes (`\n`, `\t`, `\\`, `\0`,
`\NNN` octal), and repeats in set 2 (`[x*]` fills, `[x*5]`). The n-th
character of set 1 maps to the n-th of set 2.

## padding (medium, react)
What does `tr abc x` do, and `tr -t abc x`?
---
GNU tr pads a short set 2 by repeating its last character: `abc` all become
`x`. `-t` truncates set 1 to set 2's length instead: only `a` becomes `x`.

## options
`-d`, `-s`, `-c`?
---
- `-d SET`: delete those characters.
- `-s SET`: squeeze runs of the same character into one (`tr -s ' '`).
- `-c`: use the complement of set 1: `tr -cd '0-9\n'` keeps only digits and
  newlines; `tr -cs '[:alnum:]' '\n'` puts each word on its own line.

## bytes (hard, react)
Why does `tr 'é' 'e'` turn `héllo` into `heello`?
---
GNU tr works on bytes, not characters: `é` is two bytes in UTF-8, set 2 is
padded to two `e`s, and each byte becomes an `e`. Use `sed 's/é/e/g'` for
multibyte text.

## class-brackets (react)
Why does `tr -d '[[:digit:]]'` also delete `[` and `]`?
---
tr's sets are character lists, not regexes, and a class is written
`[:digit:]` with single brackets. The extra brackets are added to the list
as plain characters. grep, sed and awk are the reverse: `[[:digit:]]`.

## classes-are-bytes (hard, react)
Why does `tr '[:lower:]' '[:upper:]'` turn `école` into `éCOLE`?
---
GNU tr works on single bytes, and its classes only know ASCII; `é` is two
bytes in UTF-8 and matches no class. `tr -cd '[:print:]\n'` deletes every
non-ASCII letter for the same reason. Use `sed 's/.*/\U&/'` or `awk
'{ print toupper($0) }'` (gawk) for UTF-8 text.

## crlf (react)
How do you strip Windows line endings?
---
`tr -d '\r' < in > out` deletes every carriage return; `sed -i 's/\r$//' f`
only those at line ends. Symptom: `$'\r': command not found` from bash, or a
regex with `$` that never matches.
