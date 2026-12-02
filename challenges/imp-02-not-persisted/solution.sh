mkdir -p /persist/var/lib/app
cp -a /var/lib/app/. /persist/var/lib/app/
mount --bind /persist/var/lib/app /var/lib/app
