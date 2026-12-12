#!/usr/bin/env bash
got=$(pass show vps/hetzner 2>/dev/null) || { echo "failed: there is no entry vps/hetzner yet"; exit 1; }
want=$(cat "$CHALLENGE/start/hetzner.txt")
[ "$got" = "$want" ] || { echo "failed: vps/hetzner should hold all three lines of hetzner.txt"; echo "  got: $(echo "$got" | head -n 3 | paste -sd '|')"; exit 1; }
[ -e hetzner.txt ] && { echo "failed: hetzner.txt, in plain text, should be gone"; exit 1; }
echo "right"
