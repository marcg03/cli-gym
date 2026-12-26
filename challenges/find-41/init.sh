mkdir -p repo/.git/refs/heads
echo "ref: refs/heads/main" > repo/.git/HEAD
echo 1234 > repo/.git/refs/heads/main
