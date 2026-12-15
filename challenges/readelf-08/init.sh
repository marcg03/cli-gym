gcc -shared -fPIC -Wl,-soname,libzip.so.3 -o lib/libzip.so.3.1 zip.c
rm zip.c
