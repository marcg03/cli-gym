# Answer: Collect background jobs' statuses

```sh
# at the end of jobs.sh:
for p in $a $b $c; do wait "$p"; echo $?; done > out.txt

bash jobs.sh
```

- `$!` is the PID of the last background job; `wait PID` waits for it and
  returns its exit status. Plain `wait` returns 0 whatever failed; `wait -n`
  returns as soon as any one job ends.

**Remember:** `wait $pid` returns that job's status.
