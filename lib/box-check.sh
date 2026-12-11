#!/usr/bin/env bash
# The check shared by the sandbox wrapper drills (bwrap, setpriv, firejail, nsjail,
# systemd-run). The player writes /root/box.sh, a script that runs its arguments
# ("$@") inside a sandbox. This check runs probe commands through it, as
#   bash /root/box.sh /bin/sh -c 'COMMAND'
# and compares what happens with the drill's probes file, one probe per line:
#   boxes A.sh B.sh    check these scripts in /root instead of box.sh, each with
#                      every probe (the bridge drills: one isolation, many tools)
#   uses TOOL          the script must call TOOL; with several boxes,
#                      uses A.sh TOOL names the script
#   ok COMMAND         COMMAND must succeed in the sandbox
#   fail COMMAND       COMMAND must fail in the sandbox
#   out COMMAND => X   COMMAND must print X (its whole output, spaces trimmed)
#   host COMMAND       COMMAND must succeed outside the sandbox, after the probes
#   setup COMMAND      runs outside the sandbox before the probes
# Exit 0 = solved.
cd /root || exit 1
fail() { echo "failed: $1"; exit 1; }
probes="$CHALLENGE/probes"
boxes=$(awk '$1 == "boxes" { $1 = ""; print }' "$probes")
boxes=${boxes:-box.sh}
several=no; [ "$(echo $boxes | wc -w)" -gt 1 ] && several=yes

for box in $boxes; do
  [ -f "$box" ] || fail "there is no /root/$box"
  in=""; [ $several = yes ] && in=" ($box)"

  # Probes run with a time limit, and without a terminal, so a sandbox that waits
  # for input never hangs the check.
  inbox() { timeout 20 bash "/root/$box" /bin/sh -c "$1" </dev/null 2>/tmp/.box-err; }
  why() { [ -s /tmp/.box-err ] && echo "  it said: $(head -3 /tmp/.box-err)"; }

  while IFS= read -r line; do
    case "$line" in ''|'#'*) continue ;; esac
    kind=${line%% *}; arg=${line#* }
    case "$kind" in
      uses)
        if [ $several = yes ]; then
          [ "${arg%% *}" = "$box" ] || continue
          arg=${arg#* }
        fi
        grep -qw -- "$arg" "$box" || fail "$box does not use $arg" ;;
      setup) bash -c "$arg" >/dev/null 2>&1 ;;
    esac
  done < "$probes"

  while IFS= read -r line; do
    case "$line" in ''|'#'*) continue ;; esac
    kind=${line%% *}; arg=${line#* }
    case "$kind" in
      ok) inbox "$arg" >/dev/null || { echo "failed$in: in the sandbox, \`$arg\` should work, but it fails"; why; exit 1; } ;;
      fail) inbox "$arg" >/dev/null && fail "in the sandbox$in, \`$arg\` should fail, but it works" ;;
      out)
        cmd=${arg% => *}; want=${arg##* => }
        got=$(inbox "$cmd" | tr -s ' \n' ' ' | sed 's/^ //; s/ $//')
        [ "$got" = "$want" ] || { echo "failed$in: in the sandbox, \`$cmd\` should print: $want"; echo "  it printed: $got"; why; exit 1; } ;;
      host) bash -c "$arg" >/dev/null 2>&1 || fail "outside the sandbox$in, \`$arg\` should hold after the probes" ;;
    esac
  done < "$probes"
done
echo right
