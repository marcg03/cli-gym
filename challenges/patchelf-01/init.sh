mkdir -p vendor && gcc -shared -fPIC -o vendor/libgeo.so geo.c && gcc -o app main.c -Lvendor -lgeo && rm main.c geo.c geo.h
