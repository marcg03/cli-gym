#!/usr/bin/env bash
# The check shared by the graphics drills. It runs solution.sh on a fresh copy of
# start/, renders that and the player's work in /root the same way, and compares
# the pictures with a small tolerance. A drill with a Makefile is a raylib
# program: both are built with make and ./main is rendered. Otherwise the
# drill is a shader and shader.frag is rendered.
# Exit 0 = solved.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
mkdir "$work/ref"
cp -r --no-preserve=mode "$CHALLENGE/start/." "$work/ref/"
(cd "$work/ref" && bash "$CHALLENGE/solution.sh" >/dev/null 2>&1) || { echo "the reference solution failed"; exit 2; }

if [ -e "$CHALLENGE/start/Makefile" ]; then
  (cd "$work/ref" && make -s >/dev/null 2>&1) || { echo "the reference solution does not build"; exit 2; }
  if ! make -s; then echo "failed: make could not build main"; exit 1; fi
  target=main
else
  target=shader.frag
fi
# Both are drawn with the same fake clock, and compared at frames 5, 137 and 555,
# so a moving picture must move the same way.
mkdir "$work/expected" "$work/got"
render -q -o "$work/expected" "$work/ref/$target" || { echo "the reference solution does not render"; exit 2; }
if ! render -q -o "$work/got" "./$target"; then echo "failed: $target did not render"; exit 1; fi

for n in 5 137 555; do
  expected=$work/expected/frame-$n.png got=$work/got/frame-$n.png
  size=$(magick identify -format '%wx%h' "$expected")
  got_size=$(magick identify -format '%wx%h' "$got")
  if [ "$size" = "$got_size" ]; then
    # Count the pixels where a color channel is off by more than 5%.
    diff=$(magick "$expected" "$got" -compose difference -composite \
           -separate -evaluate-sequence max -threshold 5% -format '%[fx:round(mean*w*h)]' info:)
    total=$(( ${size%x*} * ${size#*x} ))
    # Up to 0.5% of the pixels may differ: edges can be drawn slightly differently.
    [ "$diff" -le $(( total / 200 )) ] && continue
    echo "failed at frame $n: $diff of $total pixels differ"
  else
    echo "failed at frame $n: the window is $got_size, expected $size"
  fi
  echo "expected:"
  chafa --size=40x20 "$expected"
  echo "got:"
  chafa --size=40x20 "$got"
  exit 1
done
echo "right"
