gcc -shared -fPIC -o libgeo.so geo.c
gcc -o app main.c -L. -lgeo
LD_LIBRARY_PATH=. ./app > out.txt
