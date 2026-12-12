# A repo whose last commit forgot a line.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
echo 'timeout = 30' > app.conf
git add .
git commit -qm 'first version'
echo 'Read me first.' > notes.txt
git add .
git commit -qm 'add notes'
echo 'Then read the rest.' >> notes.txt
