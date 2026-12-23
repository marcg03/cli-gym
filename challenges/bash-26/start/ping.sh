#!/usr/bin/env bash
while read -r h; do
    echo "ping $h"
done < hosts.txt
