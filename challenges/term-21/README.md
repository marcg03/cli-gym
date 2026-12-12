# Answer: A background job stops

```sh
stty -tostop
fg                  # or kill it and run ./report & again
```

- With the tty's `tostop` flag on, a background job that writes gets SIGTTOU
  and stops. It is off by default; something turned it on.
- Reading from the terminal in the background always stops a job (SIGTTIN).

**Remember:** `Stopped (tty output)`: `tostop` is on.
