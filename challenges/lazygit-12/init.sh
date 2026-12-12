# A repo whose last commit only fixes the one before.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
echo one > a.txt
git add .
git commit -qm 'first version'
echo f > f.txt
git add .
git commit -qm 'add f'
echo g >> f.txt
git commit -qam 'fix f'
