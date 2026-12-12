#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
# Expand the prompt as bash would, with \[ and \] turned into the \001 and \002
# that readline gets.
bash -c 'PS1="\\w\\$ "; source ./marks.sh; p=${PS1//"\\["/$'"'"'\001'"'"'}; p=${p//"\\]"/$'"'"'\002'"'"'}; printf %s "${p@P}"' > /tmp/.out 2>/dev/null
grep -zqP '\A\x01?\x1b\]133;A(\x07|\x1b\\)' /tmp/.out || fail "the prompt should start with OSC 133;A"
grep -zqP '\A\x01\x1b\]133;A(\x07|\x1b\\)\x02' /tmp/.out || fail "wrap the mark in \\[ \\] so readline knows it takes no room"
echo right
