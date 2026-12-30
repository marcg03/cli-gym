#!/bin/sh
# Keeps the old log as app.log.1 and empties app.log for the running server.
cp app.log app.log.1
: > app.log
