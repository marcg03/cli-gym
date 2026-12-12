git fsck --no-reflogs --unreachable 2>/dev/null | awk '/commit/ {print $3}' | while read h; do [ "$(git log -1 --format=%s $h)" = 'On main: half-done billing' ] && echo $h; done > out.txt
