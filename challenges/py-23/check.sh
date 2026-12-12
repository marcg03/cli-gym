#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ "$(python3 app.py 2>/dev/null)" = '{"ok": true}' ] || fail "python3 app.py still fails"
grep -q 'json.dumps' app.py || fail "app.py was changed"
echo right
