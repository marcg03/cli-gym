# Answer: Edit several files

Type `A!` Esc, `:wn` Enter, then `A!` Esc and `:wq` Enter: 14 keys.

- `vim a.txt b.txt` opens both: the argument list. `:n` goes to the next file,
  `:N` to the previous one, `:args` lists them.
- `:wn` saves and goes to the next one. `:wa` saves all, `:qa` quits all.

**Remember:** :wn to save and move on, :wqa to finish.
