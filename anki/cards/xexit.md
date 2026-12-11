# Exit codes across tools

## basics
What does an exit status mean?
---
0 is success (true), anything from 1 to 255 is failure (false). `$?` holds the
last one; `if`, `&&`, `||` and `set -e` act on it. A shell function returns its
last command's status unless it says `return N`.

## three-way
Which tools split "false" from "error"?
---
grep: 0 a line matched, 1 none, 2 error. diff and cmp: 0 same, 1 different, 2
trouble. `test` / `[ ]`: 0 true, 1 false, 2 bad expression. So `if ! grep`
treats a missing file like "no match".

## reserved
What do 124, 125, 126, 127 and 128+N mean?
---
126: found but not executable. 127: command not found. 128+N: killed by
signal N (130 = INT/Ctrl-C, 137 = KILL, 139 = SEGV, 141 = PIPE, 143 = TERM).
timeout: 124 timed out, 125 timeout itself failed. xargs: 123 a command
failed, 124 one exited 255, 125 killed, 126/127 as above.

## pipeline (medium)
Exit status of `a | b | c`?
---
`c`'s only. `set -o pipefail`: the last non-zero status of any of them.
`${PIPESTATUS[@]}` (bash) or `$pipestatus` (zsh) has each one. `a` killed by
SIGPIPE shows 141 there, which pipefail counts as failure (`yes | head -1`).

## set-e-traps (hard, react)
Why does a `set -e` script die on `n=$(grep -c x file)`?
---
`grep -c` prints `0` and exits 1 when nothing matched, and a failing command
substitution in an assignment stops a `set -e` script. Same with `diff` of
different files and `((n++))` when n was 0. Add `|| true` where 1 is normal.

## find-exec (medium, react)
Does find report failures of `-exec cmd {} \;`?
---
No: with `\;` the command's status is only a test (false = the file doesn't
match) and find still exits 0. With `-exec cmd {} +` a failure makes find exit
non-zero. xargs exits 123 if any run failed.

## remote (medium)
Exit status of `ssh host cmd`, `systemctl is-active u`, `curl url`?
---
ssh returns cmd's status, or 255 for ssh's own errors. `systemctl is-active`:
0 active, 3 not active (and 4 no such unit for `status`). curl exits 0 even on
HTTP 404 unless `-f` (`--fail`, then 22). Nix builds: 100 a builder failed,
101 timed out, 102 hash mismatch, 1 other errors.
