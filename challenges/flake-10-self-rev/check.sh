#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
path() { nix eval --read-only --raw -f "$CHALLENGE/start/pkgs.nix" "$1.outPath"; }
alive() { nix-store --check-validity "$(path "$1")" 2>/dev/null; }
[ -z "$(git -C site status --porcelain)" ] || fail "site has uncommitted changes"
v=$(nix eval --raw ./site#version 2>/dev/null) || fail "nix eval ./site#version fails"
[ "$v" = "$(git -C site rev-parse --short=7 HEAD)" ] || fail "version is $v, not the short revision"
t=$(mktemp -d); cp -r site "$t/"; echo "# change" >> "$t/site/flake.nix"
v=$(nix eval --raw "$t/site#version" 2>/dev/null); rm -rf "$t"
[ "$v" = dirty ] || fail "with uncommitted changes, version is $v, not dirty"
echo right
