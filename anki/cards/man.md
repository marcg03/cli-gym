# man

## sections
What are the man page sections 1 to 8?
---
1 commands, 2 system calls, 3 library functions, 4 devices (files in /dev),
5 file formats and config files, 6 games, 7 overviews and conventions,
8 admin commands.

## notation
What does `crontab(5)` mean in documentation?
---
The man page `crontab` in section 5 (the file format, not the command):
`man 5 crontab`.

## section-suffixes (medium)
What are sections like `3p`, `3am` or `1ssl`?
---
Sub-sections: a section number plus a suffix naming the source, such as the
POSIX pages (`3p`), gawk's (`3am`) or OpenSSL's (`1ssl`). `man 3p printf`.

## search-order (medium)
Which page does `man NAME` show when several sections have one?
---
The first in man-db's section order, `1 n l 8 3 0 2 5 4 9 6 7`: commands
first. `man -a NAME` shows them all, `man -f NAME` lists them.

## page-layout
Which sections does a man page usually have, in order?
---
NAME, SYNOPSIS, DESCRIPTION, OPTIONS, EXIT STATUS, ENVIRONMENT, FILES,
EXAMPLES, SEE ALSO (and BUGS, AUTHORS).

## synopsis-fonts
In a SYNOPSIS, what do bold and italic text mean?
---
Bold: type it as is. Italic (or underlined on a terminal): replace it with
your value.

## synopsis-marks
In a SYNOPSIS, what do `[ ]`, `...` and `|` mean?
---
`[x]` optional, `x...` may repeat, `a | b` one or the other. `{a|b}` one
of them, required.

## whatis-vs-apropos
What do `whatis` and `apropos` search?
---
Only the index of NAME lines: `whatis` (`man -f`) exact page names,
`apropos` (`man -k`) a regex in names and descriptions. `man -K` searches the
full text of every page.

## index (medium)
Where do whatis and apropos get their data, and what builds it?
---
man-db's index database (`index.db`), built by `mandb`. man itself finds pages
without it, so a new page shows with `man` but not with `apropos` until
`mandb` runs.

## mandb-root (hard, react)
As root, you run `mandb` after adding pages under `~/man`, yet apropos still
doesn't find them. Why?
---
As root with no argument, mandb only updates the system folders listed in
`man_db.conf`. Name the folder (`mandb ~/man`) or use `mandb --user-db`.

## manpath-from-path (medium)
Without `MANPATH`, how does man-db decide where to look?
---
From `PATH`: for each `DIR/bin` it uses `DIR/share/man` or `DIR/man` if it
exists, plus what `MANPATH_MAP` in `man_db.conf` maps it to. `manpath`
prints the result.

## manpath-colon (medium, react)
You set `MANPATH=~/opt/share/man` and now `man ls` finds nothing. Fix?
---
A set MANPATH replaces the default path. An empty part adds it back:
`MANPATH=~/opt/share/man:` (trailing colon).

## man-db-conf (medium)
What do `MANPATH_MAP` and `MANDB_MAP` in `/etc/man_db.conf` set?
---
`MANPATH_MAP bindir mandir`: the pages for programs in bindir.
`MANDB_MAP mandir cachedir`: where the index of mandir lives.

## pager
Which pager does man use, and how do you change it?
---
`MANPAGER`, else `PAGER`, else `less`. `man -P CMD` for one run.
`MANPAGER=cat` prints the whole page.

## manwidth
How do you make man format pages to a given width?
---
`MANWIDTH=N`. Otherwise man uses the terminal's width, or 80 columns when the
output is not a terminal.

## plain-output (medium)
What does man write when its output goes to a pipe or file?
---
Plain text with no pager and no bold or underline (`MAN_KEEP_FORMATTING=1`
keeps them), so `man ls | grep size` works.

## less-search
In man's pager (less), how do you search?
---
`/text` forward, `?text` backward, `n` next match, `N` previous. A leading
`-i` in less (or typing `-i` inside it) makes searches ignore case.

## less-move
In less, how do you go to the top, the end, a page down and a page up?
---
`g` top, `G` end, Space or `f` a page down, `b` a page up. `q` quits, `h`
lists every key.

## less-filter (medium)
In less, how do you show only the lines that match a pattern?
---
`&pattern`: filter the display to matching lines. `&` with an empty pattern
shows all lines again.

## less-marks (hard)
In less, how do you mark a place and jump back to it?
---
`ma` marks the spot as `a`, `'a` jumps back to it. `''` returns to where you
were before the last jump (such as a search).

## help-vs-man
`--help`, `man` and `info`: which is which?
---
`--help`: a quick summary printed by the program itself. `man`: the reference
page. `info`: the full manual, for GNU tools often more complete than the
man page.

## builtin-help (medium, react)
`man cd` shows a page about all shell builtins, or nothing. Where is the help
for `cd`?
---
In the shell itself: bash `help cd` (or SHELL BUILTIN COMMANDS in `man bash`);
zsh `man zshbuiltins` or `run-help cd`. Builtins are not programs, so they have
no page of their own.

## builtin-or-program (medium)
How do you tell whether a command is a builtin, an alias, a function or a
program?
---
`type NAME` (bash and zsh; `type -a` lists every match), zsh also `whence -w
NAME`. Only programs have their own man page.

## zsh-docs (medium)
Where are zsh's builtins and features documented?
---
Split man pages: `zshbuiltins` (builtins), `zshoptions`, `zshexpn`
(expansion), `zshparam`, `zshzle` (line editor), `zshmisc`; `zshall` is all
of them in one, `zshroadmap` the guide. Also `info zsh` where installed.

## run-help (hard)
What is zsh's `run-help`, and why does it often just run man?
---
A function (bound to Alt-H) that shows help for the command on the line: the
builtin's section of zshbuiltins, or the man page. Many setups alias it to
man; `unalias run-help; autoload -Uz run-help` enables the real one.

## where
How do you print the file behind a man page instead of showing it?
---
`man -w PAGE` (`--where`). With no page: the search path.

## local-file
How do you read a man page file that isn't installed?
---
`man -l FILE` (or a path with a slash: `man ./tool.1`).
