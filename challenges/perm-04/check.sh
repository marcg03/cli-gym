#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
mode() { stat -c %a "$1" 2>/dev/null; }

for p in shared shared/docs shared/docs/old; do [ "$(mode $p)" = 775 ] || fail "$p has mode $(stat -c %A $p), not rwxrwxr-x"; done
for p in shared/notes.txt shared/docs/plan.txt shared/docs/old/v1.txt; do [ "$(mode $p)" = 664 ] || fail "$p has mode $(stat -c %A $p), not rw-rw-r--"; done
echo right
