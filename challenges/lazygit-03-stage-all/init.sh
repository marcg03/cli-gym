# A repo with three changed files.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
for f in a b c; do echo one > $f.txt; done
git add .
git commit -qm 'first version'
for f in a b c; do echo two >> $f.txt; done
