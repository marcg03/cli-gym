#!/usr/bin/env bash
# The check of the man page drills: the drill's page (named in its file `page`)
# must look, formatted by man, just like the one that the drill's solution.sh
# makes from a fresh copy of start/. Any source that formats the same is right.
# With a file named `fonts` in the drill, bold and italics count too: they are
# shown as <b>bold</b> and <i>italic</i>. Exit 0 = solved.
page=$(cat "$CHALLENGE/page")
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
[ -d "$CHALLENGE/start" ] && cp -r "$CHALLENGE/start/." "$work/" && chmod -R u+w "$work"
[ -f "$CHALLENGE/init.sh" ] && (cd "$work" && HOME="$work" bash "$CHALLENGE/init.sh" >/dev/null 2>&1)
(cd "$work" && HOME="$work" bash "$CHALLENGE/solution.sh" >/dev/null 2>&1) || { echo "the reference solution failed"; exit 2; }

[ -f "$page" ] || { echo "failed: $page does not exist yet"; exit 1; }
render() {
  if [ -e "$CHALLENGE/fonts" ]; then
    MANWIDTH=80 MAN_KEEP_FORMATTING=1 man -l "$1" 2>/dev/null |
      sed 's/\x1b\[1m/<b>/g; s/\x1b\[22m/<\/b>/g; s/\x1b\[4m/<i>/g; s/\x1b\[24m/<\/i>/g; s/\x1b\[0m/<\/>/g'
  else
    MANWIDTH=80 man -l "$1" 2>/dev/null
  fi
}
render "$work/$page" > "$work/.want"
render "$page" > "$work/.got"
if cmp -s "$work/.want" "$work/.got"; then echo right; exit 0; fi
echo "failed: man -l $page doesn't show what it should yet"
awk -v got="$work/.got" '
  { n = NR; if ((getline g < got) <= 0) g = "(the page ends here)"
    if ($0 != g) { e = $0; found = 1; exit } }
  END { if (!found) { n++; e = "(the page ends here)"; if ((getline g < got) <= 0) exit }
        printf "  line %d of the formatted page\n  expected: %s\n  got:      %s\n", n, e, g }' "$work/.want"
exit 1
