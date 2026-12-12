gcc -shared -fPIC -o libgeo.so geo.c && gcc -o app main.c -L. -lgeo -Wl,-rpath,'$ORIGIN/../lib' && rm main.c geo.c geo.h
