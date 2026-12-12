gcc -c geo.c
ar rcs libgeo.a geo.o
gcc -o app main.c -L. -lgeo
