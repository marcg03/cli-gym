jq -r '.[] | [.user, (.ts | todate)] | @tsv' logins.json > out.txt
