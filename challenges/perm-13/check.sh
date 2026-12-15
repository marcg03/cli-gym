#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
want='755 site
755 site/bin
755 site/bin/run.sh
755 site/css
644 site/css/a.css
644 site/index.html'
got=$(find site -printf '%m %p\n' | sort -k2)
[ "$got" = "$want" ] || { echo "failed: modes are not right yet:"; echo "$got"; exit 1; }
echo right
