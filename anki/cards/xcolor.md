# Color across tools

## when
`--color=auto`, `always`, `never`?
---
`auto` colors only when stdout is a terminal (the usual alias: `ls
--color=auto`), so pipes and files get plain text. `always` forces codes into
pipes (`grep --color=always | less -R`). `never` turns it off. Same words in
ls, grep, diff, rg, fd, `ip -c=`, `git --color=` (log, diff).

## per-tool
Turn color off when the flag differs?
---
jq `-M` (and `-C` to force), git `-c color.ui=never` or `--no-color`,
systemd tools `SYSTEMD_COLORS=0`, `ip` without `-c`, tree `-n`, `less` shows
raw codes unless `-R`. Many tools honor `NO_COLOR=1`
(systemd tools, jq 1.7+, fd); git and grep don't.

## no-color (medium, react)
`NO_COLOR=1` but the output still has color codes. Why?
---
`NO_COLOR` is a convention, not a standard: each program decides. git and
grep ignore it; use their own flag. Some tools color even into
pipes and ignore it entirely: `nix profile history` does; strip codes with
`sed 's/\x1b\[[0-9;]*m//g'`.

## strip
Remove color codes from text?
---
`sed 's/\x1b\[[0-9;]*m//g'` (GNU sed). `less -R` shows them as colors, `cat
-v` shows `^[[31m`, `ansifilter` and `col -b` (backspaces only) exist too.

## terminal-or-not (hard)
How does a tool know whether to color, and how to fool it?
---
It checks `isatty(1)` (and often `TERM` is not `dumb`). `script -qc 'cmd'
/dev/null` or `unbuffer cmd` give it a pseudo-terminal, so `auto` colors even
when you pipe the result.
