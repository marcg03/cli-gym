#!/bin/sh
awk '/a/ {n++} END {print n}' grep.sh
