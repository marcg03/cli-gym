#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ "$(grep -c '^def test' test_even.py 2>/dev/null)" = 1 ] || fail "test_even.py does not have exactly one test function"
n=$(pytest -q --collect-only -p no:cacheprovider test_even.py 2>/dev/null | grep -c '::test')
[ "$n" = 4 ] || fail "pytest collects $n tests from test_even.py, not 4"
pytest -q -p no:cacheprovider test_even.py >/dev/null 2>&1 || fail "the tests fail"
echo right
