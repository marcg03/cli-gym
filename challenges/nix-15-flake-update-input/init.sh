mkdir -p /tmp/helpers
echo '{ outputs = { self }: { lib.double = x: 2 * x; }; }' > /tmp/helpers/flake.nix
nix flake lock 2>/dev/null
sed -i 's/2 \* x/3 * x/' /tmp/helpers/flake.nix
