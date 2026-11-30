#!/usr/bin/env bash
# The check shared by the graphics drills. It runs solution.sh on a fresh copy of
# start/, renders that and the player's work in /root the same way, and compares
# the two pictures with a small tolerance. A drill with a Makefile is a raylib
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
# Shaders that use `time` are compared at each time listed in the drill's file
# named times, so an answer can't be a single frozen picture.
times=$(cat "$CHALLENGE/times" 2>/dev/null || echo 1)
for t in $times; do
  export RENDER_TIME=$t
  render -q "$work/ref/$target" "$work/expected.png" || { echo "the reference solution does not render"; exit 2; }
  if ! render -q "./$target" "$work/got.png"; then echo "failed: $target did not render"; exit 1; fi

  size=$(magick identify -format '%wx%h' "$work/expected.png")
  got_size=$(magick identify -format '%wx%h' "$work/got.png")
  if [ "$size" = "$got_size" ]; then
    # Count the pixels where a color channel is off by more than 5%.
    diff=$(magick "$work/expected.png" "$work/got.png" -compose difference -composite \
           -separate -evaluate-sequence max -threshold 5% -format '%[fx:round(mean*w*h)]' info:)
    total=$(( ${size%x*} * ${size#*x} ))
    # Up to 0.5% of the pixels may differ: edges can be drawn slightly differently.
    [ "$diff" -le $(( total / 200 )) ] && continue
    echo "failed: $diff of $total pixels differ"
  else
    echo "failed: the window is $got_size, expected $size"
  fi
  [ "$times" = 1 ] || echo "(at time = $t)"
  echo "expected:"
  chafa --size=40x20 "$work/expected.png"
  echo "got:"
  chafa --size=40x20 "$work/got.png"
  exit 1
done
echo "right"
