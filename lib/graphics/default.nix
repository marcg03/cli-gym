# Tools for the graphics drills (raylib in C, GLSL shaders). Everything renders
# headless: Xvfb is the screen and Mesa's llvmpipe draws on the CPU, so no GPU
# and no display are needed. A drill adds them with
#   tools = pkgs: import ../../lib/graphics pkgs ./.;
# where ./. is its folder: start/ plus solution.sh make the official program.
pkgs: drill:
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

  # Titles and places the two windows of gym check --play. See window.c.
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
  # Makefile. `render --solution`, `play --solution` and `solution` use it.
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

  # Software OpenGL: Mesa's llvmpipe, for Xvfb and for the program.
  glEnv = {
    GYM_OFFICIAL = "${official}";
    LIBGL_ALWAYS_SOFTWARE = "1";
    LIBGL_DRIVERS_PATH = "${pkgs.mesa}/lib/dri";
    __EGL_VENDOR_LIBRARY_FILENAMES = "${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json";
    GYM_GL_LIBS = "${pkgs.mesa}/lib";
  };

  render = pkgs.writeShellApplication {
    name = "render";
    runtimeInputs = with pkgs; [ coreutils gnugrep gawk xorg-server imagemagick glslang shaderView show ];
    checkPhase = "";
    runtimeEnv = glEnv // { GYM_CLOCK = "${clock}/lib/clock.so"; };
    text = builtins.readFile ./render.sh;
  };

  # Shows pictures side by side, in a window. See show.sh.
  show = pkgs.writeShellApplication {
    name = "gym-show";
    runtimeInputs = with pkgs; [ coreutils procps imagemagick feh ];
    checkPhase = "";
    runtimeEnv.GYM_FONT = "${pkgs.dejavu_fonts}/share/fonts/truetype/DejaVuSans.ttf";
    text = builtins.readFile ./show.sh;
  };

  # The real thing, in a window on your desktop. See play.sh.
  play = pkgs.writeShellApplication {
    name = "play";
    runtimeInputs = [ pkgs.coreutils shaderView ];
    checkPhase = "";
    runtimeEnv = glEnv // { GYM_WINDOW = "${window}/lib/window.so"; };
    text = builtins.readFile ./play.sh;
  };
in
with pkgs; [ gcc gnumake pkgConfig glslang imagemagick render play solution show ]
