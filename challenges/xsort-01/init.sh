git init -q -b main repo && cd repo
git config user.email a@example.com; git config user.name Ana
export GIT_AUTHOR_DATE=2026-01-01T10:00:00Z GIT_COMMITTER_DATE=2026-01-01T10:00:00Z
git commit -q --allow-empty -m init
for t in v1.10.0 v1.2.0 v1.9.1 v2.0.0 v1.9.0; do git tag "$t"; done
true
