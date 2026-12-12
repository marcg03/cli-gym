jq -n 'reduce inputs.bytes as $b (0; . + $b)' access.ndjson > out.txt
