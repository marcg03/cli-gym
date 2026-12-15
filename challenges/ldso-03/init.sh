gcc -shared -fPIC -o lib/libgeo.so geo.c -lm
gcc -o app main.c -Llib -lgeo -lm -Wl,-rpath,'$ORIGIN/lib'
rm geo.c main.c
