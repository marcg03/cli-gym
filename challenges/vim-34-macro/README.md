# Answer: Record a macro

Type `qa` to start recording into register a, `I"` Esc, `A",` Esc, `j` to move to
the next line, `q` to stop. Then `4@a` replays it on the four other lines, and
`:wq` Enter: 18 keys.

- `q` plus a letter records every key you press until the next `q`. `@` plus the
  letter plays it back, and a count plays it that many times.
- End the macro on the next line (`j`), so each replay starts where the last one
  stopped.
- `@@` replays the last macro once more.

**Remember:** qa ... q to record, 4@a to replay.
