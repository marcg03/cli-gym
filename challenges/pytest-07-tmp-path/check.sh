#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
grep -q 'tmp_path' test_save.py 2>/dev/null || fail "test_save.py does not use the tmp_path fixture"
before=$(ls | grep -v __pycache__)
pytest -q -p no:cacheprovider test_save.py >/dev/null 2>&1 || fail "the test fails"
[ "$(ls | grep -v __pycache__)" = "$before" ] || fail "the test wrote files here"
cp notes.py notes.bak; printf 'def save(path, text):\n    pass\n' > notes.py
pytest -q -p no:cacheprovider test_save.py >/dev/null 2>&1 && { mv notes.bak notes.py; fail "the test passes even when save() writes nothing"; }
mv notes.bak notes.py
echo right
