mkdir -p .cache
echo '30 6 * * 1-5 root /usr/local/bin/backup' | crontab -
