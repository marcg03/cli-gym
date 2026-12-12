jq -r '.[] | [.name, .age, .role] | @csv' users.json > out.txt
