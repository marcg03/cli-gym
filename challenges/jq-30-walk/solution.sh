jq -c 'walk(if type == "number" then . * 2 else . end)' data.json > out.txt
