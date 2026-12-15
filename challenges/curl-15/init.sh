pkill -f '/httpd\.py' 2>/dev/null || true
rm -rf /tmp/www /tmp/uploads /tmp/httpd.log
mkdir -p /tmp/www/files /tmp/www/new /tmp/www/reports
printf '<h1>gym-httpd</h1>\n' > /tmp/www/index.html
nohup gym-httpd > /dev/null 2>&1 < /dev/null &
for _ in $(seq 50); do curl -s -o /dev/null http://127.0.0.1:8080/ && break; sleep 0.1; done
printf '#!/bin/sh\ncurl -s -o prices.txt http://127.0.0.1:8080/prices.txt\n' > fetch.sh
chmod +x fetch.sh
