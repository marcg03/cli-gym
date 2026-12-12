jq -c '.[] | capture("(?<user>\\w+) logged in from (?<ip>[0-9.]+)")' events.json > out.txt
