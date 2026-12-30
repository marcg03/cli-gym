gcc -shared -fPIC -o lib/libsave.so save.c
rm save.c
./build.sh
./game > /dev/null
