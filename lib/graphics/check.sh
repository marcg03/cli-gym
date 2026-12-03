#!/usr/bin/env bash
# The check shared by the graphics drills. Yours must build (or compile, for a
# shader). Then it runs next to the official solution, in one window, and you
# judge whether yours does the same: pixels are a poor judge of "the same".
# Exit 10 = shown, no verdict; anything else but 0 = failed.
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
echo "Yours runs on the left of the window, the official solution on the right."
echo "Close it (or press Ctrl-C) to come back. solution shows the official code."
gym-compare "$target"
exit 10  # no verdict: you judge
