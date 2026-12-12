#!/usr/bin/env bash
printf 'Delete the old backups? [y/n] '
read -r key
if [ "$key" = y ]; then echo yes > answer.txt; else echo no > answer.txt; fi
