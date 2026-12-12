`./build.sh` fails with `undefined reference to 'area'` although `libgeo.a` has it.
Fix `build.sh` (still linking with `-lgeo`) so it builds `app`.
