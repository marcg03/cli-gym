# render [--solution] TARGET [FRAME...]: runs a raylib program (./main) or draws a fragment
# shader (*.frag) on a headless screen, saves the given frames (by default 5,
# 137 and 555, the ones the checks compare) as frame-<n>.png and shows them in
# a window. The clock is fake: frame n is at n / 50 seconds.
# -q: save only, show nothing. -o DIR: save in DIR instead of here.
# --solution: the official solution instead, saved in official/.
quiet=
dir=.
official=
while :; do
  case ${1:-} in
    -q) quiet=1; shift ;;
    -o) dir=$2; shift 2 ;;
    --solution) official=1; shift ;;
    *) break ;;
  esac
done
if [ -n "$official" ]; then
  target=$GYM_OFFICIAL/main
  [ -e "$GYM_OFFICIAL/shader.frag" ] && target=$GYM_OFFICIAL/shader.frag
  [ "$dir" = . ] && { dir=official; mkdir -p official; }
else
  target=${1:-}
  shift || true
fi
if [ -z "$target" ]; then
  echo "usage: render ./main [FRAME...] | render shader.frag [FRAME...] | render --solution [FRAME...]" >&2
  exit 2
fi
frames=${*:-5 137 555}
shown=$dir
dir=$(realpath "$dir")

case $target in
  *.frag)
    [ -f "$target" ] || { echo "render: $target does not exist" >&2; exit 2; }
    # A clear compile error beats a blank picture.
    if ! log=$(glslangValidator "$target"); then
      echo "render: $target does not compile:" >&2
      echo "$log" | grep -v '^\S*\.frag$' >&2
      exit 1
    fi
    program=(shader-view "$(realpath "$target")") ;;
  *)
    [ -x "$target" ] || { echo "render: $target is not a program (build it first?)" >&2; exit 2; }
    program=("./$(basename "$target")") ;;
esac

tmp=$(mktemp -d)
cleanup() {
  [ -n "${xvfb:-}" ] && kill "$xvfb" 2>/dev/null
  wait 2>/dev/null
  rm -rf "$tmp"
}
trap cleanup EXIT

# A virtual screen; Xvfb picks a free display number and writes it to fd 3.
Xvfb -displayfd 3 -screen 0 1024x768x24 -nolisten tcp 3>"$tmp/display" 2>"$tmp/xvfb.log" &
xvfb=$!
for _ in $(seq 100); do [ -s "$tmp/display" ] && break; sleep 0.1; done
[ -s "$tmp/display" ] || { echo "render: the virtual screen did not start" >&2; cat "$tmp/xvfb.log" >&2; exit 3; }

# The program runs from its own folder, so it finds its files such as textures.
# It saves the frames itself and stops after the last one (see clock.c). A
# program can fail to reach a screen that has only just started: three tries.
for n in $frames; do rm -f "$dir/frame-$n.png"; done
for try in 1 2 3; do
  ok=1
  (cd "$(dirname "$target")" &&
   DISPLAY=":$(cat "$tmp/display")" RENDER_FRAMES="$frames" RENDER_DIR="$dir" \
   LD_PRELOAD="$GYM_CLOCK" LD_LIBRARY_PATH="$GYM_GL_LIBS" \
   timeout 60 "${program[@]}" >"$tmp/app.log" 2>&1) || true
  for n in $frames; do [ -f "$dir/frame-$n.png" ] || ok=; done
  [ -n "$ok" ] && break
  grep -q "Failed to initialize GLFW" "$tmp/app.log" || break
  [ "$try" = 3 ] || sleep 0.5
done
if [ -z "$ok" ]; then
  echo "render: the program stopped before the frames were drawn. It said:" >&2
  grep -v '^INFO' "$tmp/app.log" >&2
  exit 1
fi

if [ -z "$quiet" ]; then
  pics=()
  for n in $frames; do
    pics+=("$(awk -v n="$n" 'BEGIN { printf "frame %d (%.2f s)", n, n / 50 }')" "$dir/frame-$n.png")
  done
  gym-show 3 "${pics[@]}"
  echo "saved $(for n in $frames; do printf '%s/frame-%s.png ' "$shown" "$n"; done)"
fi
