# Answer: Paste the last yank

Type `yy`, `j`, `dd`, `G`, `"0p`, then `:wq` Enter: 13 keys.

- `dd` also fills the unnamed register, so a plain `p` would paste the DEBUG
  line.
- Register `0` always holds the last yank, whatever you deleted since. `"` plus
  a register name picks it: `"0p`.
- `:reg` lists the registers.

**Remember:** deletes overwrite p, "0p pastes the last yank.
