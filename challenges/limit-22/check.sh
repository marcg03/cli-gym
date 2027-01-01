#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
export XDG_RUNTIME_DIR=${XDG_RUNTIME_DIR:-/run/user/$UID}

# The lowest memory limit on the way up from a cgroup.
limit() {
  local path=$1 user m low=infinity
  while [ -n "$path" ]; do
    case $path in */user@*.service/*) user=--user ;; *) user= ;; esac
    m=$(systemctl $user show -p MemoryMax --value "${path##*/}")
    if [ "$m" != infinity ] && { [ "$low" = infinity ] || [ "$m" -lt "$low" ]; }; then low=$m; fi
    path=${path%/*}
  done
  echo $low
}
cgroup() { sed -n 's/^0:://p' /proc/$1/cgroup; }

# End the old build, open your other session if it's gone, then start the build again
# with run.sh, as it is now.
for s in "${TMUX_TMPDIR:-/tmp}"/tmux-$UID/*; do tmux -S "$s" kill-session -t =build 2> /dev/null; done
pkill -x build.sh
sleep 0.5
tmux has-session -t =mail 2> /dev/null || tmux new-session -d -s mail
rm -f /run/build /run/build.unit
timeout 10 ./run.sh > /dev/null 2>&1 < /dev/null
for _ in $(seq 50); do [ -s /run/build.unit ] && break; sleep 0.1; done
[ -s /run/build.unit ] || fail "run.sh did not start build.sh"
pid=$(sed -n 's/^pid=//p' /run/build)
[ -d /proc/$pid ] || fail "build.sh ended right away"
echo "the build is in $(cgroup $pid)"
m=$(limit "$(cgroup $pid)")
[ "$m" = 314572800 ] || fail "the memory limit that holds for the build is $m"

# The server the build runs in, from $TMUX: a pane opened later has the limit too.
s=$(sed -n 's/^TMUX=//p' /run/build); s=${s%%,*}
[ -n "$s" ] && tmux -S "$s" has-session -t =build 2> /dev/null || fail "build.sh does not run in a tmux session named build"
rm -f /run/pane
tmux -S "$s" new-window -d -t =build: "sed -n 's/^0:://p' /proc/self/cgroup > /run/pane.new; mv /run/pane.new /run/pane; sleep 5"
for _ in $(seq 50); do [ -e /run/pane ] && break; sleep 0.1; done
[ -s /run/pane ] || fail "could not open a new window in the session"
m=$(limit "$(cat /run/pane)")
[ "$m" = 314572800 ] || fail "the memory limit that holds for a new pane in the session is $m"

tmux has-session -t =mail 2> /dev/null || fail "the session mail is gone"
[ "$(limit "$(cgroup $(tmux list-panes -t =mail: -F '#{pane_pid}' | head -1))")" = infinity ] || fail "the session mail is limited now"
echo right
