find data -type f -newer .last-backup -print0 | tar --null -T - -czf incr.tar.gz
