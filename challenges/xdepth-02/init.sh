git init -q -b main repo && cd repo
git config user.email a@example.com; git config user.name Ana
export GIT_AUTHOR_DATE=2026-01-01T10:00:00Z GIT_COMMITTER_DATE=2026-01-01T10:00:00Z
for i in 1 2 3 4; do git commit -q --allow-empty -m "c$i"; done
true
