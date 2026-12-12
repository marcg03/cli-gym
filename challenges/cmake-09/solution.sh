cat >> CMakeLists.txt <<'EOF'
find_package(PkgConfig REQUIRED)
pkg_check_modules(GEO REQUIRED IMPORTED_TARGET geo)
target_link_libraries(app PRIVATE PkgConfig::GEO)
EOF
PKG_CONFIG_PATH=$PWD/deps/lib/pkgconfig cmake -S . -B build >/dev/null
cmake --build build >/dev/null
