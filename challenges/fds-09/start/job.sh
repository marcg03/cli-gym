#!/bin/sh
# Three steps; the second one has something to complain about.
echo "step 1: copied 1200 files"
echo "warning: 3 files were skipped" >&2
echo "step 2: checked 1197 files"
echo "warning: disk is 91% full" >&2
echo "step 3: done"
