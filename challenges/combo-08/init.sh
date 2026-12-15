mkdir -p srv/www/img srv/www/css srv/logs/old srv/db
w() { head -c "$1" /dev/zero > "$2"; }
w 52000 srv/www/img/hero.png
w 9000 srv/www/img/logo.png
w 3100 srv/www/css/site.css
w 700000 srv/logs/old/access.1
w 80500 srv/logs/access.log
w 64000 srv/db/shop.db
w 120 srv/db/shop.lock
w 5100 srv/www/index.html
for i in 1 2 3 4 5 6 7 8 9; do w 100 "srv/logs/old/small.$i"; done
