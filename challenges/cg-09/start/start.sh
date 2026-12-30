#!/bin/sh
for n in 1001 1002 1003; do
    sleep $n < /dev/null > /dev/null 2>&1 &
done
