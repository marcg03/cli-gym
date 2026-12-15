# head

## counts
`head -n N`, `-n -N`, `-c N`, `-c -N`?
---
- `-n N`: the first N lines (10 by default); `-n -N`: all but the last N.
- `-c N`: the first N bytes; `-c -N`: all but the last N bytes.

Suffixes work: `-c 1K`, `-c 2M`.

## headers
What does head print with several files, and how do you change it?
---
A `==> name <==` header before each file, blank lines between. `-q` drops
the headers, `-v` adds one even for a single file. Same for `tail`.

## pipe-exit (hard, react)
Why can `cmd | head -n 1` make `cmd` die with SIGPIPE?
---
head exits after its line; the next write by `cmd` to the closed pipe gets
SIGPIPE (the kernel's), which kills it quietly. Under `set -o pipefail` the
pipeline then fails with status 141. Normal, but it surprises scripts.
