# Plain, raw and porcelain output across tools

## names
Names for "output for scripts" across tools?
---
`git status --porcelain` (and blame, push, worktree list), `systemctl
--plain` (no tree, no bullets), `lsblk -r` (raw) / `-l` (list, no tree) / `-P`
(KEY="value" pairs), `findmnt -r` / `-l` / `-P`, `nmcli -t` (terse), `ip -br`
(brief) / `-o` (one line), `lvs --nameprefixes` (pairs), `df -P` (POSIX, one
line per filesystem).

## raw-strings
Print a string without quotes in jq, yq, nix, sqlite3?
---
`jq -r`, `yq -r` (yq-go: strings are bare in YAML output anyway), `nix eval
--raw`, `nix-instantiate --eval` has none (use `--json | jq -r`). sqlite3
prints text bare in its default `list` mode; `-json` quotes.

## trees (medium)
Turn off tree drawing in lsblk, findmnt, systemctl list-dependencies, pstree?
---
`lsblk -l` (or `-r`), `findmnt -l`, `systemctl list-dependencies --plain`,
`tree -i` (no indentation lines), `ps -ef` instead of `ps -ef --forest`.
`pstree -A` keeps the tree but in ASCII.

## porcelain-word (medium)
"Porcelain" in git: user-facing or for scripts?
---
Both, confusingly. git calls its user-facing commands porcelain and its
low-level ones plumbing (`rev-parse`, `cat-file`). But the `--porcelain` flag
means "stable output for scripts". For scripts, prefer plumbing or
`--porcelain`/`--format` output.

## separators (hard)
Pick the field separator in cut, awk, sort, sqlite3, lvs, nmcli?
---
`cut -d,`, `awk -F,` (and `OFS=,`), `sort -t,`, `sqlite3 -separator ,` (or
`-csv`), `lvs --separator ,`, `nmcli -t` (fixed `:`, escaped `\:`), `column
-s, -t`, `paste -d,`, `join -t,`. Same idea, five letters: d, F, t, s, separator.
