cd /root/bundle && jq '.process.args = ["hostname"]' config.json > c && mv c config.json && crun run once > /root/out.txt
