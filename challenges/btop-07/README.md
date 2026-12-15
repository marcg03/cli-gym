# Answer: Find and stop a process in btop

Type `f`, `4343`, Enter, Down, `t`, Enter, `q`: 10 keys.

- `f` or `/` filters the list (program, command line or PID); start with `!`
  for a regular expression. Delete clears it.
- Nothing is selected until you press Down (or click). Then `t` sends
  SIGTERM, `k` SIGKILL, `s` lets you pick any signal; each asks to confirm,
  Enter says yes.
- Enter on a selected process (without a dialog) opens its details.

**Remember:** `f` filter, Down, `t` term / `k` kill.
