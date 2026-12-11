# Quiet and silent flags across tools

## silent-status
Which flags print nothing and only set the exit status?
---
`grep -q`, `cmp -s`, `systemctl is-active -q` (`--quiet`), `test`/`[ ]`.
Not `diff -q`: it still prints which files differ. Use them in `if`.

## letters
"Quiet" in each tool?
---
`-q`: grep, git (most subcommands), rsync, ssh, wget, systemctl, journalctl
(no hints), unzip. `-s`: curl (`-sS` keeps errors), cmp,
make (don't echo commands), grep (`-s` hides only *error messages*). `--quiet`:
nix (`-Q` hides build logs too).

## grep-q-s (medium, react)
`grep -q` vs `grep -s`?
---
`-q` prints nothing and exits at the first match (status only). `-s` still
prints matches; it only hides errors such as "No such file". `grep -qs` is
both.

## curl-s (medium)
Why use `curl -sS` rather than `curl -s`?
---
`-s` hides the progress meter *and* error messages; `-S` brings the errors
back. Add `-f` to exit non-zero on HTTP errors: `curl -fsS url`.

## verbose-levels (medium)
More output: which tools stack `-v`?
---
ssh (`-vvv`), rsync (`-vv`), curl (`-v`, `--trace`), nix (`-v`, `-vv`,
`--print-build-logs`/`-L`), `make --debug`, `systemd-analyze --log-level`,
git (`GIT_TRACE=1` instead of `-v`). grep's `-v` is unrelated: it inverts.
