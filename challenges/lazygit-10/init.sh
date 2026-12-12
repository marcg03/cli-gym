# A repo whose last commit has a typo in its message.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
echo one > a.txt
git add .
git commit -qm 'first version'
echo b > b.txt
git add .
git commit -qm 'add bb'
