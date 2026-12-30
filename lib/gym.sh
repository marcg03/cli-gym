# The `gym` command. lib/default.nix prepends TITLE, LEAVE, TASK, ANSWER, CHECK,
# CHALLENGE, RESTART (the runner's script that starts the challenge over) and OPEN
# (for key drills: the script that opens the program and logs your keys).
case "${1:-task}" in
  task)
    echo "$TITLE"
    echo
    cat "$TASK"
    echo
    echo "Commands: gym task |${OPEN:+ gym open |} gym check | gym answer | gym restart | $LEAVE"
    ;;
  open)
    [ -n "$OPEN" ] || { echo "this challenge has nothing to open"; exit 2; }
    cd /root && exec "$OPEN"
    ;;
  check)
    # `CMD; gym check`: bash saves a line to the history only once all of it has
    # run (see history.bash), so add CMD, the part before this gym check, for the
    # checks that read what you typed. What follows has not run yet, so it stays
    # out, and is kept for a second gym check on the same line.
    line=/dev/shm/.gym-line
    if [ -w "$line" ]; then
      typed=$(sed -E '1s/^ *[0-9]+\*? +//' "$line")
      if [[ $typed == *"gym check"* ]]; then
        printf '%s\n' "${typed#*gym check}" > "$line"
        printf '%s\n' "${typed%%gym check*}" |
          sed -E 's/^[[:space:]]*(;|&&|\|\|)?[[:space:]]*//; s/[[:space:]]*(;|&&|\|\|)?[[:space:]]*$//; /^$/d' \
          >> /root/.bash_history
      fi
    fi
    # The check prints its own feedback; the runner only adds the verdict.
    # gym runs with errexit, so catch the status before a failure ends it.
    rc=0
    (cd /root && CHALLENGE=$CHALLENGE "$CHECK") || rc=$?
    # 10: the check showed you the result and leaves the verdict to you.
    [ "$rc" -eq 10 ] && exit 0
    echo
    if [ "$rc" -eq 0 ]; then echo "PASS"; else echo "FAIL (check exited $rc)"; fi
    exit "$rc"
    ;;
  answer)
    if [ "${2:-}" != -y ]; then
      read -rp "Reveal the answer? [y/N] " yn
      [[ $yn == [yY]* ]] || exit 0
    fi
    echo
    cat "$ANSWER"
    ;;
  restart)
    if [ "${2:-}" != -y ]; then
      read -rp "Start the challenge over? Everything you changed is lost. [y/N] " yn
      [[ $yn == [yY]* ]] || exit 0
    fi
    exec "$RESTART"
    ;;
  *) echo "usage: gym [task|open|check|answer|restart]" >&2; exit 2 ;;
esac
