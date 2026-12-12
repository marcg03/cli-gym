# Answer: Skip a job that is already running

```sh
flock -n /tmp/job.lock ./job.sh; echo $? > out.txt     # 1: lock busy, job not run
```

- flock holds a lock on the file while the command runs. `-n` fails at once if
  it is taken, `-w 10` waits up to 10 s. A cron job wrapped this way never
  overlaps with its previous run.

**Remember:** `flock -n lockfile cmd`.
