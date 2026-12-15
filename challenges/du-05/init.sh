mkdir -p data/raw data/tmp data/out
head -c 3000000 /dev/zero > data/raw/a.bin
head -c 1500000 /dev/zero > data/out/b.bin
head -c 1000 /dev/zero > data/tmp/c.bin
