# A repo where main and feature both have a new commit.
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
git checkout -q main
echo m > m.txt
git add .
git commit -qm 'add m'
