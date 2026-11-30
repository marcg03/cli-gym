#!/usr/bin/env bash
got=$(pass show web/forum 2>/dev/null | head -n 1) || { echo "failed: there is no entry web/forum yet"; exit 1; }
[ -n "$got" ] || { echo "failed: there is no entry web/forum yet"; exit 1; }
[ "${#got}" = 24 ] || { echo "failed: the password has ${#got} characters, not 24"; exit 1; }
[[ "$got" =~ ^[A-Za-z0-9]+$ ]] || { echo "failed: the password has symbols in it"; exit 1; }
echo "right"
