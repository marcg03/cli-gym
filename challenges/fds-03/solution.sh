bash -c 'exec 5>> log.txt; sleep 600; true' >/dev/null 2>&1 &
sleep 0.3
