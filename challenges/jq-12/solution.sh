jq -c 'group_by(.role)[] | {role: .[0].role, count: length}' users.json > out.txt
