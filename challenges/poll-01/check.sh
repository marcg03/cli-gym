#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

pid=$(pgrep -n -x cat) || fail "./run is not running"
case $(cut -d' ' -f1 /proc/$pid/syscall) in
  0) want=read ;; 7) want=poll ;; 23) want=select ;; 275) want=splice ;; 232|281) want=epoll_wait ;;
  *) fail "cat is not waiting in a system call" ;;
esac
[ "$(cat out.txt 2>/dev/null)" = "$want" ] || fail "out.txt does not name cat's system call"
echo right
