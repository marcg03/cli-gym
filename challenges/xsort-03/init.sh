git init -q -b main repo && cd repo
git config user.email a@example.com; git config user.name Ana
c() { GIT_COMMITTER_DATE="$1" GIT_AUTHOR_DATE="$1" git commit -q --allow-empty -m "$2"; }
c 2026-01-01T10:00:00Z init
git branch alpha; git branch zeta; git branch mid
git switch -q zeta; c 2026-03-01T10:00:00Z z
git switch -q alpha; c 2026-02-01T10:00:00Z a
git switch -q mid; c 2026-04-01T10:00:00Z m
git switch -q main
true
