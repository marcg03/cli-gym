#!/usr/bin/env bash
# The check shared by the graphics drills. Your program (or shader) must build
# and draw frames 5, 137 and 555 without crashing; then you see each of them
# next to the official solution's and say whether yours does the same. Pixels
# are a poor judge of "the same": a ball that bounces 10 pixels early is fine.
# Without a terminal to ask (the self-test), it compares the pixels instead.
# gym check --play runs both live, side by side, instead of showing frames.
# Exit 0 = solved.
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

if [ -e Makefile ]; then
  if ! make -s; then echo "failed: make could not build main"; exit 1; fi
  target=./main
else
  target=./shader.frag
fi
if ! render -q -o "$work" "$target"; then echo "failed: $target did not run"; exit 1; fi
mkdir "$work/official"
render -q -o "$work/official" --solution || { echo "the official solution did not run"; exit 2; }

frames="5 137 555"
if [ ! -t 0 ]; then
  for n in $frames; do
    a=$work/official/frame-$n.png b=$work/frame-$n.png
    [ "$(magick identify -format '%wx%h' "$a")" = "$(magick identify -format '%wx%h' "$b")" ] || exit 1
    # Pixels where a color channel is off by more than 5%; up to 0.5% may be.
    diff=$(magick "$a" "$b" -compose difference -composite \
           -separate -evaluate-sequence max -threshold 5% -format '%[fx:round(mean*w*h)]' info:)
    [ "$diff" -le "$(magick identify -format '%[fx:floor(w*h/200)]' "$a")" ] || { echo "frame $n differs"; exit 1; }
  done
  echo "right"
  exit 0
fi

if [ "${1:-}" = --play ]; then
  echo "Yours runs in the left window, the official solution in the right one."
  GYM_WINDOW_TITLE=yours GYM_WINDOW_SIDE=left play "$target" >/dev/null &
  GYM_WINDOW_TITLE=official GYM_WINDOW_SIDE=right play --solution >/dev/null &
  trap 'kill $(jobs -p) 2>/dev/null; rm -rf "$work"' EXIT
else
  pics=()
  for n in $frames; do
    pics+=("yours, frame $n" "$work/frame-$n.png" "official, frame $n" "$work/official/frame-$n.png")
  done
  echo "Each row is one frame: yours on the left, the official solution on the right."
  gym-show 2 "${pics[@]}"
fi
echo "gym check --play runs both live, solution shows the official code, gym answer explains it."
read -r -p "Does yours do the same? [y/N] " yes
[ "$yes" = y ] || [ "$yes" = Y ] || { echo "not yet"; exit 1; }
echo "right"
