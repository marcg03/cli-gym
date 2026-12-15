mkdir site && cd site
git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
t=1767600000
g() { t=$((t + 3600)); GIT_AUTHOR_DATE="@$t +0000" GIT_COMMITTER_DATE="@$t +0000" git "$@"; }
mkdir -p css blog
echo '<h1>Shop</h1>' > index.html
echo 'body {}' > css/site.css
echo 'old post' > blog/2025.html
echo 'about' > about.html
git add -A
g commit -q -m 'Launch'
git tag deployed
echo '<h1>Shop</h1><p>Sale</p>' > index.html
echo 'new post' > 'blog/2026 recap.html'
git rm -q blog/2025.html
g commit -q -m 'Sale banner, new post' -a
git add -A
g commit -q -m 'Add the recap'
echo 'body { color: navy }' > css/site.css
g commit -qam 'Navy text'
cd ..
mkdir upload
