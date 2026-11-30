REGION=eu-west jq -r '.[] | select(.region == env.REGION) | .name' servers.json > out.txt
