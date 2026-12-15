# Answer: Stop the busiest process from inside top

Type `k`, Enter, Enter, then `q`: 4 keys.

- top has no cursor: Up/Down only scroll. `k` asks for a PID and offers the
  first row as the default, so put the target first (sort, or scroll it up)
  and press Enter. Then it asks for a signal: Enter sends the default, 15
  (TERM); type `9` or `KILL` for SIGKILL.
- `top -p PID` or typing the PID at the prompt works too.

**Remember:** `k` Enter Enter kills the first row.
