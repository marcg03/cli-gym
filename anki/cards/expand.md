# Shell expansion

## eager
In `(( $(wc -l < queue.txt) > 10 ))`, when does `wc` run?
---
First: the shell expands the whole command (parameters, command
substitution, arithmetic) before it runs or evaluates it. Expansion is
never lazy; inside `(( ))` the text is expanded like a double-quoted
string, then evaluated as arithmetic.

## arith-short-circuit (medium, react)
Does `(( 0 && $(cmd) ))` run `cmd`?
---
Yes, in bash and zsh: `$(cmd)` is expanded before the arithmetic `&&`
is evaluated, so the short-circuit comes too late. Between commands,
`false && cmd` never expands or runs the right side.
