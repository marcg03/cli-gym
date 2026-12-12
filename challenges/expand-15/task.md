`run.sh` should send the queue only once it holds more than 10 jobs, yet
running it with 4 jobs in `queue.txt` sends them anyway. Fix `run.sh` so it
sends nothing below the limit and still sends everything above it.
