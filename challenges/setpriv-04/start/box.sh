#!/bin/sh
setpriv --reuid=nobody --regid=nogroup --clear-groups "$@"
