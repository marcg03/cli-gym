`find logs -mtime +1` should list the logs older than 24 hours, but misses
`db.log`, which is 36 hours old. Save the paths of the files under `logs/`
older than 24 hours to `out.txt`. Any order is fine.
