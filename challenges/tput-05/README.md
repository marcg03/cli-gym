# Answer: Move the cursor with tput

```sh
tput clear
tput cup 5 10
echo X
```

- `cup ROW COL` (cursor position) moves the cursor, counting from 0, row first.
  The escape sequence itself counts from 1: `ESC[6;11H`.
- `clear` clears the screen and homes the cursor.

**Remember:** `tput cup ROW COL`, from 0.
