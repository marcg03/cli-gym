for f in archive/*.gz; do gzip -t "$f" 2>/dev/null || echo "$f"; done > out.txt
