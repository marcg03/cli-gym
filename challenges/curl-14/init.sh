pkill -f '/httpd\.py' 2>/dev/null || true
rm -rf /tmp/www /tmp/uploads /tmp/httpd.log
mkdir -p /tmp/www/files /tmp/www/new /tmp/www/reports
printf '<h1>gym-httpd</h1>\n' > /tmp/www/index.html
head -c 3000 /dev/zero | tr '\0' 'x' > /tmp/www/files/app.iso; seq 1 2000 >> /tmp/www/files/app.iso
head -c 1500 /tmp/www/files/app.iso > app.iso
nohup gym-httpd > /dev/null 2>&1 < /dev/null &
for _ in $(seq 50); do curl -s -o /dev/null http://127.0.0.1:8080/ && break; sleep 0.1; done
