#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
mode() { stat -c %a "$1" 2>/dev/null; }

[ "$(mode deploy.sh)" = 744 ] || fail "deploy.sh has mode $(mode deploy.sh) ($(stat -c %A deploy.sh)), not rwxr--r--"
echo right
