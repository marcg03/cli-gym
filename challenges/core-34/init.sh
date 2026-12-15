g++ -O0 -Wl,--build-id -o build/depot depot.cpp && rm depot.cpp
strip -o depot build/depot
gdb -q -batch -ex run -ex 'generate-core-file core' ./depot >/dev/null 2>&1
