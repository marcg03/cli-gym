#!/bin/sh
setpriv --reuid=alice --regid=users --clear-groups "$@"
