# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
uv init -q --vcs none --lib geo
uv init -q --vcs none --lib junk
uv init -q --vcs none --app --name app app
rm -f app/main.py
(cd app && uv add -q ../geo && uv pip install -q ../junk && touch .venv/keep)
