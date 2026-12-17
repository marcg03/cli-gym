git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
printf '.bash_history\nout.txt\n.gitconfig\n' >> .git/info/exclude
t=1767600000
g() { t=$((t + 3600)); GIT_AUTHOR_DATE="@$t +0000" GIT_COMMITTER_DATE="@$t +0000" git "$@"; }
mkdir -p shop/api shop/db tests/api
for f in main.py shop/cart.py shop/api/routes.py shop/db/models.py tests/test_cart.py tests/api/test_routes.py; do printf '# %s\nVERSION = 1\n' "$f" > "$f"; done
printf '# shop\n' > README.md
git add -A
g commit -q -m 'Release 1'
git tag v1
for f in main.py shop/cart.py shop/api/routes.py shop/db/models.py tests/test_cart.py tests/api/test_routes.py; do printf '# %s\nVERSION = 2\n' "$f" > "$f"; done
printf '# shop\n\nVersion 2.\n' > README.md
g commit -qam 'Release 2'
# Unfinished work, not committed.
for f in shop/cart.py tests/test_cart.py tests/api/test_routes.py; do echo 'WIP = True' >> "$f"; done
echo 'Draft notes.' >> README.md
