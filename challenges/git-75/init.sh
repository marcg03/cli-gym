git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
printf '.bash_history\nout.txt\n.gitconfig\n' >> .git/info/exclude
t=1767600000
g() { t=$((t + 3600)); GIT_AUTHOR_DATE="@$t +0000" GIT_COMMITTER_DATE="@$t +0000" git "$@"; }
printf %s 'import os

def slug(title):
    words = title.strip().lower().split()
    cleaned = [w.strip('"'"'.,!?'"'"') for w in words]
    return '"'"'-'"'"'.join(w for w in cleaned if w)

def main():
    print(slug('"'"'A B'"'"'))
' > app.py
printf %s '# helpers
' > util.py
git add -A
g commit -q --author='Ana Ruiz <ana@example.com>' -m Start
printf %s 'import os
from util import slug

def main():
    print(slug('"'"'A B'"'"'))
' > app.py
printf %s '# helpers

def slug(title):
    words = title.strip().lower().split()
    cleaned = [w.strip('"'"'.,!?'"'"') for w in words]
    return '"'"'-'"'"'.join(w for w in cleaned if w)
' > util.py
git add -A
g commit -q --author='Bo Chen <bo@example.com>' -m 'Move slug to util'
