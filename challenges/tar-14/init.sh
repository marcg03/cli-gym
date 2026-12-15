mkdir -p etc/nginx etc/ssh
echo a > etc/nginx/nginx.conf
echo b > etc/nginx/mime.types
echo c > etc/ssh/sshd.conf
echo d > etc/hosts
find . -exec touch -h -d 2026-01-01 {} +
tar -cf etc.tar etc
rm -r etc
