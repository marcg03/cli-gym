# Redirections and fd duplication

## dup-operators
What do `>&` and `<&` do, and how are they different from `>` and `<`?
---
They are operators of their own, like `>>`. `>` and `<` open a file by name;
`n>&m` and `n<&m` make fd n a copy of fd m (`dup2(m, n)`), opening nothing.
`>&` is for output fds, `<&` for input fds.

- `2>&1`: stderr becomes a copy of stdout.
- `0<&3` (or `<&3`): stdin becomes a copy of fd 3.

## amp-metachar (medium)
Why does `&` mark an fd copy in `2>&1`? Can a file be named `&1`?
---
`&` is a shell metacharacter (it also runs a command in the background), so the
tokenizer (userspace) reads `>&` as one operator. It is not a path rule: the
kernel allows any byte in a name except `/` and NUL. `2>'&1'` writes to a file
named `&1`.

## stray-1
What does `cmd 2>1` do?
---
Sends stderr to a file named `1` in the current folder, created or truncated
without a warning. Without `&` the word is a file name. `2>&1` is the fd copy.

## left-to-right (medium)
Why does `cmd 2>&1 >out` still print errors on the screen?
---
Redirections run left to right, each a copy at that moment, not a link. `2>&1`
copies where fd 1 points now (the terminal), then `>out` moves only fd 1.
`>out 2>&1` sends both to out.

## close-fd (medium)
What does `n>&-` do, and what happens when the program writes to it?
---
Closes fd n for that command (`close(n)`, done by the shell, userspace). A write to a
closed fd fails with EBADF from the kernel. `cmd 2>&-` loses its error messages
silently, and some programs exit with an error.

## dup-unopened (medium)
What happens with `echo hi >&3` when fd 3 is not open?
---
The shell's `dup2(3, 1)` fails with EBADF, bash prints "3: Bad file
descriptor", and the command doesn't run (exit status 1).

## amp-word (hard)
In bash, what does `cmd >&log` mean, where the word is not a number or `-`?
---
Stdout and stderr both to the file `log`, the same as `&>log`. Bash only: POSIX
sh needs a digit or `-` after `>&` (dash says "Bad fd number").
