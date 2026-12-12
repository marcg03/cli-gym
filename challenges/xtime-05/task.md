`job.sh` should get 1 minute 30 seconds before being stopped. Save a systemd
`TimeoutStartSec=` line for that to `timeout.conf`, written with time units
(not a bare number of seconds).
