cd /root/bundle && jq '.root.readonly = false' config.json > c && mv c config.json && crun run once
