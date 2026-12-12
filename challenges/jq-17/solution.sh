jq -c 'reduce (.[].teams[]) as $t ({}; .[$t] += 1)' users.json > out.txt
