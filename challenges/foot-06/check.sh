#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
conf=$HOME/.config/foot/foot.ini
[ -f "$conf" ] || fail "$conf does not exist"
foot --check-config -c "$conf" > /tmp/.foot 2>&1 || { grep -v "UTF-8 locale" /tmp/.foot; fail "foot rejects the config"; }
# val SECTION KEY: the last value of KEY in [SECTION]; keys before any section are [main].
val() {
  awk -v s="$1" -v k="$2" '
    /^[ \t]*\[/ { sec = $0; gsub(/[][ \t]/, "", sec); next }
    { i = index($0, "="); if (!i) next
      key = substr($0, 1, i - 1); gsub(/[ \t]/, "", key)
      v = substr($0, i + 1); sub(/[ \t]+#.*/, "", v); gsub(/^[ \t]+|[ \t]+$/, "", v)
      if ((sec == s || (s == "main" && sec == "")) && key == k) out = v }
    END { print out }' "$conf"
}
val key-bindings spawn-terminal | tr 'A-Z' 'a-z' | grep -qE '(^| )(control|ctrl)\+shift\+t( |$)' || fail "[key-bindings] spawn-terminal is '$(val key-bindings spawn-terminal)'"
echo right
