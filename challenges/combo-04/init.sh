mkdir app && cd app
git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
t=1767600000
g() { t=$((t + 3600)); GIT_AUTHOR_DATE="@$t +0000" GIT_COMMITTER_DATE="@$t +0000" git "$@"; }
mkdir -p lib
printf '[server]\nport = 8000\nworkers = 2\n' > app.ini
printf 'def total(items):\n    return sum(items)\n' > lib/calc.py
printf '# shop\n' > README.md
git add -A
g commit -q -m 'First release'
git tag v1
cd ..
mkdir deploy
cp -r app/app.ini app/lib app/README.md deploy/
cd app
printf 'def total(items):\n    return round(sum(items), 2)\n\ndef vat(x):\n    return x * 0.2\n' > lib/calc.py
printf '# shop\n\nRun with python -m shop.\n' > README.md
g commit -qam 'Round totals, add VAT, document running'
cd ..
# The server's own settings, changed on the server only.
sed -i 's/workers = 2/workers = 8/' deploy/app.ini
printf 'secret = s3cr3t\n' > deploy/local.ini
