#!/usr/bin/env bash
# The check shared by the graphics drills. Yours must build (or compile, for a
# shader). Then it runs next to the official solution, in two windows, and you
# judge whether yours does the same: pixels are a poor judge of "the same".
# Exit 10 = shown, no verdict; anything else but 0 = failed.
if [ -e Makefile ]; then
  make -s || { echo "failed: make could not build main"; exit 1; }
  target=./main
else
  glslangValidator shader.frag >/dev/null || { glslangValidator shader.frag; echo "failed: shader.frag does not compile"; exit 1; }
  if [ -e shader.vert ]; then
    glslangValidator shader.vert >/dev/null || { glslangValidator shader.vert; echo "failed: shader.vert does not compile"; exit 1; }
  fi
  target=./shader.frag
fi
if [ -z "${DISPLAY:-}${WAYLAND_DISPLAY:-}" ]; then
  echo "warning: no desktop to show them on. Start the drill from a terminal on your desktop."
  exit 1
fi
echo "Yours runs in the left window, the official solution in the right one."
echo "Close them (or press Ctrl-C) to come back. solution shows the official code."
# Their output goes to logs, so it stays out of your terminal.
GYM_WINDOW_TITLE=yours GYM_WINDOW_SIDE=left play "$target" >/tmp/yours.log 2>&1 &
GYM_WINDOW_TITLE=official GYM_WINDOW_SIDE=right play --solution >/tmp/official.log 2>&1 &
trap 'kill $(jobs -p) 2>/dev/null' EXIT
wait
exit 10  # no verdict: you judge
