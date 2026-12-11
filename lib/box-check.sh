#!/usr/bin/env bash
# The check shared by the sandbox wrapper drills (bwrap, setpriv, firejail, nsjail,
# systemd-run). The player writes /root/box.sh, a script that runs its arguments
# ("$@") inside a sandbox. This check runs probe commands through it, as
#   bash /root/box.sh /bin/sh -c 'COMMAND'
# and compares what happens with the drill's probes file, one probe per line:
#   uses TOOL          box.sh must call TOOL
#   ok COMMAND         COMMAND must succeed in the sandbox
#   fail COMMAND       COMMAND must fail in the sandbox
#   out COMMAND => X   COMMAND must print X (its whole output, spaces trimmed)
#   host COMMAND       COMMAND must succeed outside the sandbox, after the probes
#   setup COMMAND      runs outside the sandbox before the probes
# Exit 0 = solved.
cd /root || exit 1
fail() { echo "failed: $1"; exit 1; }
[ -f box.sh ] || fail "there is no /root/box.sh"
probes="$CHALLENGE/probes"

# Probes run with a time limit, and without a terminal, so a sandbox that waits
# for input never hangs the check.
inbox() { timeout 20 bash /root/box.sh /bin/sh -c "$1" </dev/null 2>/tmp/.box-err; }
why() { [ -s /tmp/.box-err ] && echo "  it said: $(head -3 /tmp/.box-err)"; }

while IFS= read -r line; do
  case "$line" in ''|'#'*) continue ;; esac
  kind=${line%% *}; arg=${line#* }
  case "$kind" in
    uses) grep -qw -- "$arg" box.sh || fail "box.sh does not use $arg" ;;
    setup) bash -c "$arg" >/dev/null 2>&1 ;;
  esac
done < "$probes"

while IFS= read -r line; do
  case "$line" in ''|'#'*) continue ;; esac
  kind=${line%% *}; arg=${line#* }
  case "$kind" in
    ok) inbox "$arg" >/dev/null || { echo "failed: in the sandbox, \`$arg\` should work, but it fails"; why; exit 1; } ;;
    fail) inbox "$arg" >/dev/null && fail "in the sandbox, \`$arg\` should fail, but it works" ;;
    out)
      cmd=${arg% => *}; want=${arg##* => }
      got=$(inbox "$cmd" | tr -s ' \n' ' ' | sed 's/^ //; s/ $//')
      [ "$got" = "$want" ] || { echo "failed: in the sandbox, \`$cmd\` should print: $want"; echo "  it printed: $got"; why; exit 1; } ;;
    host) bash -c "$arg" >/dev/null 2>&1 || fail "outside the sandbox, \`$arg\` should hold after the probes" ;;
  esac
done < "$probes"
echo right
