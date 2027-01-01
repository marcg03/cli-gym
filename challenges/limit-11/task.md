`./run.sh` should run `./dump.sh | ./pack.sh` with at most 200 MiB of memory for both together,
but `pack.sh`, the hungry one, can still eat everything. Fix `run.sh`, then run it.
