`./nightly.sh` runs `./job.sh` and logs its output and its errors to `job.log`. The
job prints five whole lines, but in the log some are cut or gone. Run it and see.

Fix `nightly.sh` so that `job.log` holds all five lines, in the order they were
printed. Each run must still start the log afresh. Then run it.
