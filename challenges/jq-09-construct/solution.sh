jq -c '.[] | {name, team_count: (.teams | length)}' users.json > out.txt
