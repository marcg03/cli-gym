mkdir -p store/.git/refs/heads
echo "ref: refs/heads/main" > store/.git/HEAD
echo 1234 > store/.git/refs/heads/main
