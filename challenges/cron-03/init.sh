mkdir -p .cache
echo '0 2 * * * pg_dump shop > /backup/shop-$(date +%F).sql' | crontab -
