# mkdir

## options
`mkdir -p`, `-m`, `-v`?
---
- `-p`: create missing parents, no error if it exists.
- `-m MODE`: set the mode at creation (umask ignored); with `-p` only the last
  folder gets it.
- `-v`: print each folder created.

## braces (medium)
How do you create several folders in one go?
---
`mkdir -p proj/{src,docs,test/unit}`: the shell expands the braces into three
paths before mkdir runs (bash, zsh; not POSIX sh).
