# Answer: Save some lines to a file

Type `:4,5w errors.txt` Enter, then `:q` Enter: 20 keys.

- `:w file` writes the buffer, or a range of it, to another file. The buffer
  itself stays as it was.
- `:w >> file` appends instead, and `:sav file` saves under a new name and keeps
  editing that one.

**Remember:** :4,5w file saves lines 4 to 5.
