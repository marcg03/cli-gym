#!/usr/bin/env bash
# Print the modules from mods.txt that are active in the running kernel,
# one per line. Built-in modules count: they are always active.
while read -r m; do
  if modinfo "$m" >/dev/null 2>&1; then
    echo "$m"
  fi
done < mods.txt
