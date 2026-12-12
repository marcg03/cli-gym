#!/bin/sh
head -c 50000 /dev/zero > big.bin && echo written > done.txt
