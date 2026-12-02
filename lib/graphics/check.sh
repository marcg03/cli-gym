#!/usr/bin/env bash
# The check shared by the graphics drills. Yours must build (or compile, for a
# shader). Then it runs next to the official solution, in two windows, and you
# say whether yours does the same: pixels are a poor judge of "the same".
# Exit 0 = solved.
if [ -e Makefile ]; then
  make -s || { echo "failed: make could not build main"; exit 1; }
  target=./main
else
  glslangValidator shader.frag >/dev/null || { glslangValidator shader.frag; echo "failed: shader.frag does not compile"; exit 1; }
  target=./shader.frag
fi
if [ -z "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; then
  echo "warning: no desktop to show them on. Start the drill from a terminal on your desktop."
  exit 1
fi
echo "Yours runs in the left window, the official solution in the right one."
GYM_WINDOW_TITLE=yours GYM_WINDOW_SIDE=left play "$target" >/dev/null &
GYM_WINDOW_TITLE=official GYM_WINDOW_SIDE=right play --solution >/dev/null &
trap 'kill $(jobs -p) 2>/dev/null' EXIT
echo "solution shows the official code, gym answer explains it."
read -r -p "Does yours do the same? [y/N] " yes
[ "$yes" = y ] || [ "$yes" = Y ] || { echo "not yet"; exit 1; }
echo "right"
