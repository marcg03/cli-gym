#!/usr/bin/env bash
fail() { echo "failed: $1"; exit 1; }
[ -e ./-n ] && fail "-n is still there"
[ -e keep.txt ] && [ -e ./-rf ] || fail "another file is gone"
echo right
