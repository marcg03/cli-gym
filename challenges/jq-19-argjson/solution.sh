jq -r --argjson m "$(cat limit.txt)" '.[] | select(.price > $m) | .name' items.json > out.txt
