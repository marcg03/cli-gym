patchelf --set-soname libgeo.so.1 lib/libgeo.so
ln -sf libgeo.so lib/libgeo.so.1
gcc -o app main.c -Llib -lgeo -Wl,-rpath,'$ORIGIN/lib'
