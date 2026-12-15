for v in a b c; do gcc -g -O0 -Wl,--build-id -o build-$v ledger-$v.c; done
objcopy --only-keep-debug build-a debug/ledger-a.debug
objcopy --only-keep-debug build-b debug/ledger-b.debug
objcopy --only-keep-debug build-c debug/ledger-c.debug
strip -o ledger build-b
rm -f build-? ledger-?.c
gdb -q -batch -ex run -ex 'generate-core-file core' ./ledger >/dev/null 2>&1
