# xargs (GNU findutils)

## what-for
What problem does xargs solve?
---
It turns lines of input into command-line arguments: `find ... | xargs rm`.
Many commands take names only as arguments, not on stdin. xargs also packs
as many arguments into each run as the kernel allows (`ARG_MAX`, see
`xargs --show-limits`), so a huge list never hits "Argument list too long".

## splitting (react)
How does plain xargs split its input?
---
On blanks and newlines, and it reads single quotes, double quotes and
backslashes the way a shell would. So `my file.txt` becomes two arguments,
and a lone `'` in a name stops it with "unmatched single quote" (exit 1).

## split-options
Which options change how xargs splits its input?
---
- `-0` (`--null`): items end with NUL; quotes and blanks are plain text. Pair
  with `find -print0`, `grep -Z`, `git ls-files -z`.
- `-d '\n'` (`--delimiter`): items end with that one character, quotes plain.
  Fine for names one per line (no newlines in them).
- `-a FILE`: read the items from FILE instead of stdin.

## empty-input (react)
What does `find ... | xargs rm` do when find finds nothing?
---
GNU xargs still runs the command once, with no arguments: `rm` then
complains "missing operand" (and commands like `ls` or `grep pat` act on the
current folder or stdin). `-r` (`--no-run-if-empty`) skips the run. BSD and
macOS xargs skip it by default and accept `-r` as a no-op.

## n-and-L
`xargs -n 2` vs `xargs -L 2`?
---
- `-n N`: at most N arguments per run, however they were spread over lines.
- `-L N`: at most N input lines per run, each line still split into
  arguments (`a b` and `c d` with `-L 1` run `cmd a b`, then `cmd c d`).

## replace
What does `xargs -I {}` do?
---
Runs the command once per input line, with every `{}` replaced by the whole
line: `xargs -I {} mv {} {}.bak`. The token is your choice (`-I %`). Leading
blanks are stripped, trailing ones kept, and quotes are still parsed unless
you add `-0` or `-d '\n'`. One run per line, so it is slow on big lists.

## parallel (medium)
How do you run several commands at once with xargs?
---
`-P N` (`--max-procs`): up to N runs at the same time (`-P 0`: as many as
possible). Pair it with `-n` or `-L` so each run gets a share of the list:
`xargs -0 -P 4 -n 1 gzip`. Outputs of parallel runs can interleave.

## trace
How do you see or confirm what xargs is about to run?
---
- `-t` (`--verbose`): print each command line to stderr before running it.
- `-p` (`--interactive`): print it and ask y/n first (reads the answer from
  the terminal).
- `-o` (`--open-tty`): give the command the terminal as stdin, so
  interactive programs work: `xargs -o vim`.

## exit-codes (medium)
Which exit status does GNU xargs return?
---
- 0: every run exited 0.
- 123: some run exited 1 to 125 (xargs carries on with the rest).
- 124: a run exited 255; xargs stops at once.
- 125: a run was killed by a signal, or xargs itself failed.
- 126: the command couldn't be run; 127: not found.

## limits (hard)
Which options limit the size of one xargs run?
---
- `-s N`: at most N bytes of command line per run.
- `-x`: with `-n`, `-L` or `-s`, stop (exit 1) if an item can't fit, instead
  of running with fewer.
- `-E STR`: stop reading input at a line equal to STR (`-E STOP`).
- `--show-limits`: print the limits on this system. The real ceiling is the
  kernel's `ARG_MAX` for argv plus the environment.

## default-command
What runs when you give xargs no command?
---
`echo`. `printf 'a\nb\n' | xargs` prints `a b` on one line, which is a quick
way to join lines (and to squeeze blanks).

## find-exec-plus (medium)
When do you need xargs instead of `find -exec cmd {} +`?
---
`-exec ... +` already batches arguments safely. Reach for xargs when the list
comes from something other than find (grep -l, git, a file), when you need
`-P` for parallel runs, or `-n`/`-L` to control the batch size.
