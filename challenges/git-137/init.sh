git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
printf '.bash_history\nout.txt\n.gitconfig\n' >> .git/info/exclude
t=1767600000
g() { t=$((t + 3600)); GIT_AUTHOR_DATE="@$t +0000" GIT_COMMITTER_DATE="@$t +0000" git "$@"; }
mkdir -p src
printf 'def parse(s):\n    return s.split(",")\n' > src/parse.py
printf 'def fmt(x):\n    return str(x)\n' > src/fmt.py
printf '# shop\n' > README.md
git add -A
g commit -q -m 'Stable parser'
git tag stable
printf 'import re\n\ndef parse(s):\n    return re.split("[,;]", s)\n' > src/parse.py
printf 'def tokens(s):\n    return s.split()\n' > src/lexer.py
g commit -q -m 'Rewrite the parser with a lexer' -a
git add -A
g commit -q -m 'Add the lexer'
printf '# shop\n\nNow with a lexer.\n' > README.md
g commit -qam 'Document the lexer'
