gcc -shared -fPIC -o lib/libsun.so sun.c
gcc -shared -fPIC -o lib/libmoon.so moon.c
gcc -o app main.c -Llib -lmoon -lsun -Wl,-rpath,'$ORIGIN/lib'
rm sun.c moon.c main.c
