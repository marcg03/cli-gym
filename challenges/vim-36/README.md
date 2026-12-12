# Answer: Split the window

Type `yy`, `:sp b.txt` Enter, `p`, `:wq` Enter, then `:q` Enter: 20 keys.

- `:sp file` splits the window and opens the file above, `:vs` side by side.
  Registers are shared, so a yank in one window pastes in another.
- Ctrl-W then a direction (`h` `j` `k` `l`) or `w` moves between windows, Ctrl-W
  `o` keeps only the current one.

**Remember:** :sp and :vs to split, Ctrl-W to move.
