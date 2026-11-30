# render TARGET [OUT.png]: runs a raylib program (./main) or draws a fragment
# shader (*.frag) on a headless screen, saves its window to OUT.png (render.png
# by default) and shows it in the terminal. -q: save only, show nothing.
# RENDER_TIME=1.5 freezes a shader's `time` uniform at 1.5 seconds.
quiet=
[ "${1:-}" = -q ] && { quiet=1; shift; }
target=${1:-}
name=${2:-render.png}
out=$(realpath -m "$name")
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
    program=("./$(basename "$target")")
    cd "$(dirname "$target")" ;;  # so it finds its files, such as textures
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
for _ in $(seq 100); do xwininfo -root >/dev/null 2>&1 && break; sleep 0.1; done

# The program's window: the biggest one that is on screen.
find_window() {
  xwininfo -root -children 2>/dev/null |
    awk '$1 ~ /^0x/ { for (i = 2; i <= NF; i++) if ($i ~ /^[0-9]+x[0-9]+\+/) {
           split($i, s, /[x+]/); if (s[1] * s[2] > best) { best = s[1] * s[2]; id = $1 } } }
         END { print id }' |
    while read -r id; do
      [ -n "$id" ] && xwininfo -id "$id" 2>/dev/null | grep -q IsViewable && echo "$id"
    done || true
}

# Start the program and wait for its window. A program can fail to reach a
# screen that has only just started, so it gets three tries.
win=
for _ in 1 2 3; do
  LD_LIBRARY_PATH="$GYM_GL_LIBS" "${program[@]}" >"$tmp/app.log" 2>&1 &
  app=$!
  for _ in $(seq 100); do
    win=$(find_window)
    [ -n "$win" ] && break
    kill -0 "$app" 2>/dev/null || break
    sleep 0.1
  done
  [ -n "$win" ] && break
  kill "$app" 2>/dev/null || true
  wait "$app" 2>/dev/null || true
  app=
  sleep 0.5
done
if [ -z "$win" ]; then
  echo "render: no window appeared. The program said:" >&2
  cat "$tmp/app.log" >&2
  exit 1
fi

# Let it draw, then take pictures until two in a row are the same (an animated
# shader never settles, so stop after a few seconds).
sleep 0.5
import -window "$win" "ppm:$tmp/a.ppm"
for _ in $(seq 20); do
  sleep 0.2
  import -window "$win" "ppm:$tmp/b.ppm"
  cmp -s "$tmp/a.ppm" "$tmp/b.ppm" && break
  mv "$tmp/b.ppm" "$tmp/a.ppm"
done
magick "$tmp/b.ppm" "$out"

if [ -z "$quiet" ]; then
  chafa --size=60x30 "$out"
  echo "saved $name ($(identify -format '%wx%h' "$out"))"
fi
