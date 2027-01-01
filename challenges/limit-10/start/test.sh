#!/bin/sh
# Stands in for a real test. note-run saves how it was started, for gym check.
note-run test
setsid sleep 7171 &    # the server
echo "server started, waiting for it"
sleep 3600
