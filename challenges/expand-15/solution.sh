cat > run.sh <<'SH'
#!/usr/bin/env bash
# Send the queue only once it holds more than 10 jobs.
if (( $(wc -l < queue.txt) > 10 )) && (( $(bash flush.sh) > 0 )); then
    echo "flushed" >> log.txt
fi
SH
