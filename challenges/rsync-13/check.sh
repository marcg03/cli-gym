#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
want='755 public
644 public/about.html
755 public/img
644 public/img/logo.png
644 public/index.html'
got=$(find public -printf '%m %p\n' | sort -k2)
[ "$got" = "$want" ] && { echo right; exit 0; }
echo "failed: modes in public:"; echo "$got"; exit 1
