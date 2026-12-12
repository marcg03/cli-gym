#!/bin/sh
seq "$1" | sort -R | sort -n > /dev/null
