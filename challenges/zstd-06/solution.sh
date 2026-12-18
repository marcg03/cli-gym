for f in backups/*.zst; do zstd -tq "$f" 2>/dev/null || echo "$f"; done > out.txt
