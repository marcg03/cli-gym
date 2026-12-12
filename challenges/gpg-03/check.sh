#!/usr/bin/env bash
[ -f fingerprint.txt ] || { echo "failed: fingerprint.txt does not exist yet"; exit 1; }
got=$(cat fingerprint.txt)
[ "$got" = 03A00A327289CC4400F00B6019D4635ADC810F0F ] && { echo "right"; exit 0; }
echo "failed: fingerprint.txt is not right yet"
echo "  expected: 40 hex digits on one line, no spaces"
echo "  got:      $got"
exit 1
