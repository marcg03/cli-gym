# Bash

## printf-loop
`printf '%s-%s\n' a b c d` has two `%s` but four arguments. What does it print,
and how many times does printf run?
---
`a-b`, then `c-d`. printf runs once and loops inside: while arguments are left
over, it starts the format again with the next ones.

That is printf itself (userspace), not the shell: the bash builtin and
`/usr/bin/printf` both do it. A format with no `%` is printed only once.

## printf-missing (react)
`printf '%05d\n' $(cat ids.txt)` prints `00000` when `ids.txt` is empty. Why?
---
The empty `$(...)` leaves no argument at all, and printf always goes through
the format at least once. A missing argument counts as 0 for a number and as an
empty string for `%s`, with no error and exit code 0. The same rule fills an
incomplete last round: `printf '%s-%s\n' a b c` ends with `c-`.

If the input can be empty, test for it first: `[ -s ids.txt ]`.

## printf-one-argument (react)
`printf '%d\n' $(cat ids.txt)` prints every number, but with quotes,
`"$(cat ids.txt)"`, it says *invalid number*. Why?
---
Unquoted, the shell splits the output at spaces and newlines, and printf gets
one argument per number. Quoted, the whole file is a single argument, newlines
included, and that isn't a number.

The shell makes the arguments, printf only loops over the ones it gets. Quoting
is still the right habit for a single value, such as a file name with spaces.

## printf-octal (medium, react)
In bash, `printf '%d\n' 00042` prints 34, and `08` is an error. Why?
---
A leading zero means octal, as in C: 42 in base 8 is 34, and 8 isn't an octal
digit. `$(( ))` reads numbers the same way. So zero-padded output is for
people: don't feed it back in as a number.

To read it as decimal in bash, name the base: `$(( 10#00042 ))` is 42.

## printf-elsewhere (medium)
Give one `%d` two numbers: what do printf in the shell, in awk and in C do with
the second?
---
- Shell: prints it too, by going through the format again.
- awk and C: ignore it (gcc warns with `-Wall`). To repeat, write the loop.

With too few arguments, the shell fills in 0 or an empty string, gawk and mawk
stop with an error, and in C it is undefined behaviour.
