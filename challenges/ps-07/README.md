# Answer: See how long a process has run

```sh
ps -o etimes= -p "$(pgrep -f 'worker 4242')" | tr -d ' ' > out.txt
ps -o etimes= -p PID       # etime: [[dd-]hh:]mm:ss
```

- `etimes` is seconds since start, `lstart` the start date. Handy to spot a
  process that should have restarted.

**Remember:** `ps -o etimes,lstart`.
