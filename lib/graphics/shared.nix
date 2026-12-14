# What every graphics drill shares, whatever its code: pkg-config for raylib, the
# window helper, the shader viewers, Mesa and fonts. default.nix uses it, and
# lib/default.nix's infra keeps it through garbage collection.
pkgs:
rec {
  # pkg-config that knows where raylib is, so `pkg-config --cflags --libs raylib` works.
  pkgConfig = pkgs.writeShellScriptBin "pkg-config" ''
    PKG_CONFIG_PATH=${pkgs.raylib}/lib/pkgconfig exec ${pkgs.pkg-config}/bin/pkg-config "$@"
  '';

  # Titles and places the two windows of gym check. See window.c.
  window = pkgs.runCommandCC "play-window" { } ''
    mkdir -p $out/lib
    cc -shared -fPIC ${./window.c} -o $out/lib/window.so
  '';

  # raylib on OpenGL ES 2.0, the API of WebGL 1, for #version 100 shaders.
  raylibEs = pkgs.raylib.overrideAttrs (o: {
    cmakeFlags = o.cmakeFlags ++ [ "-DOPENGL_VERSION=ES 2.0" "-DBUILD_EXAMPLES=OFF" ];
  });

  # Draws a fragment shader over a 256x256 window. See shader-view.c.
  # shader-view-es does the same on OpenGL ES 2.0.
  shaderView = pkgs.runCommandCC "shader-view" { } ''
    mkdir -p $out/bin
    cc ${./shader-view.c} -I${pkgs.raylib}/include -L${pkgs.raylib}/lib -lraylib -o $out/bin/shader-view
    cc ${./shader-view.c} -I${raylibEs}/include -L${raylibEs}/lib -lraylib -o $out/bin/shader-view-es
  '';

  # Window decorations (on Wayland) look up fonts; give them a config.
  fontsConf = pkgs.makeFontsConf { fontDirectories = [ pkgs.dejavu_fonts ]; };
}
