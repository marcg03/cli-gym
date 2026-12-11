cd /root/bundle && jq '.mounts += [{"destination": "/data", "type": "bind", "source": "/srv/data", "options": ["rbind", "ro"]}]' config.json > c && mv c config.json
