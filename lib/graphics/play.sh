# play ./main | play shader.frag: runs it for real, in a window on your
# desktop, with the real clock and your keyboard and mouse. Just for fun: the
# checks use render. OpenGL is Mesa's llvmpipe, on the CPU.
target=${1:-}
if [ -z "$target" ]; then
  echo "usage: play ./main | play shader.frag" >&2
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
LD_LIBRARY_PATH="$GYM_GL_LIBS" exec "${program[@]}"
