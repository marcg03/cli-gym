# Answer: Substitute in every line

Type `:%s/http:/https:/` Enter, then `:wq` Enter: 22 keys.

- `:s/old/new/` replaces on the current line. `%` before it means every line;
  `:2,4s` means lines 2 to 4.
- Add `g` at the end to replace every match on a line, not just the first, and `c`
  to confirm each one.
- `:s//new/` with an empty pattern reuses the last search.

**Remember:** :%s/old/new/g, % for every line, g for every match.
