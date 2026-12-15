# Answer: List every process of one session

```sh
sid=$(ps -o sid= -p "$(pgrep -f 'worker 4242')" | tr -d ' ')
ps -s "$sid" -o pid= > out.txt
```

- `sid` is the session ID: the PID of the session leader, the process that
  called setsid() (here the supervisor). `-s` (or `--sid`) selects a session.
- Sessions are the kernel's (setsid(2)); a terminal belongs to one session.
  `-g` with numbers also selects sessions, but `-g` with names means groups.
- `tr -d ' '` drops the padding ps puts before numbers: a list option given
  `"  12"` fails with `improper list`.

**Remember:** `ps -o sid= -p PID`, then `ps -s SID`.
