prlimit --pid "$(pgrep -fx 'sleep 4242')" --nofile=5000
