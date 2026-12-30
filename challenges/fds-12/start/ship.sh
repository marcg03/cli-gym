#!/bin/sh
# Every second, sends what is in app.log.
while sleep 1; do
  ./send < app.log
done
