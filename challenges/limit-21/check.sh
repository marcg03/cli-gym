#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
export XDG_RUNTIME_DIR=${XDG_RUNTIME_DIR:-/run/user/$UID}

# The server that has the session, on the default socket or one named with -L.
for s in "${TMUX_TMPDIR:-/tmp}"/tmux-$UID/*; do
  tmux -S "$s" has-session -t =work 2> /dev/null && break
  s=
done
[ -n "$s" ] || fail "there is no tmux session named work"

# The unit with the lowest memory limit on the way up from a cgroup, and that limit.
limit() {
  local path=$1 user m low=infinity unit=none
  while [ -n "$path" ]; do
    case $path in */user@*.service/*) user=--user ;; *) user= ;; esac
    m=$(systemctl $user show -p MemoryMax --value "${path##*/}")
    if [ "$m" != infinity ] && { [ "$low" = infinity ] || [ "$m" -lt "$low" ]; }; then low=$m unit=${path##*/}; fi
    path=${path%/*}
  done
  echo "$unit $low"
}

# Open two more panes, as you would later, and see which limit holds for each.
for i in 1 2; do
  rm -f /run/pane$i
  tmux -S "$s" new-window -d -t =work: "sed -n 's/^0:://p' /proc/self/cgroup > /run/pane$i.new; mv /run/pane$i.new /run/pane$i; sleep 5"
  for _ in $(seq 50); do [ -e /run/pane$i ] && break; sleep 0.1; done
  [ -s /run/pane$i ] || fail "could not open a new window in the session"
  echo "a new pane is in $(cat /run/pane$i)"
done
one=$(limit "$(cat /run/pane1)") two=$(limit "$(cat /run/pane2)")
[ "${one#* }" = 314572800 ] || fail "the memory limit that holds for a new pane is ${one#* }"
[ "$one" = "$two" ] || fail "each pane has a limit of its own, in ${one% *} and ${two% *}"

# The panes that were already there.
for p in $(tmux -S "$s" list-panes -s -t =work -F '#{pane_pid}'); do
  [ "$(limit "$(sed -n 's/^0:://p' /proc/$p/cgroup)")" = "$one" ] || fail "the limit misses a pane of the session, process $p"
done
echo right
