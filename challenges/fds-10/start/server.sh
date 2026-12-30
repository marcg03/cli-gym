#!/bin/sh
# Logs a startup report, then a line every fifth of a second for ten minutes.
i=0
while [ $i -lt 2000 ]; do i=$((i + 1)); echo "loaded module $i of 2000"; done
while [ $i -lt 5000 ]; do i=$((i + 1)); echo "request $i ok"; sleep 0.2; done
