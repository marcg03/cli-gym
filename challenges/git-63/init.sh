git config --global protocol.file.allow always
mkdir -p /tmp/l && (cd /tmp/l && git init -q -b main && git config user.name Bo && git config user.email bo@example.com && echo 'def slug(s): return s.lower()' > text.py && GIT_AUTHOR_DATE='@1767000000 +0000' GIT_COMMITTER_DATE='@1767000000 +0000' git add -A && GIT_AUTHOR_DATE='@1767000000 +0000' GIT_COMMITTER_DATE='@1767000000 +0000' git commit -qm 'Add slug' && git clone -q --bare . /tmp/textlib.git)
mkdir -p /tmp/s && (cd /tmp/s && git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
printf '.bash_history\nout.txt\n.gitconfig\n' >> .git/info/exclude
t=1767600000
g() { t=$((t + 3600)); GIT_AUTHOR_DATE="@$t +0000" GIT_COMMITTER_DATE="@$t +0000" git "$@"; }
printf %s '# shop
' > README.md
printf %s 'import os

def login(user):
    return check(user)
' > app.py
printf %s '[db]
host = localhost
' > config.ini
git add -A
g commit -q -m 'Start the project'
printf %s 'import os

def login(user, timeout=30):
    return check(user)
' > app.py
git add -A
g commit -q --author='Ana Ruiz <ana@example.com>' -m 'Add a login timeout'
printf %s '[db]
host = staging.db
' > config.ini
git add -A
g commit -q --author='Bo Chen <bo@example.com>' -m 'Point the database at staging'
printf %s '# shop

Run make install.
' > README.md
git add -A
g commit -q -m 'Write the install notes'
printf %s 'import os
import time

def login(user, timeout=30):
    return check(user, timeout)
' > app.py
git add -A
g commit -q --author='Ana Ruiz <ana@example.com>' -m 'Pass the timeout through'
printf %s '[db]
host = prod.db
port = 5432
' > config.ini
git add -A
g commit -q --author='Bo Chen <bo@example.com>' -m 'Use the production database'
printf %s 'import os
import time

def login(user, timeout=30):
    return check(user, timeout)

# TODO: retry on failure
' > app.py
git add -A
g commit -q -m 'Add a TODO for retries'
git submodule add -q /tmp/textlib.git vendor/textlib && g commit -qm 'Add textlib' && git clone -q --bare . /tmp/server.git)
git clone -q /tmp/server.git /tmp/c
cp -a /tmp/c/. .
printf '.bash_history\nout.txt\n.gitconfig\n' >> .git/info/exclude
