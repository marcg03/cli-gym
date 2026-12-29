git init -q -b main
git config user.name 'Sam Lee'
git config user.email sam@example.com
printf '.bash_history\n.gitconfig\nfix.patch\n' >> .git/info/exclude
git add config
git commit -q -m 'Add the app config'
