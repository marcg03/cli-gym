cat > CMakeLists.txt <<'EOF'
cmake_minimum_required(VERSION 3.20)
project(app C)
add_library(geo src/geo.c)
target_include_directories(geo PUBLIC include)
add_executable(app app.c)
target_link_libraries(app PRIVATE geo)
EOF
cmake -S . -B build >/dev/null && cmake --build build >/dev/null
