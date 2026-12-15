# less

## move
Which keys move around in less?
---
- `j`/`k` (or Enter, arrows) one line, `d`/`u` half a screen, Space/`f` and
  `b` a full screen.
- `g` (or `<`) start, `G` (or `>`) end.
- A number first: `10j` ten lines, `100g` line 100, `50%` (or `50p`) half way.
- `q` (or `:q`, `ZZ`) quits, `h` shows every key.

## search
How do you search in less?
---
`/pattern` forward, `?pattern` backward, `n` next, `N` previous in the
other direction. Patterns are regexes; `^R` right after `/` makes it literal.
`ESC u` toggles the highlighting off and on. Searches start below the top
line, and a match is shown as the new top line.

## search-modifiers (medium)
What do `!`, `^K`, `*` and `@` do right after `/` in less?
---
- `!` (or `^N`): find lines that do NOT match.
- `^K`: highlight matches but don't move.
- `*` (or `^E`): search across all the files on the command line.
- `@` (or `^F`): start at the first line of the first file.

## case (react)
In less started with `-i`, `/Error` doesn't find `error two`. Why?
---
`-i` is smart case: a pattern in lower case ignores case, a pattern with
capitals stays case-sensitive. `-I` ignores case always. Type `-i` or `-I`
inside less to toggle them.

## filter
How do you show only matching lines in less?
---
`&pattern`: hide every line that doesn't match (like a live grep). `&!pattern`
hides the matching ones instead. `&` then Enter shows everything again.

## marks
How do you mark a place in less and come back to it?
---
`m` plus a letter sets a mark at the top line (`ma`); `'` plus the letter
jumps back (`'a`). `''` returns to where you were before the last big jump
(search, `G`, `g`).

## pipe-save
How do you get text out of less without quitting?
---
- `s FILE`: save the whole input to FILE, only when reading a pipe (`cmd |
  less`); a file gives "Input is not a pipe".
- `| m cmd`: pipe from mark m through the current screen to a shell command.
  `|$` pipes from the top of the screen to the end of the file, `|^` from the
  start of the file through the screen.
- `!cmd`: run a shell command (`!!` repeats it, `%` is the current file).

## edit
How do you jump from less into an editor?
---
`v` opens the current file in `$VISUAL` (or `$EDITOR`, then vi) at the line
you are looking at; quitting the editor returns to less. It doesn't work on
piped input.

## files
How do you work with several files in one less?
---
`less a.log b.log`: `:n` next file, `:p` previous, `:e FILE` opens another,
`:x` back to the first, `:d` drops the current one from the list. `=` (or
`^G`) shows which file, the lines on screen and how far you are.

## follow
How do you follow a growing file in less?
---
`F` inside less (or `less +F file`): keep reading as the file grows, like
`tail -f`. `^C` stops following and gives you normal less back, so you can
search the history and press `F` again. Better than `tail -f` when you need
to look back.

## toggle-options
How do you change a less option without restarting it?
---
Type `-` and the option letter: `-S` toggles line chopping, `-N` line
numbers, `-i` case. `_` and a letter shows an option's current setting.
Every command-line option works this way.

## chop-numbers
What do `-S` and `-N` do?
---
- `-S` (`--chop-long-lines`): cut long lines at the edge instead of wrapping;
  scroll sideways with the right and left arrows. For wide tables, CSV, logs.
- `-N` (`--LINE-NUMBERS`): line numbers in front of each line.

## colors (react)
`grep --color=always x f | less` shows `ESC[01;31m` garbage. What fixes it?
---
`less -R`: pass ANSI color escapes through and draw them as colors. `-r`
passes every control character raw, which can scramble the screen; prefer
`-R`. Tools that pipe to less for you (git, systemd) set `-R` themselves.

## quit-if-short
What do `-F` and `-X` do?
---
- `-F` (`--quit-if-one-screen`): exit at once if everything fits on one
  screen, printing it like cat.
- `-X` (`--no-init`): don't switch to the terminal's alternate screen, so the
  text stays visible after you quit. Old less (before 530) needed `-X` for
  `-F` to show short output at all.

## start-options
How do you open less at a position?
---
- `+G` at the end, `+50` at line 50, `+/pattern` at the first match (same as
  `-p pattern`), `+F` following.
- A `+` command runs for the first file; `++cmd` runs for every file.
- Example: `less +G /var/log/syslog`, `less -p ERROR app.log`.

## less-env (medium)
What is the `LESS` environment variable?
---
Default options for every less run, as if typed first:
`export LESS='-R -i -S -F -X'`. Options on the command line come after and
win. git runs its pager with `LESS=FRX` when LESS is unset, systemd with
`SYSTEMD_LESS=FRSXMK`.

## pager-vars (medium)
Which variables decide that less is the pager, and for what?
---
`PAGER` for most tools (git, man, psql...), with tool-specific overrides:
`MANPAGER` for man, `GIT_PAGER` or `core.pager` for git, `SYSTEMD_PAGER`.
Setting one to `cat` (or using the tool's `--no-pager`) turns paging off.

## lessopen (hard)
What are `LESSOPEN` and lesspipe?
---
`LESSOPEN='|lesspipe.sh %s'` runs a preprocessor on each file before less
shows it, so `less file.tar.gz` lists the archive and `less x.pdf` shows the
text. `%s` is the file name; `|` means the script writes to a pipe. `-L`
(`--no-lessopen`) turns it off for one run.

## history-keys (hard)
Where does less keep its history and custom keys?
---
- Search and shell history: `~/.lesshst` (or `$XDG_STATE_HOME/lesshst`);
  `LESSHISTFILE=-` turns it off.
- Key bindings and variables: a lesskey source file, `~/.config/lesskey` (or
  `~/.lesskey`), read directly by less 582 and later; older ones needed it
  compiled with the `lesskey` command.

## exit-keys (medium)
Which options make less quit on its own?
---
- `-e`: quit the second time you reach the end; `-E`: the first time.
- `-F`: quit if the input fits on one screen.
- `-K`: quit on `^C` (normally it only stops what is running, like `F`).
- `--mouse`: let the mouse wheel scroll (and stop the terminal's own
  selection, unless you hold Shift).
