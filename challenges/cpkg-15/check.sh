#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -f shell.nix ] || fail "shell.nix does not exist yet"
grep -q inputsFrom shell.nix || fail "shell.nix does not take its inputs from default.nix"
e() { nix eval --impure --raw --expr "let s = import ./shell.nix; in toString (map (p: p.pname or p.name) $1)" 2>/dev/null; }
native=$(e "s.nativeBuildInputs") || fail "shell.nix does not evaluate"
echo " $native " | grep -q ' pkg-config' || fail "the shell has no pkg-config"
echo " $native $(e s.buildInputs) " | grep -q ' gdb' || fail "the shell has no gdb"
echo " $(e s.buildInputs) " | grep -q ' zlib' || fail "the shell has no zlib"
echo right
