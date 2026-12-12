jq -c 'paths | select(.[-1] == "port")' config.json > out.txt
