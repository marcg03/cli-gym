#!/bin/sh
# Starts the server, after stopping the one from an earlier start.
[ ! -e server.pid ] || kill "$(cat server.pid)" 2> /dev/null
./server.sh > app.log 2>&1 &
echo $! > server.pid
