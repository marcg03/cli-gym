#!/bin/sh
# Prints a small package set as a Nix expression, like the generators that turn
# a lock file into Nix code.
for name in zlib-1.3 zlib-ng-2.1 curl-8.4; do
  attr=${name%-*}
  echo "$attr = derivation { name = \"$name\"; system = builtins.currentSystem;"
  echo "  builder = \"/bin/sh\"; args = [ \"-c\" \"echo $name > \$out\" ]; };"
done | { echo "{"; cat; echo "}"; }
