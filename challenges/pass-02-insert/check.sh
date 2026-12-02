#!/usr/bin/env bash
got=$(pass show email/tuta 2>/dev/null) || { echo "failed: there is no entry email/tuta yet"; exit 1; }
[ "$got" = plum-otter-55 ] || { echo "failed: email/tuta holds '$got', not plum-otter-55"; exit 1; }
echo "right"
