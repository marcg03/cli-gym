./worker &
sleep 0.3
kill -CONT $(cat worker.pid)
