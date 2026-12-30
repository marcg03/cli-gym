#!/bin/sh
# Prints the table on standard input with its header first, biggest amount next.
head -n 1
sort -t, -k3,3nr
