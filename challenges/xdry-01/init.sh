git init -q -b main repo && cd repo
git config user.email a@example.com; git config user.name Ana
export GIT_AUTHOR_DATE=2026-01-01T10:00:00Z GIT_COMMITTER_DATE=2026-01-01T10:00:00Z
echo a > a; git add a; git commit -q -m init
echo x > scratch.txt; mkdir build; echo o > build/out.o
true
