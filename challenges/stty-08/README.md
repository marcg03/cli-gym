# Answer: Stop background jobs that print

```sh
stty tostop
```

- With `tostop`, a background job that writes to the terminal gets SIGTTOU and
  stops (`Stopped (tty output)`); `fg` lets it print.
- Off by default. Reading the terminal from the background always stops a job
  (SIGTTIN).

**Remember:** `stty tostop` stops background output.
