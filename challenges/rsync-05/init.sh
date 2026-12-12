mkdir -p data copy
for f in a b c d; do printf 'value %s = 1\n' $f > data/$f.conf; done
cp -p data/*.conf copy/
printf 'value b = 2\n' > copy/b.conf; touch -r data/b.conf copy/b.conf
printf 'value d = 9\n' > copy/d.conf; touch -r data/d.conf copy/d.conf
