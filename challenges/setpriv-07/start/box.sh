#!/bin/sh
setpriv --landlock-access fs --landlock-rule path-beneath:execute,read-file,read-dir:/ "$@"
