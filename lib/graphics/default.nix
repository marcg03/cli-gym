# Tools for the graphics drills (raylib in C, GLSL shaders). Programs open a
# window on your desktop, with OpenGL from the gym's own Mesa: on your GPU when
# Mesa has a driver for it (Intel, AMD), else on the CPU (llvmpipe). Set
# GYM_SOFTWARE_GL=1 to force the CPU. A drill adds them with
#   tools = pkgs: import ../../lib/graphics pkgs ./.;
#   display = true;
# where ./. is its folder: start/ plus solution.sh make the official program.
pkgs: drill:
let
  inherit (import ./shared.nix pkgs) pkgConfig window shaderView fontsConf;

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
      FONTCONFIG_FILE = "${fontsConf}";
      LIBGL_DRIVERS_PATH = "${pkgs.mesa}/lib/dri";
      __EGL_VENDOR_LIBRARY_FILENAMES = "${pkgs.mesa}/share/glvnd/egl_vendor.d/50_mesa.json";
    };
    text = builtins.readFile ./play.sh;
  };
in
with pkgs; [ gcc gnumake pkgConfig glslang play solution ]
