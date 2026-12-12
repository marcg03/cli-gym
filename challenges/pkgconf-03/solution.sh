mkdir -p deps/lib/pkgconfig
cat > deps/lib/pkgconfig/geo.pc <<EOF
prefix=$PWD/deps
libdir=\${prefix}/lib
includedir=\${prefix}/include

Name: geo
Description: Area of rectangles
Version: 1.2
Cflags: -I\${includedir} -DGEO_STATIC
Libs: -L\${libdir} -lgeo
EOF
