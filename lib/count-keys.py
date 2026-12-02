# Counts the keys logged by keylog.py: one line of hex per read from the keyboard.
# A key is one byte, except that an escape sequence the terminal sends for one key
# (an arrow, Home, F5, Alt-x) counts once, and the terminal's answers to the
# program (cursor position, colors, device info) count zero. Bytes read at the same
# moment form one chunk, so Esc then O typed by hand is two keys, while the same
# bytes sent together by an arrow key are one.
# Usage: count-keys.py LOG
import sys

# Final bytes of keys sent as CSI sequences: arrows, Home, End, F1-F4, Shift-Tab,
# Delete and friends (~), and kitty-style keys (u).
KEY_FINALS = set(b"ABCDFHPQSZ~u")

def count(chunk):
    keys, p, end = 0, 0, len(chunk)
    while p < end:
        x = chunk[p]; p += 1
        if 0x80 <= x < 0xC0:          # UTF-8 continuation byte
            continue
        if x != 0x1B or p >= end:
            keys += 1
            continue
        y = chunk[p]; p += 1
        if y == ord("["):             # ESC [ params final: CSI
            while p < end and not 0x40 <= chunk[p] <= 0x7E:
                p += 1
            if p < end and chunk[p] in KEY_FINALS:
                keys += 1
            p += 1
        elif y in b"]P_^":            # OSC, DCS, APC, PM: up to BEL or ESC \
            while p < end and chunk[p] != 7 and chunk[p:p + 2] != b"\x1b\\":
                p += 1
            p += 2 if chunk[p:p + 1] == b"\x1b" else 1
        else:                         # ESC O x, or Alt-x
            keys += 1
            if y == ord("O") and p < end:
                p += 1
    return keys

try:
    with open(sys.argv[1]) as log:
        print(sum(count(bytes.fromhex(line.strip())) for line in log))
except FileNotFoundError:
    print(0)
