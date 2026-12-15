#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
[ -f login.py ] && [ ! -e app.py ] || fail "app.py should now be login.py"
st=$(git status --porcelain)
grep -q '^R  app.py -> login.py' <<< "$st" || fail "the rename is not staged: $st"
echo right
