jq -r '.[] | select(all(.checks[]; .ok)) | .id' tickets.json > out.txt
