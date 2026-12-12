#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# Expand the prompt as bash would, with \[ and \] turned into the \001 and \002
# that readline gets, then drop what they enclose.
bash -c 'source ./prompt.sh; p=${PS1//"\\["/$'"'"'\001'"'"'}; p=${p//"\\]"/$'"'"'\002'"'"'}; printf %s "${p@P}"' > /tmp/.out 2>/dev/null
[ "$(tr -cd '\033' < /tmp/.out | wc -c)" -ge 4 ] || fail "keep the prompt's colors"
sed 's/\x01[^\x02]*\x02//g' /tmp/.out | grep -q $'\033' && fail "some escape sequences are still outside \\[ \\]"
grep -q $'\001' /tmp/.out || fail "no \\[ \\] in the prompt"
echo right
