nix flake check --no-build 2>&1 | grep -o 'checking derivation packages\.x86_64-linux\.[a-z-]*' | tail -n 1 | sed 's/.*\.//' > out.txt
