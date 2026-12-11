# Option syntax across tools

## short-long
How do short and long options take a value?
---
Short: `-o value` or glued `-ovalue`; flags cluster: `-la` = `-l -a`, and
`-xzf a.tar` = `-x -z -f a.tar` (the value-taking one goes last). Long:
`--output value` or `--output=value`; GNU tools accept any unique prefix
(`--verb` for `--verbose`).

## optional-arg (medium, react)
Why does `sed -i .bak 's/a/b/' f` fail while `sed -i.bak` works?
---
`-i` takes an *optional* argument, and optional arguments must be glued (`-i.bak`,
`--in-place=.bak`): with a space, `.bak` is the next word, here the script.
Other optional ones: `ls --color[=WHEN]`, `grep --color[=WHEN]`, `git log
--abbrev[=n]`, `diff -U`/`--unified[=N]`.

## double-dash
What does `--` do?
---
Ends the options: every word after it is an operand, even `-n` or `--force`.
`rm -- -n`, `grep -- -x f`, `git checkout -- file` (a path, not a branch),
`nix run pkg -- --help` and `ssh host -- cmd` (args for the inner command).

## single-dash-words
Which tools take whole words after a single dash?
---
find (`-name`, `-type`, `-newer`, `-exec`), `java -jar`, `gcc -Wall
-std=c11 -o`, `ps -eo`, `ip -br -c`, `openssl req -new -x509`, `sqlite3
-header`, `xdotool`, X11 programs. There `-name` is one option, never `-n -a
-m -e`.

## dashless
Which tools take options with no dash at all?
---
`dd if= of= bs=` (key=value), old-style `tar xzf a.tar`, BSD-style `ps aux`
(different from `ps -aux`), `ar rcs`, `make VAR=value target`, `env VAR=v
cmd`, `nix-build --arg x 1` (two words), `systemctl set-property unit
Key=value`.

## repeat-vs-last (medium)
Giving an option twice: which wins?
---
Usually the last (`--color=always --color=never` → never). Some add up: `-v
-v` (`-vv`) more verbose in ssh, rsync, curl, nix; `grep -e a -e b` (both);
`--exclude` in rsync and tar (all); `-L` in gcc. `git -c a=b -c a=c`: last.

## env-options (medium)
Options that come from the environment instead of the command line?
---
`GREP_COLORS`, `LESS` (default less flags), `PAGER`/`MANPAGER`, `SYSTEMD_PAGER`,
`SYSTEMD_LESS`, `GIT_PAGER`, `RSYNC_RSH`, `XZ_OPT`, `ZSTD_CLEVEL`, `MAKEFLAGS`,
`NIX_CONFIG`, `NO_COLOR`, `TZ`, `LC_ALL`. Command-line flags win over them.

## posixly-correct (hard)
Why does `ls dir -l` work on Linux but not on macOS?
---
GNU tools permute: options may come after operands. BSD tools (and GNU with
`POSIXLY_CORRECT` set) stop at the first operand, so `-l` is a file name there.
`--` or putting options first works everywhere.
