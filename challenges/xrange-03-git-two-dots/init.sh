git init -q -b main repo && cd repo
git config user.email a@example.com; git config user.name A
c() { echo "$1" >> f; git add f; git commit -q -m "$1"; }
c base1; c base2
git switch -q -c feature; c "feature one"; c "feature two"
git switch -q main; c "main later"
true
