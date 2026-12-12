# Answer: Open another file

Type `A!` Esc, `:w` Enter, `:e b.txt` Enter, `A!` Esc, then `:wq` Enter: 22 keys.

- `:e file` opens another file in the same window. Save first, or vim refuses to
  leave a changed buffer.
- `:ls` lists the open buffers, `:b2` or `:b name` switches, Ctrl-^ goes back to
  the previous one.

**Remember:** :e to open, :ls and :b to switch.
