#!/bin/sh
bwrap --ro-bind / / --dev /dev "$@"
