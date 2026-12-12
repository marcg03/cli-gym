jq -r '.[] | select(.age > 30) | .name' users.json > out.txt
