# A repo where feature has a commit main needs.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
echo one > a.txt
git add .
git commit -qm 'first version'
git checkout -qb feature
echo f > f.txt
git add .
git commit -qm 'add f'
echo h > h.txt
git add .
git commit -qm 'add h'
git checkout -q main
