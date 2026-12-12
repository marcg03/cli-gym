# A repo with one changed file.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
echo 'Read me first.' > notes.txt
git add .
git commit -qm 'first version'
echo 'Then the rest.' >> notes.txt
