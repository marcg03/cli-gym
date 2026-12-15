`route` and its library `lib/libgeo.so` are stripped; `route` crashed and left
`core`. Their debug files are in `incoming/` under meaningless names. Put them
in `debug/` the way gdb looks them up by build ID, so that
`gdb -iex 'set debug-file-directory /root/debug' ./route core` names every frame
by itself.
