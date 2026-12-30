#!/bin/sh
gcc -Wall -Wextra -g -shared -fPIC -Wl,-z,defs -o game.so game.c
