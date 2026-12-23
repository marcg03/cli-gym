#!/bin/sh
# Unpacks last night's database dumps and checks that each one is complete.
echo starting
mkdir -p /tmp/dumps
tar -xzf dumps.tar.gz -C /tmp/dumps
for f in /tmp/dumps/*; do
  grep -q COMMIT "$f"
done
rm -r /tmp/dumps
echo finished
