jq -c 'length, (.[0] | keys)' users.json > out.txt
