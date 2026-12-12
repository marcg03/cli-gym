git init -q -b main repo && cd repo
git config user.email a@example.com; git config user.name Ana
export GIT_AUTHOR_DATE=2026-01-01T10:00:00Z GIT_COMMITTER_DATE=2026-01-01T10:00:00Z
c() { git -c user.name="$1" commit -q --allow-empty -m "$2"; }
c Ana "first"; c Bo "add parser"; c Ana "fix parser"
true
