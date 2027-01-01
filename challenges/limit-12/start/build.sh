#!/bin/sh
# Stands in for a real build. note-run saves how it was started, for gym check.
note-run build
echo "ulimit=$(ulimit -v)" >> /run/build
for i in 1 2 3 4; do sleep 1 & done    # the compilers
wait
echo "done"
