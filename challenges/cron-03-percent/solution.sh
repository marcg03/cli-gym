crontab -l | sed 's/%/\\%/g' | crontab -
