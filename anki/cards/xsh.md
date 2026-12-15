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
