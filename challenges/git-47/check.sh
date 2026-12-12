#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
subj() { git log -1 --format=%s "${1:-HEAD}" 2>/dev/null; }
subjects() { git log --format=%s "${1:-HEAD}" 2>/dev/null | tr '\n' '|'; }
[ "$(git cat-file -t v1.0 2>/dev/null)" = tag ] || fail "v1.0 is not an annotated tag"
[ "$(git rev-parse v1.0^{commit})" = "$(git rev-parse HEAD)" ] || fail "v1.0 is not on the current commit"
[ "$(git tag -l --format="%(contents:subject)" v1.0)" = "First release" ] || fail "the message is not First release"
echo right
