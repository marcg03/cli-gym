sid=$(ps -o sid= -p "$(pgrep -f 'worker 4242')" | tr -d ' ')
ps -s "$sid" -o pid= > out.txt
