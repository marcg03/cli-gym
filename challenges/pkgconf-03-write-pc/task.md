The library `geo` is installed in `deps` (headers in `deps/include`,
`libgeo.a` in `deps/lib`), version 1.2, without a pkg-config file. Write
`deps/lib/pkgconfig/geo.pc` so that pkg-config gives its compile and link
flags (users must also define `GEO_STATIC`).

