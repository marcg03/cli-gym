#!/bin/sh
gcc -Wall -Wextra -o game main.c -Llib -lsave -Wl,-rpath,'$ORIGIN/lib'
