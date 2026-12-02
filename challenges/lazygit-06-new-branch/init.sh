# A repo with one commit on main.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
echo 'Read me frist.' > notes.txt
git add .
git commit -qm 'first version'
