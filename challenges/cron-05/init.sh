mkdir -p .cache
printf '0 3 * * * /usr/local/bin/rotate\n*/5 * * * * /usr/local/bin/poll\n' | crontab -
