#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

# Build and run the installer with your header.sh in an empty folder.
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
mkdir "$work/want" "$work/run"
tar -xzf payload.tar.gz -C "$work/want" || fail "payload.tar.gz is damaged: gym restart brings it back"
cat header.sh payload.tar.gz > "$work/install.run"
out=$(cd "$work/run" && cat ../install.run | timeout 20 sh 2>&1)
[ -e "$work/run/greet/bin/greet" ] || { printf '%s\n' "$out" | tr -d '\0' | head -n 5
  fail "cat install.run | sh does not unpack the payload into greet"; }
diff -r "$work/want" "$work/run/greet" > /dev/null || fail "the folder greet does not hold exactly the payload's files"
[ "$(ls -A "$work/run")" = greet ] || fail "the installer leaves other files next to greet"
echo right
