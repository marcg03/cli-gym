#!/bin/bash
f="my report.txt"
if [ $f = *.txt ]; then
    echo text
else
    echo other
fi
