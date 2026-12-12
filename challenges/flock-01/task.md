Another copy of the nightly job holds the lock `/tmp/job.lock`. Run `./job.sh`
under that lock with flock so it gives up at once instead of waiting, and save
flock's exit status to `out.txt`.
