jq -r '.. | .password? // empty' config.json > out.txt
