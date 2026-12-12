#!/usr/bin/env bash
printf 'Password: '
IFS= read -r pw
printf '%s\n' "$pw" > pw.txt
