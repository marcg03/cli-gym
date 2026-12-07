#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f ~/.tmux.conf ] || fail "~/.tmux.conf does not exist"
sock=/tmp/.tmux-check
tmux -S $sock kill-server 2>/dev/null || true
tmux -S $sock -f ~/.tmux.conf new -d 2>/tmp/.err || { cat /tmp/.err; fail "tmux cannot start with ~/.tmux.conf"; }
o() { tmux -S $sock show "$@"; }
term=$(o -gv default-terminal); feat=$(o -s terminal-features); esc=$(o -sv escape-time)
tmux -S $sock kill-server
[ "$term" = tmux-256color ] || fail "default-terminal is $term"
echo "$feat" | grep -qE '(foot|\*)[^:]*:.*RGB' || fail "terminal-features has no RGB for foot"
[ "$esc" -le 10 ] || fail "escape-time is $esc"
echo right
