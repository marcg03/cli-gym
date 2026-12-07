#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
out=$(mypy --python-executable .venv/bin/python app.py 2>&1) || fail "mypy still fails: $(echo "$out" | head -1)"
printf 'import nosuchlib\n' > .probe.py
mypy --python-executable .venv/bin/python .probe.py >/dev/null 2>&1 && { rm -f .probe.py; fail "missing imports are ignored for every module, not only geo"; }
rm -f .probe.py
echo right
