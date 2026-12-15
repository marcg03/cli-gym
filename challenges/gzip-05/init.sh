seq 20000 > dump.sql
touch -d 2026-01-01 dump.sql
gzip dump.sql
