# Tools for the graphics drills (raylib in C, GLSL shaders). Everything renders
# headless: Xvfb is the screen and Mesa's llvmpipe draws on the CPU, so no GPU
# and no display are needed. A challenge adds them with
#   tools = pkgs: import ../../lib/graphics pkgs;
pkgs:
let
  inherit (pkgs) lib;

  # pkg-config that knows where raylib is, so `pkg-config --cflags --libs raylib` works.
  pkgConfig = pkgs.writeShellScriptBin "pkg-config" ''
    PKG_CONFIG_PATH=${pkgs.raylib}/lib/pkgconfig exec ${pkgs.pkg-config}/bin/pkg-config "$@"
  '';

  # The fake clock loaded into every rendered program. See clock.c.
  clock = pkgs.runCommandCC "render-clock" { buildInputs = [ pkgs.raylib ]; } ''
    mkdir -p $out/lib
    cc -shared -fPIC ${./clock.c} -lraylib -o $out/lib/clock.so
  '';

  # Draws a fragment shader over a 256x256 window. See shader-view.c.
  shaderView = pkgs.runCommandCC "shader-view" { buildInputs = [ pkgs.raylib ]; } ''
    mkdir -p $out/bin
    cc ${./shader-view.c} -lraylib -o $out/bin/shader-view
  '';

  # Software OpenGL: Mesa's llvmpipe, for Xvfb and for the program.
  glEnv = {
    LIBGL_ALWAYS_SOFTWARE = "1";
    LIBGL_DRIVERS_PATH = "${pkgs.mesa}/lib/dri";
    __EGL_VENDOR_LIBRARY_FILENAMES = "${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json";
    GYM_GL_LIBS = "${pkgs.mesa}/lib";
  };

  render = pkgs.writeShellApplication {
    name = "render";
    runtimeInputs = with pkgs; [ coreutils gnugrep gawk xorg-server imagemagick chafa glslang shaderView ];
    checkPhase = "";
    runtimeEnv = glEnv // { GYM_CLOCK = "${clock}/lib/clock.so"; };
    text = builtins.readFile ./render.sh;
  };

  # The real thing, in a window on your desktop. See play.sh.
  play = pkgs.writeShellApplication {
    name = "play";
    runtimeInputs = [ pkgs.coreutils shaderView ];
    checkPhase = "";
    runtimeEnv = glEnv;
    text = builtins.readFile ./play.sh;
  };
in
with pkgs; [ gcc gnumake pkgConfig glslang chafa imagemagick render play ]
