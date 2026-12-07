let pkgs = import <nixpkgs> { }; in
pkgs.stdenv.mkDerivation {
  name = "prebuilt";
  dontUnpack = true;
  buildPhase = ''
    printf '#include <stdio.h>\nint main(void) { puts("tool 3.1"); return 0; }\n' > tool.c
    $CC tool.c -o tool -Wl,--dynamic-linker=/lib64/ld-linux-x86-64.so.2
  '';
  installPhase = "install -Dm755 tool $out/tool";
  dontPatchELF = true;
}
