git init -q -b main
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
printf %s 'import os

def login(user, timeout=60):
    return check(user)
' > app.py
git add -A
g commit -q --author='Bo Chen <bo@example.com>' -m 'Raise the login timeout'
printf %s '# shop

Run make install.
' > README.md
git add -A
g commit -q -m 'Write the install notes'
printf %s 'import os

def login(user, timeout=60):
    return check(user)

def session():
    return True
' > app.py
git add -A
g commit -q -m 'Add a session check'
