# Tools for the graphics drills (raylib in C, GLSL shaders). Programs open a
# window on your desktop, with OpenGL from Mesa's llvmpipe, on the CPU, so no
# GPU setup is needed. A drill adds them with
#   tools = pkgs: import ../../lib/graphics pkgs ./.;
#   display = true;
# where ./. is its folder: start/ plus solution.sh make the official program.
pkgs: drill:
let
  # pkg-config that knows where raylib is, so `pkg-config --cflags --libs raylib` works.
  pkgConfig = pkgs.writeShellScriptBin "pkg-config" ''
    PKG_CONFIG_PATH=${pkgs.raylib}/lib/pkgconfig exec ${pkgs.pkg-config}/bin/pkg-config "$@"
  '';

  # Titles and places the two windows of gym check. See window.c.
  window = pkgs.runCommandCC "play-window" { buildInputs = [ pkgs.raylib ]; } ''
    mkdir -p $out/lib
    cc -shared -fPIC ${./window.c} -lraylib -o $out/lib/window.so
  '';

  # Draws a fragment shader over a 256x256 window. See shader-view.c.
  shaderView = pkgs.runCommandCC "shader-view" { buildInputs = [ pkgs.raylib ]; } ''
    mkdir -p $out/bin
    cc ${./shader-view.c} -lraylib -o $out/bin/shader-view
  '';

  # The official solution: start/ with solution.sh applied, built if it has a
  # Makefile. `play --solution`, `solution` and the check use it.
  official = pkgs.runCommandCC "official" { nativeBuildInputs = [ pkgs.gnumake pkgConfig ]; } ''
    cp -r --no-preserve=mode ${drill + "/start"} $out
    cd $out
    bash ${drill + "/solution.sh"}
    if [ -e Makefile ]; then make; fi
  '';

  # `solution`: prints the official code.
  solution = pkgs.writeShellScriptBin "solution" ''
    cd ${official}
    for f in main.c shader.frag; do
      [ -e "$f" ] && { echo "Official $f:"; echo; cat "$f"; }
    done
    exit 0
  '';

  play = pkgs.writeShellApplication {
    name = "play";
    runtimeInputs = [ pkgs.coreutils pkgs.gnugrep pkgs.glslang shaderView ];
    checkPhase = "";
    runtimeEnv = {
      GYM_OFFICIAL = "${official}";
      GYM_WINDOW = "${window}/lib/window.so";
      GYM_GL_LIBS = "${pkgs.mesa}/lib";
      # Window decorations (on Wayland) look up fonts; give them a config.
      FONTCONFIG_FILE = "${pkgs.makeFontsConf { fontDirectories = [ pkgs.dejavu_fonts ]; }}";
      LIBGL_ALWAYS_SOFTWARE = "1";
      LIBGL_DRIVERS_PATH = "${pkgs.mesa}/lib/dri";
      __EGL_VENDOR_LIBRARY_FILENAMES = "${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json";
    };
    text = builtins.readFile ./play.sh;
  };
in
with pkgs; [ gcc gnumake pkgConfig glslang play solution ]
