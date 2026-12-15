mkdir -p data/logs data/cache data/db data/assets data/tmp
head -c 9800000 /dev/zero > data/logs/app.log
head -c 1200000 /dev/zero > data/cache/blob
head -c 400000 /dev/zero > data/db/a.db
head -c 600000 /dev/zero > data/db/b.db
head -c 3100000 /dev/zero > data/assets/video.mp4
head -c 4000 /dev/zero > data/tmp/x
head -c 20000000 /dev/zero > data/backup.tar
