mkdir archive
for n in jan feb mar; do seq 3000 > archive/$n.log; done
find . -exec touch -h -d 2026-01-01 {} +
gzip archive/*.log
head -c 2000 archive/feb.log.gz > x && mv x archive/feb.log.gz
