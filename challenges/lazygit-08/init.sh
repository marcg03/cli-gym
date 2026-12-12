# A repo with a change you want to put aside.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
echo one > a.txt
git add .
git commit -qm 'first version'
echo two >> a.txt
