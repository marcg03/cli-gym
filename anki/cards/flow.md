# Shell grammar: grouping commands

## brace-words
Why does bash accept `(echo hi)` but not `{echo hi;}`?
---
`(` is an operator: the shell splits it off wherever it stands. `{` is a
reserved word, like `if`: it counts only as a whole word where a command can
start, so it needs a space after it. `{echo` is just the name of a command, no
group opens, and bash stops at the `}`: *syntax error near unexpected token*.

- `type {` in bash says *shell keyword*.
- It is all bash's parser (userspace). The line fails before anything on it runs.

## brace-end (react)
In bash, `{ echo hi }` never finishes: the prompt waits for more input. Why?
---
`}` is a reserved word too, so it closes the group only where a command can
start. After `echo hi` it is one more argument to echo. End the last command
first, with `;` or a newline: `{ echo hi; }`.

`( echo hi )` needs no `;`, because `)` is an operator.

## brace-vs-paren
What is the difference between `{ x=2; cd /tmp; }` and `( x=2; cd /tmp )`?
---
`{ }` runs in the current shell: `x` and the new folder stay. `( )` runs in a
subshell, a forked copy of the shell: both are lost when it ends.

`exit` follows the same rule: in `{ }` it ends your shell, in `( )` only the
subshell.

## loop-is-a-group
How do you send the output of a whole `for` loop to one file or one pipe? Does
it need braces?
---
Put it after `done`: `for f in *; do ...; done > out.txt`, or `done | sort`. No
braces: `do ... done` already groups the commands, and the loop counts as one
command. The same goes for `if ... fi`, `while ... done` and `case ... esac`.

`echo a; echo b | wc -l` counts only `b`. Plain commands do need the group:
`{ echo a; echo b; } | wc -l`.

## brace-in-pipe (medium, react)
`x=1; { x=2; } | cat; echo $x` prints 1, though `{ }` runs in the current
shell. Why?
---
The pipe, not the braces: bash runs each side of a pipe in its own process, so the
group gets a subshell and its `x` is lost. The same happens to a loop in
`for ...; done | cat`. With `> file` instead of a pipe there is no subshell, and
`x` stays 2.
