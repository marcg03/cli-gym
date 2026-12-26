#!/bin/sh
bwrap --ro-bind / / --dev /dev --unshare-pid --proc /proc "$@"
