#!/usr/bin/env bash
# The check shared by the Nix drills. It runs the drill's solution.sh on a fresh
# copy of its start/ folder, then evaluates the drill's probe.nix (a function of
# the folder's path, as a string) on that copy and on the current folder (/root
# when you play). Same value = solved, so any correct way of writing it passes.
# Exit 0 = solved.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
[ -d "$CHALLENGE/start" ] && cp -r "$CHALLENGE/start/." "$work/" && chmod -R u+w "$work"
(cd "$work" && HOME="$work" bash "$CHALLENGE/solution.sh" >/dev/null 2>&1) || { echo "the reference solution failed"; exit 2; }

probe() { nix eval --impure --json --expr "import $CHALLENGE/probe.nix \"$1\"" 2> "$work.err"; }
want=$(probe "$work") || { echo "the reference solution does not evaluate:"; cat "$work.err"; exit 2; }
if ! got=$(probe "$PWD"); then
  echo "failed: it does not evaluate yet. The end of the error:"
  # The last "error:" line is the cause; what comes before it is the stack trace.
  awk '/^ *error:/ { n = NR } { line[NR] = $0 } END { for (i = n; i <= NR; i++) print line[i] }' "$work.err"
  rm -f "$work.err"
  exit 1
fi
rm -f "$work.err"
if [ "$want" != "$got" ]; then
  echo "failed: it evaluates, but not to the right value yet"
  echo "  expected: $want"
  echo "  got:      $got"
  exit 1
fi
echo "right"
