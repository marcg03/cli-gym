export PKG_CONFIG_PATH=$PWD/deps/lib/pkgconfig
gcc app.c $(pkg-config --cflags --libs geo) -o app
