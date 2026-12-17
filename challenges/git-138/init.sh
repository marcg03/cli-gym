git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
printf '.bash_history\nout.txt\n.gitconfig\n' >> .git/info/exclude
t=1767600000
g() { t=$((t + 3600)); GIT_AUTHOR_DATE="@$t +0000" GIT_COMMITTER_DATE="@$t +0000" git "$@"; }
printf '[server]\nport = 8000\nworkers = 2\n' > app.ini
printf '# shop\n' > README.md
git add -A
g commit -q -m 'First release'
git tag v1
printf '[server]\nport = 9000\nworkers = 2\ncache = on\n' > app.ini
g commit -qam 'Move to port 9000, add a cache'
# Your work in progress, not staged.
printf '[server]\nport = 9000\nworkers = 16\ncache = on\nlog = debug\n' > app.ini
