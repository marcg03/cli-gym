mkdir -p /tmp/helpers
echo '{ outputs = { self }: { lib.double = x: 2 * x; }; }' > /tmp/helpers/flake.nix
nix flake lock 2>/dev/null
git init -q
git config user.name Marc
git config user.email marc@gym.local
git add flake.nix flake.lock
git commit -qm "Add answer flake"
sed -i 's/2 \* x/3 * x/' /tmp/helpers/flake.nix
