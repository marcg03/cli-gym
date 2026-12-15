# Answer: Lower the busiest process's priority from inside top

Type `r`, Enter, `10`, Enter, then `q`: 6 keys.

- `r` asks for a PID (default: the first row), then a nice value. Nice runs
  from -20 (most CPU share) to 19 (least); NI shows it and PR is 20 + NI.
- Anyone may raise their own process's nice value; lowering it needs root
  (CAP_SYS_NICE). The kernel's scheduler weighs CPU time by it.
- Outside top: `renice -n 10 -p PID`.

**Remember:** `r` renices, `k` kills: both prompt for a PID.
