#!/usr/bin/env bash
# Counts the keys you pressed in gym open. Each gym open records, with util-linux
# script, the raw bytes it read from your terminal (N.in) and when each read came
# (N.tm). Prints the total over every gym open since the challenge started.
#
# A key is one byte, except that an escape sequence the terminal sends for one
# key (an arrow, Home, F5, Alt-x) counts once. Sequences that are the terminal
# answering the program (cursor position, colors, device info) count zero.
# Bytes read at the same moment form one chunk, so Esc then O typed by hand is two
# keys, while the same bytes sent together by an arrow key are one.
dir=${1:-/tmp/.gym-keys}
total=0
for tm in "$dir"/*.tm; do
  [ -e "$tm" ] || continue
  n=$(LC_ALL=C awk '
    # The timing log: "I <delay> <bytes>" for each read from the terminal.
    FNR == NR { if ($1 == "I") size[++chunks] = $3; next }
    # The input log, one byte (as a number) per line. Its first line is a header.
    !body { if ($1 == 10) body = 1; next }
    { b[++len] = $1 }
    END {
      # Final bytes of keys sent as CSI sequences: arrows, Home, End, F1-F4,
      # Shift-Tab, Delete and friends (~), and kitty-style keys (u).
      split("65 66 67 68 70 72 80 81 83 90 126 117", f)
      for (i in f) key[f[i]] = 1
      p = 1
      for (c = 1; c <= chunks; c++) {
        end = p + size[c]
        while (p < end) {
          x = b[p++]
          if (x >= 128 && x < 192) continue      # UTF-8 continuation byte
          if (x != 27 || p >= end) { keys++; continue }
          y = b[p++]
          if (y == 91) {                            # ESC [ ... final: CSI
            while (p < end && (b[p] < 64 || b[p] > 126)) p++
            if (p < end && key[b[p]]) keys++
            p++
          } else if (y == 93 || y == 80 || y == 95 || y == 94) {
            # OSC, DCS, APC, PM: the terminal answering, up to BEL or ESC \.
            while (p < end && b[p] != 7 && !(b[p] == 27 && b[p+1] == 92)) p++
            p += (b[p] == 27) ? 2 : 1
          } else {
            keys++                                  # ESC O x, or Alt-x
            if (y == 79 && p < end) p++
          }
        }
      }
      print keys + 0
    }' "$tm" <(od -An -v -tu1 "${tm%.tm}.in" | tr -s ' ' '\n' | grep .))
  total=$((total + n))
done
echo "$total"
