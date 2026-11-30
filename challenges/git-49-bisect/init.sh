git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
printf '.bash_history\nout.txt\n.gitconfig\n' >> .git/info/exclude
t=1767600000
g() { t=$((t + 3600)); GIT_AUTHOR_DATE="@$t +0000" GIT_COMMITTER_DATE="@$t +0000" git "$@"; }
printf %s 'echo $((2 + 2))
' > calc.sh
printf %s '[ "$(sh calc.sh)" = 4 ]
' > test.sh
git add -A
g commit -q -m 'Start the calculator'
printf %s '# calc
' > README.md
git add -A
g commit -q -m 'Add a header'
printf %s '# calc

sh calc.sh
' > README.md
git add -A
g commit -q -m 'Add a usage note'
printf %s 'echo $((2 + 3))
' > calc.sh
git add -A
g commit -q --author='Bo Chen <bo@example.com>' -m 'Clean up the math'
printf %s '# calc

sh calc.sh
sh test.sh
' > README.md
git add -A
g commit -q -m 'Mention the tests'
printf %s 'MIT
' > LICENSE
git add -A
g commit -q -m 'Add a license'
printf %s '# calc

Run: sh calc.sh
Test: sh test.sh
' > README.md
git add -A
g commit -q -m 'Tidy the readme'
