for f in *.csv; do echo "$f: $(wc -l < "$f")"; done > out.txt
