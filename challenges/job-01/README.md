# Answer: Run a command in the background

```sh
sleep 600 &
```

- `&` at the end starts the command as a background job. The shell prints its
  job number and process ID (PID), like `[1] 4242`, and gives the prompt back.
- `$!` holds the PID of the last background job.
- Background jobs still print to your terminal. Redirect them if they're noisy.

**Remember:** `cmd &` runs cmd in the background.
