#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
where() { bash -ic "info -w $1" 2>/dev/null </dev/null | tail -n 1; }
case $(where hello) in */info/hello.info) ;; *) fail "info hello no longer opens ~/info/hello.info in a new shell" ;; esac
case $(where coreutils) in */coreutils.info*) ;; *) fail "info coreutils still doesn't find the coreutils manual in a new shell" ;; esac
echo right
