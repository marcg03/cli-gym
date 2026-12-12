rg --json TODO app.py | jq 'select(.type == "match") | .data.line_number' > out.txt
