git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
printf '.bash_history\nout.txt\n.gitconfig\n' >> .git/info/exclude
t=1767600000
g() { t=$((t + 3600)); GIT_AUTHOR_DATE="@$t +0000" GIT_COMMITTER_DATE="@$t +0000" git "$@"; }
printf %s '# shop
' > README.md
mkdir -p src
printf %s 'print(1)
' > src/app.py
mkdir -p src/lib
printf %s 'db
' > src/lib/db.py
mkdir -p docs
printf %s 'guide
' > docs/guide.md
mkdir -p docs/api
printf %s 'api
' > docs/api/index.md
mkdir -p tests
printf %s 'test
' > tests/test_app.py
git add -A
g commit -q -m Start
