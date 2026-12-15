for r in 1.4 1.5; do gcc -g -O0 -Wl,--build-id -o releases/$r/app releases/$r/app.c; done
cp releases/1.4/app ./app
gdb -q -batch -ex run -ex 'generate-core-file core' ./app >/dev/null 2>&1
cp releases/1.5/app ./app
