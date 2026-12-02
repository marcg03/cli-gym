jq -r 'sort_by(.team, -.score) | .[].name' scores.json > out.txt
