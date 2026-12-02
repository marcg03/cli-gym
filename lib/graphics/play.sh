# play ./main | play shader.frag | play --solution: runs it (or the official
# solution) for real, in a window on your
# desktop, with the real clock and your keyboard and mouse. Just for fun: the
# checks use render. OpenGL is Mesa's llvmpipe, on the CPU.
target=${1:-}
if [ "$target" = --solution ]; then
  target=$GYM_OFFICIAL/main
  [ -e "$GYM_OFFICIAL/shader.frag" ] && target=$GYM_OFFICIAL/shader.frag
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
  *.frag) program=(shader-view "$(realpath "$target")") ;;
  *) [ -x "$target" ] || { echo "play: $target is not a program (build it first?)" >&2; exit 2; }
     program=("./$(basename "$target")") ;;
esac
cd "$(dirname "$target")"
# gym check --play names and places the window through GYM_WINDOW_* (window.c).
preload=
[ -n "${GYM_WINDOW_TITLE:-}" ] && preload=$GYM_WINDOW
LD_PRELOAD=$preload LD_LIBRARY_PATH="$GYM_GL_LIBS" exec "${program[@]}"
