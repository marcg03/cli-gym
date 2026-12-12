# Answer: Record a macro

Type `Q` to start recording, `i"` Esc, `A",` Esc, `j` and `gh` to reach the start
of the next line, `Q` to stop. Then `4q` replays it on the four other lines, and
`:wq` Enter: 18 keys.

- `Q` starts and stops recording, `q` replays. A count replays several times.
- End on the start of the next line, so each replay starts in the same place.
  `gh` goes to the start of the line.
- For many lines, `%` then Alt-s gives one selection per line, and a single edit
  hits them all.

**Remember:** Q to record, q to replay.
