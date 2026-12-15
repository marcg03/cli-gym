git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
printf '.bash_history\nout.txt\n' >> .git/info/exclude
mkdir -p src docs build
printf 'from acme_client import Client\n\nc = Client()\n' > src/app.py
printf 'import acme_client\n\ndef old():\n    return acme_client.legacy()\n' > 'src/old api.py'
printf '# Guide\n\nInstall acme_client first.\n' > docs/guide.md
printf 'build/\n' > .gitignore
git add -A
GIT_AUTHOR_DATE='@1767600000 +0000' GIT_COMMITTER_DATE='@1767600000 +0000' git commit -q -m 'Start the project'
printf 'var acme_client = require("acme_client");\n' > build/bundle.js
printf 'try acme_client v2 later\n' > scratch.txt
