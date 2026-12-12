#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -f server/.terminfo/f/foot ] || fail "server/.terminfo/f/foot does not exist"
[ "$(TERMINFO_DIRS= TERMINFO= HOME=server tput -T foot colors 2>/dev/null)" = 256 ] || fail "the server's terminfo cannot load foot"
[ "$(TERMINFO=server/.terminfo infocmp -x foot | grep -c 'Smulx')" -ge 1 ] || fail "the extended capabilities were lost (use -x)"
echo right
