mkdir -p backup/etc
printf 'port=8080\nmode=prod\n' > backup/etc/app.conf
echo x > backup/etc/other
find . -exec touch -h -d 2026-01-01 {} +
tar -cf backup.tar backup
rm -r backup
