# render TARGET [OUT.png]: runs a raylib program (./main) or draws a fragment
# shader (*.frag) on a headless screen, saves its window to OUT.png (render.png
# by default) and shows it in the terminal. -q: save only, show nothing.
quiet=
[ "${1:-}" = -q ] && { quiet=1; shift; }
target=${1:-}
out=${2:-render.png}
if [ -z "$target" ]; then
  echo "usage: render ./main | render shader.frag" >&2
  exit 2
fi

case $target in
  *.frag)
    [ -f "$target" ] || { echo "render: $target does not exist" >&2; exit 2; }
    # A clear compile error beats a blank picture.
    if ! log=$(glslangValidator "$target"); then
      echo "render: $target does not compile:" >&2
      echo "$log" | grep -v '^\S*\.frag$' >&2
      exit 1
    fi
    program=(shader-view "$target") ;;
  *)
    [ -x "$target" ] || { echo "render: $target is not a program (build it first?)" >&2; exit 2; }
    program=("$(realpath "$target")") ;;
esac

tmp=$(mktemp -d)
cleanup() {
  [ -n "${app:-}" ] && kill "$app" 2>/dev/null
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
export DISPLAY=":$(cat "$tmp/display")"

LD_LIBRARY_PATH="$GYM_GL_LIBS" "${program[@]}" >"$tmp/app.log" 2>&1 &
app=$!

# Wait for the program's window: the biggest window on the screen.
win=
for _ in $(seq 100); do
  win=$(xwininfo -root -children 2>/dev/null |
        awk '$1 ~ /^0x/ { for (i = 2; i <= NF; i++) if ($i ~ /^[0-9]+x[0-9]+\+/) {
               split($i, s, /[x+]/); if (s[1] * s[2] > best) { best = s[1] * s[2]; id = $1 } } }
             END { print id }')
  [ -n "$win" ] && break
  kill -0 "$app" 2>/dev/null || break
  sleep 0.1
done
if [ -z "$win" ]; then
  echo "render: no window appeared. The program said:" >&2
  cat "$tmp/app.log" >&2
  exit 1
fi
sleep 1  # let it draw a few frames
import -window "$win" "$out"

if [ -z "$quiet" ]; then
  chafa --size=60x30 "$out"
  echo "saved $out ($(identify -format '%wx%h' "$out"))"
fi
