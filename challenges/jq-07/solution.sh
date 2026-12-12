jq -r --arg n "$(cat who.txt)" '.[] | select(.name == $n) | .role' users.json > out.txt
