# A repo with two changed files, in its own folder: /root holds your shell history.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
echo 'timeout = 30' > app.conf
echo 'Read me first.' > notes.txt
git add .
git commit -qm 'first version'
echo 'timeout = 90' > app.conf
echo 'Then read the rest.' >> notes.txt
