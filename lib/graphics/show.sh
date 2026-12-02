# gym-show COLUMNS LABEL IMAGE [LABEL IMAGE...]: lays the images out in a grid
# of COLUMNS, each with its label under it, and opens it in a window (feh).
cols=$1
shift
args=()
while [ $# -ge 2 ]; do
  args+=(-label "$1" "$2")
  shift 2
done
out=/tmp/gym-show.png
magick montage -font "$GYM_FONT" -pointsize 16 -background '#d8d8d8' \
  -tile "${cols}x" -geometry +8+8 "${args[@]}" "$out"
if [ -n "${DISPLAY:-}" ]; then
  pkill -x feh 2>/dev/null || true  # one window at a time
  feh --scale-down --title gym "$out" >/dev/null 2>&1 &
  echo "(opened in a window)"
else
  echo "warning: no display to show the pictures on (start the drill from your desktop)."
  echo "They are in $out."
fi
