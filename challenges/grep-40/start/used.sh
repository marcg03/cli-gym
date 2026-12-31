#!/bin/sh
while read -r text; do
    if grep -q "$text" deploy.txt 2>/dev/null; then
        echo "$text: used"
    else
        echo "$text: missing"
    fi
done < wanted.txt
