jq -s 'map(.bytes) | add' events.jsonl > out.txt
