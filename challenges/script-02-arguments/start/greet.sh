#!/usr/bin/env bash
echo "got $# names"
for name in "$@"; do
  echo "hello $name"
done
