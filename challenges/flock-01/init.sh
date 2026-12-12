pkill -f 'flock /tmp/job.lock' 2>/dev/null; chmod +x job.sh
nohup flock /tmp/job.lock sleep 100000 >/dev/null 2>&1 < /dev/null &
sleep 0.3
