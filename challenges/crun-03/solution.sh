cd /root/bundle && jq '.process.terminal = false' config.json > c && mv c config.json && crun run -d demo
