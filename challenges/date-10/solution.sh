echo $(( ($(date -ud 2026-04-01 +%s) - $(date -ud 2026-02-15 +%s)) / 86400 )) > out.txt
