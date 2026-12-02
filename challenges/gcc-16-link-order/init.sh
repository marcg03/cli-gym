gcc -c geo.c && ar rcs libgeo.a geo.o && rm geo.o geo.c
printf '#!/bin/sh\ngcc -o app -L. -lgeo main.c\n' > build.sh
chmod +x build.sh
