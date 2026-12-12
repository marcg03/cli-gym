#!/usr/bin/env bash
name=world
loud=no
# Read the options here: -n NAME sets name, -l sets loud to yes.

msg="hello $name"
[ "$loud" = yes ] && msg=${msg^^}
echo "$msg"
