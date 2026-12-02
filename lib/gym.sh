# The `gym` command. lib/default.nix prepends TITLE, LEAVE, TASK, ANSWER, CHECK,
# CHALLENGE and RESTART (the runner's script that starts the challenge over).
case "${1:-task}" in
  task)
    echo "$TITLE"
    echo
    cat "$TASK"
    echo
    echo "Commands: gym task | gym check | gym answer | gym restart | $LEAVE"
    ;;
  check)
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
  *) echo "usage: gym [task|check|answer|restart]" >&2; exit 2 ;;
esac
