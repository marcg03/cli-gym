# gym-compare TARGET: runs TARGET (./main or shader.frag) and the official
# solution side by side in one window: a nested X server (Xephyr) on your
# desktop, as big as the two windows together, yours on the left.
target=$1
size=256x256
if [ -e "$GYM_OFFICIAL/main.c" ]; then
  size=$(grep -o 'InitWindow([0-9]*, *[0-9]*' "$GYM_OFFICIAL/main.c" | head -n 1 | tr -dc '0-9,' | tr , x)
fi
w=${size%x*} h=${size#*x}

tmp=$(mktemp -d)
Xephyr -displayfd 3 -screen "$((2 * w + 8))x$h" -title "gym check: yours (left) | official (right)" \
  -no-host-grab -nolisten tcp 3>"$tmp/display" 2>"$tmp/xephyr.log" &
xephyr=$!
trap 'kill $(jobs -p) 2>/dev/null; rm -rf "$tmp"' EXIT
for _ in $(seq 50); do [ -s "$tmp/display" ] && break; sleep 0.1; done
if [ ! -s "$tmp/display" ]; then
  echo "could not open the window:"; cat "$tmp/xephyr.log"; exit 1
fi

# Inside it: X11 only, each program on its side (window.c).
export DISPLAY=":$(cat "$tmp/display")"
unset WAYLAND_DISPLAY
GYM_WINDOW_SIDE=left play "$target" >/tmp/yours.log 2>&1 &
GYM_WINDOW_SIDE=right play --solution >/tmp/official.log 2>&1 &
wait "$xephyr"  # until you close the window
