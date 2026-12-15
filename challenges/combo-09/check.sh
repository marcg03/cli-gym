#!/usr/bin/env bash
# Runs in /root. Exit 0 = solved.
fail() { echo "failed: $1"; exit 1; }
[ -d upload ] || fail "there is no upload folder"
want="blog/2026 recap.html
css/site.css
index.html"
got=$(cd upload && find . -type f -printf '%P\n' | sort)
[ "$got" = "$want" ] || { echo "failed: upload should hold exactly:"; echo "$want" | sed 's/^/  /'; echo "  it holds:"; echo "$got" | sed 's/^/  /'; exit 1; }
while IFS= read -r f; do cmp -s "upload/$f" "site/$f" || fail "upload/$f is not the current version"; done <<< "$want"
echo right
