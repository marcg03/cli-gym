mkdir -p .cache
echo '0 1 * * * /usr/local/bin/old-backup' | crontab -
