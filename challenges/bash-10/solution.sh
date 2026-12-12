declare -A port=([web]=80 [db]=5432 [cache]=6379)
for k in "${!port[@]}"; do echo "$k=${port[$k]}"; done > out.txt
