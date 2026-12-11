# zsh

## print
What is zsh's `print`?
---
A builtin from ksh, like a richer echo: escapes are processed by default,
with flags for raw output, separators, sorting, columns, history and more.
Documented in `man zshbuiltins`.

## print-r
What does `print -r` do?
---
Prints the arguments raw, ignoring echo's escape sequences: `print -r --
"$var"` prints a value as is.

## print-separators (medium)
What do `print -n`, `-l` and `-N` change?
---
`-n` no trailing newline, `-l` one argument per line, `-N` arguments
separated and terminated by NUL bytes.

## print-empty-list (hard, react)
`print -l -- $files` prints an empty line when the list is empty. What prints
nothing for an empty list?
---
`print -rC1 -- $files`: one column, nothing for no arguments. With `-N`:
`print -rNC1 --`.

## print-f-p (medium)
What do `print -f` and `print -P` do?
---
`-f FORMAT` formats like printf; `-P` expands prompt sequences (`%F{red}`,
`%~`, `%n`) in the arguments.

## print-sort-columns (medium)
Which print flags sort and arrange in columns?
---
`-o` ascending, `-O` descending, `-i` with them ignores case; `-c` in columns,
`-C N` in N columns (`-a` fills across first).

## print-targets (hard)
Where can print send its output instead of standard output?
---
`-u N` to file descriptor N, `-v NAME` into a variable, `-s` into history
(each argument one word), `-z` onto the line editor's buffer, `-p` to the
coprocess.
