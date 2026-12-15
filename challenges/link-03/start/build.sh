#!/bin/sh
set -e
gcc -static -Lstatic-libs -lm -o orbit orbit.o
