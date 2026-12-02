# A repo with a second branch.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
echo one > a.txt
git add .
git commit -qm 'first version'
git branch feature
