# Errors go to a log, shown only if a step fails.
log=$(mktemp); exec 3>&2 2>"$log"
trap 'st=$?; [ "$st" = 0 ] || { echo "gym: setting up this drill failed:"; cat "$log"; } >&3; rm -f "$log"' EXIT
set -e
# The library geo, installed in deps/ as a package manager would.
mkdir -p deps/lib deps/include
printf 'int geo_area(int w, int h);\n' > deps/include/geo.h
printf 'int geo_area(int w, int h) { return w * h; }\n' > geo.c
gcc -c geo.c -o geo.o && ar rcs deps/lib/libgeo.a geo.o && rm geo.c geo.o
mkdir -p deps/lib/cmake/Geo
cat > deps/lib/cmake/Geo/GeoConfig.cmake <<'EOF'
if(NOT TARGET Geo::geo)
  add_library(Geo::geo STATIC IMPORTED)
  set_target_properties(Geo::geo PROPERTIES
    IMPORTED_LOCATION "${CMAKE_CURRENT_LIST_DIR}/../../libgeo.a"
    INTERFACE_INCLUDE_DIRECTORIES "${CMAKE_CURRENT_LIST_DIR}/../../../include"
    INTERFACE_COMPILE_DEFINITIONS GEO_STATIC)
endif()
EOF
