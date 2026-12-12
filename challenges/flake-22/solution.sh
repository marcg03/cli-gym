nix search ./site format --json | grep -o '"packages\.[^"]*"' | sed 's/.*\.//; s/"//' > out.txt
