#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
typed() { grep -qE "$1" .bash_history 2>/dev/null; }
ctype=${LC_ALL:-${LC_CTYPE:-${LANG:-C}}}
case $ctype in *[Uu][Tt][Ff]-8*|*[Uu][Tt][Ff]8*) ;; *)
  typed '^ *export +(LANG|LC_ALL|LC_CTYPE)=[^ ]*[Uu][Tt][Ff]-?8' || fail "the locale is still $ctype" ;;
esac
echo right
