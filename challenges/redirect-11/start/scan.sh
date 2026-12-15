#!/usr/bin/env bash
while read -r host; do
  ./check-host "$host"
done < hosts.txt
