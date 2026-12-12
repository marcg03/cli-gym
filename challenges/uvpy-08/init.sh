# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
uv init -q --vcs none --package mdcount
cat > mdcount/src/mdcount/__init__.py <<'EOF'
import sys

def main() -> None:
    lines = open(sys.argv[1]).read().splitlines()
    print(sum(l.startswith("#") for l in lines), "headings")
EOF
printf '# A\ntext\n## B\n## C\n' > notes.md
