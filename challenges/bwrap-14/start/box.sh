#!/bin/sh
bwrap --ro-bind / / --dev /dev --proc /proc "$@"
