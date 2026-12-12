# Answer: End a job by its number

```sh
sleep 901 &
sleep 902 &
kill %2
```

- `kill` sends a signal, by default SIGTERM, which asks a program to end.
- `%2` means job 2 of this shell, so you don't need to look up a PID.

**Remember:** `kill %N` ends job N.
