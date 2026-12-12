# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
# The library geo, installed in deps/ as a package manager would.
mkdir -p deps/lib deps/include
printf 'int geo_area(int w, int h);\n' > deps/include/geo.h
printf 'int geo_area(int w, int h) { return w * h; }\n' > geo.c
gcc -c geo.c -o geo.o && ar rcs deps/lib/libgeo.a geo.o && rm geo.c geo.o
