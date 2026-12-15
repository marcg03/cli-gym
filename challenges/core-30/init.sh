g++ -g -O0 -o depot depot.cpp && rm depot.cpp
gdb -q -batch -ex run -ex 'generate-core-file core' ./depot >/dev/null 2>&1
