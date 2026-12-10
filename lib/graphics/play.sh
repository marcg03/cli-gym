# play ./main | play shader.frag | play --solution: runs it (or the official
# solution) in a window on your desktop. GYM_WINDOW_TITLE and GYM_WINDOW_SIDE
# (left or right) name and place the window, for gym check (window.c).
target=${1:-}
if [ "$target" = --solution ]; then
  # A raylib drill can ship a shader too: its program comes first.
  target=$GYM_OFFICIAL/main
  [ -e "$target" ] || target=$GYM_OFFICIAL/shader.frag
fi
if [ -z "$target" ]; then
  echo "usage: play ./main | play shader.frag | play --solution" >&2
  exit 2
fi
if [ -z "${WAYLAND_DISPLAY:-}${DISPLAY:-}" ]; then
  echo "play: no desktop here. Start the drill from a terminal on your desktop" >&2
  echo "(it works in the sandbox, not in the VM)." >&2
  exit 1
fi
case $target in
  *.frag)
    [ -f "$target" ] || { echo "play: $target does not exist" >&2; exit 2; }
    # A clear compile error beats a blank window.
    for f in "$target" "$(dirname "$target")/shader.vert"; do
      [ -e "$f" ] || continue
      if ! log=$(glslangValidator "$f"); then
        echo "play: $f does not compile:" >&2
        echo "$log" | grep -v '^\S*\.\(frag\|vert\)$' >&2
        exit 1
      fi
    done
    # GLSL ES 1.00 (WebGL 1) needs an OpenGL ES context.
    viewer=shader-view
    [ "$(head -n 1 "$target")" = "#version 100" ] && viewer=shader-view-es
    program=("$viewer" "$(realpath "$target")") ;;
  *)
    [ -x "$target" ] || { echo "play: $target is not a program (build it first with make)" >&2; exit 2; }
    program=("./$(basename "$target")") ;;
esac
cd "$(dirname "$target")"  # so it finds its files, such as textures
# The GPU, unless GYM_SOFTWARE_GL=1 asks for the CPU (llvmpipe).
[ "${GYM_SOFTWARE_GL:-}" = 1 ] && export LIBGL_ALWAYS_SOFTWARE=1
preload=
[ -n "${GYM_WINDOW_TITLE:-}" ] && preload=$GYM_WINDOW
LD_PRELOAD=$preload LD_LIBRARY_PATH="$GYM_GL_LIBS" exec "${program[@]}"
