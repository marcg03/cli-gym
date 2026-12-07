# Answer: Package a CMake project

```nix
nativeBuildInputs = [ pkgs.cmake ];
cmakeFlags = [ "-DGREET_LOUD=ON" ];
```

- cmake's setup hook replaces the configure phase with
  `cmake -DCMAKE_INSTALL_PREFIX=$out ...` and builds in `build/`; make
  and make install then work as usual. Meson and ninja do the same
  (`mesonFlags`).

**Remember:** CMake = `nativeBuildInputs = [ cmake ]` + `cmakeFlags`.
