# A repo with one file changed in two places.
mkdir project
cd project
git init -q -b main
git config user.name gym
git config user.email gym@example.com
seq 1 30 > numbers.txt
git add .
git commit -qm 'first version'
sed -i 's/^2$/two/; s/^28$/twenty-eight/' numbers.txt
