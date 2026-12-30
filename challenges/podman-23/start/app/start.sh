#!/bin/sh
# total memory, in bytes
total=$(($(awk '/^MemTotal:/ { print $2 }' /proc/meminfo) * 1024))
cache=$((total / 2))

# fill the cache
dd if=/dev/zero of=/dev/null bs=$cache count=1 2> /dev/null || exit $?
echo "cache ready: $cache bytes"
exec sleep infinity
