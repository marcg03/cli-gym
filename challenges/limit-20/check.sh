#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }

# Start the build again with run.sh, as it is now.
export XDG_RUNTIME_DIR=${XDG_RUNTIME_DIR:-/run/user/$UID}
tmux kill-session -t =build 2> /dev/null
for _ in $(seq 30); do tmux has-session -t =build 2> /dev/null || break; sleep 0.1; done
rm -f /run/build /run/build.unit
timeout 10 ./run.sh > /dev/null 2>&1 < /dev/null
for _ in $(seq 50); do [ -s /run/build.unit ] && break; sleep 0.1; done
[ -s /run/build.unit ] || fail "run.sh did not start build.sh"
pid=$(sed -n 's/^pid=//p' /run/build)
[ -d /proc/$pid ] || fail "build.sh ended right away"

# The build is the session's pane, or a child of it.
panes=" $(tmux list-panes -s -t =build -F '#{pane_pid}' 2> /dev/null | tr '\n' ' ') "
p=$pid
while [ "$p" -gt 1 ] && [[ $panes != *" $p "* ]]; do p=$(ps -o ppid= -p $p | tr -d ' '); done
[ "$p" -gt 1 ] || fail "build.sh does not run in the tmux session build"

# The limit that holds is the lowest one on the way up from the build's group.
path=$(sed -n 's/^0:://p' /proc/$pid/cgroup)
echo "the build is in $path"
low=infinity
while [ -n "$path" ]; do
  case $path in */user@*.service/*) user=--user ;; *) user= ;; esac
  m=$(systemctl $user show -p MemoryMax --value "${path##*/}")
  if [ "$m" != infinity ] && { [ "$low" = infinity ] || [ "$m" -lt "$low" ]; }; then low=$m; fi
  path=${path%/*}
done
[ "$low" = 209715200 ] || fail "the memory limit that holds for it is $low"
echo right
