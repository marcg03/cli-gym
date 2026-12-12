git init -q -b main repo && cd repo
git config user.email a@example.com; git config user.name Ana
export GIT_AUTHOR_DATE=2026-01-01T10:00:00Z GIT_COMMITTER_DATE=2026-01-01T10:00:00Z
echo 'v1' > parse.py; git add .; git commit -q -m "add parse"
echo 'v2' >> parse.py; git commit -q -am "fix parse"
echo x > other; git add other; git commit -q -m "unrelated"
git mv parse.py parser.py; git commit -q -m "rename to parser"
echo 'v3' >> parser.py; git commit -q -am "speed up parser"
true
