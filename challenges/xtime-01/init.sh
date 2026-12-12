mkdir -p logs
for h in 10 30 50 70 100; do touch -d "$h hours ago" "logs/app-${h}h.log"; done
