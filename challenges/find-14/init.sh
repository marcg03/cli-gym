for f in a:40 b:10 c:31 d:2; do touch -d "${f#*:} days ago" logs/${f%%:*}.log; done
touch -d '30 days ago 12 hours ago' logs/e.log
