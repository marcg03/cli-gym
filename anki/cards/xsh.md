# bash vs zsh

## array-length
What is `${#arr}` in bash and in zsh?
---
bash: the length of element 0 (a bare array name means element 0). zsh: the
number of elements. `${#arr[@]}` is the element count in both.

## bare-name
What is `$arr` (no index) for an array in bash and in zsh?
---
bash: element 0 only. zsh: all elements, like `"${arr[@]}"`. So
`for x in $arr` loops over one value in bash and over every element in zsh.

## index-base
Where do array indexes start in bash and in zsh?
---
bash from 0, zsh from 1 (`$arr[0]` is empty in zsh). Negative indexes count
from the end in both (`${arr[-1]}` is the last).

## ksh-arrays (medium)
How do you make zsh arrays behave like bash's?
---
`setopt ksh_arrays` (also set by `emulate sh` and `emulate ksh`): indexes
from 0, and a bare name means element 0. It is the shell's own parsing, in
userspace.

## brace-group
`{echo hi}`, with no spaces and no `;`: what happens in bash and in zsh?
---
- bash: *{echo: command not found*. `{` and `}` count only as separate words
  where a command can start: `{ echo hi; }`.
- zsh: prints `hi`. It splits off a leading `{`, and `}` closes the group
  even at the end of a command's arguments.

So a group that works at a zsh prompt can break in a bash script.
`{ echo hi; }` works in both.

## brace-argument (medium, react)
`echo }` prints `}` in bash. What does it do in zsh?
---
*parse error near `}'*: zsh reads an unquoted `}` as the end of a group, even
after a command's arguments. Quote it: `echo '}'`. `echo {` is fine in both.

## leading-zero (medium, react)
`printf '%d\n' 010` and `echo $(( 010 ))`: what do they print in bash and in zsh?
---
bash: 8, a leading zero means octal (and `08` is an error). zsh: 10, it reads
decimal unless you `setopt octal_zeroes`. `/usr/bin/printf` prints 8 from
either shell. `$(( 10#010 ))` is 10 in both.

## unquoted-split (medium)
`v='1 2 3'`. How many arguments do unquoted `$v` and `$(echo 1 2 3)` make in
bash and in zsh?
---
- `$v`: three in bash, one in zsh, which doesn't split variables. Ask for it
  with `$=v`.
- `$(echo 1 2 3)`: three in both. zsh still splits command substitutions.
