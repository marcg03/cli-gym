#!/usr/bin/env bash
for c in '|' / - '\' '|' / - '\'; do
    printf '\r%s' "$c"
    sleep 0.1
done
printf '\rdone\n'
