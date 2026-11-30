jq -r '.[] | try (.raw | fromjson | .v) catch "bad"' batch.json > out.txt
