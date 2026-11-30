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
git switch -q -c feature-v1
printf %s 'def total(i):
    return sum(i)
' > cart.py
git add -A
g commit -qm 'Add a cart'
printf %s '# Tax settings
NAME = '"'"'VAT'"'"'
COUNTRY = '"'"'PT'"'"'
RATE = 0.2
ROUND = 2
INCLUDED = True

def apply(amount):
    return round(amount * (1 + RATE), ROUND)
' > tax.py
git add -A
g commit -qm 'Add tax'
git switch -q -c feature-v2 main
printf %s 'def total(i):
    return sum(i)
' > cart.py
git add -A
g commit -qm 'Add a cart'
printf %s '# Tax settings
NAME = '"'"'VAT'"'"'
COUNTRY = '"'"'PT'"'"'
RATE = 0.21
ROUND = 2
INCLUDED = True

def apply(amount):
    return round(amount * (1 + RATE), ROUND)
' > tax.py
git add -A
g commit -qm 'Add tax'
git switch -q main
