#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
mypy --strict stats.py >/dev/null 2>&1 || fail "mypy --strict stats.py still reports errors"
python3 -c 'import stats as s; assert s.mean([1, 2]) == 1.5 and s.counts(["a", "a"]) == {"a": 2} and s.first([]) is None and s.first(["x"]) == "x"' 2>/dev/null || fail "the functions don't do the same anymore"
echo right
