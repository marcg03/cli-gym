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

  # Places the two programs side by side in gym check's window. See window.c.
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

  # `gym-compare TARGET`: yours and the official one in one window. See compare.sh.
  compare = pkgs.writeShellApplication {
    name = "gym-compare";
    runtimeInputs = [ pkgs.coreutils pkgs.gnugrep pkgs.xorg-server play ];
    checkPhase = "";
    runtimeEnv = {
      GYM_OFFICIAL = "${official}";  # for its window size
      # OpenGL inside the nested X server, from Mesa as well.
      LIBGL_DRIVERS_PATH = "${pkgs.mesa}/lib/dri";
    };
    text = builtins.readFile ./compare.sh;
  };
in
with pkgs; [ gcc gnumake pkgConfig glslang play solution compare ]
