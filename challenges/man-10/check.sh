#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
vars=$(bash -ic 'printf "%s|%s" "$MANPAGER" "$PAGER"' 2>/dev/null </dev/null)
case ${vars%|*} in
  less*-i*|less*-*i*) ;;
  '') fail "a new shell has no MANPAGER" ;;
  *) fail "MANPAGER is ${vars%|*}, which is not less -i" ;;
esac
[ -z "${vars#*|}" ] || fail "PAGER is set too, which changes other programs' pager"
echo right
