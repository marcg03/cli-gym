#!/usr/bin/env bash
set -e
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
[ -f answer.nix ] || fail "answer.nix does not exist yet"
t=$(mktemp -d)
cp answer.nix "$t/answer.nix"
cat > "$t/ref.nix" <<'REF'
let d = import ./data.nix; in rec {
  host = d.host;
  port = d.port;
  url = "http://${host}:${toString port}";
}
REF
cmp() {
  want=$(cd "$t" && nix eval --json -f ref.nix 2>/dev/null) || fail "the reference answer does not evaluate (bug in this drill)"
  if ! got=$(cd "$t" && nix eval --json -f answer.nix 2>"$t/err"); then
    echo "failed: $1"
    echo "  nix error:"
    grep -v "Internet access" "$t/err" | sed 's/^/    /'
    exit 1
  fi
  [ "$got" = "$want" ] || fail "$1
  expected: $want
  got:      $got"
}
cp --no-preserve=mode "$CHALLENGE/start/data.nix" "$t/data.nix"
cmp "answer.nix gives the wrong value"
cat > "$t/data.nix" <<'DATA'
{ host = "api"; port = 3000; }
DATA
cmp "answer.nix is right only for this data.nix: it must work for any data.nix"
echo right
