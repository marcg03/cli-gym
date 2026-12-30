#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ "$(nix eval --raw ./site#version 2>/dev/null)" = 3.2 ] || fail "nix eval --raw ./site#version does not print the version"
[ "$(nix eval --raw ./site#hello.name 2>/dev/null)" = hello-3.2 ] || fail "the hello package is gone or has another name"
[ "$(grep -v '^ *#' site/flake.nix | grep -o '3\.2' | wc -l)" = 1 ] || fail "3.2 should be written only once in site/flake.nix"
echo right
