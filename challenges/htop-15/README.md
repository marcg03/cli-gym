# Answer: Find and stop a process in htop

Type `/`, `4343`, Enter, `k`, Enter, `q`: 9 keys.

- htop has a selection bar. `/` or F3 searches the command lines as you
  type and moves the bar to the match; F3 again finds the next one. Enter
  keeps the selection.
- `k` or F9 opens the signal menu on the selected process with 15 SIGTERM
  chosen: Enter sends it. Move to 9 for SIGKILL.
- Typing digits jumps to that PID.

**Remember:** `/` search, `k` Enter.
