#!/bin/sh
bwrap --ro-bind /usr /usr --ro-bind /bin /bin --dev /dev --proc /proc --tmpfs /tmp "$@"
