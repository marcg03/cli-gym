jq -r '.[] | .email // "none"' users.json > out.txt
