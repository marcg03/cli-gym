#!/usr/bin/env bash
exec 7>> deploy.lock    # held while deploying
./server &
echo $! > server.pid
