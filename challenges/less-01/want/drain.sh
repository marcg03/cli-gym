# Prints the queued jobs once, then empties the queue.
[ -f queue ] || { echo "queue is empty"; exit 0; }
n=0
while read -r job; do n=$((n + 1)); printf '%3d  %s  done\n' "$n" "$job"; done < queue
rm queue
