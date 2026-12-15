pkill -x debuginfod 2>/dev/null || true
rm -rf /tmp/.debugstore ~/.cache/debuginfod_client
mkdir -p /tmp/.debugstore
gcc -g -O0 -Wl,--build-id -o /tmp/.debugstore/walk walk.c && rm walk.c
strip -o walk /tmp/.debugstore/walk
(cd /tmp/.debugstore && nohup debuginfod -F . -p 8002 -d /tmp/.debugstore.sqlite >/dev/null 2>&1 &)
gdb -q -batch -ex run -ex 'generate-core-file core' ./walk >/dev/null 2>&1
sleep 3
