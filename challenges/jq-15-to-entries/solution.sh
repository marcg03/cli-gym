jq -r '.features | to_entries[] | select(.value) | .key' config.json > out.txt
