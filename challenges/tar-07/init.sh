mkdir -p app-2.1/bin app-2.1/etc
echo bin > app-2.1/bin/app
echo conf > app-2.1/etc/app.conf
find . -exec touch -h -d 2026-01-01 {} +
tar -cf release.tar app-2.1
rm -r app-2.1
